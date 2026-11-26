#!/usr/bin/env bash
# Конкурентный тест нумерации документов (docs/plans/doc-numbering.md, Э2 «Блокировки»; критерий 12 приёмки
# .ai/reports/doc-numbering-acceptance.md) на копии базы гейта. В ТестыДокументов его не проверить: раннер откатывает
# транзакцию, другие сеансы её не видят.
#   (а) заказ покупателя: серия начата одним заказом до барьера (первый номер серии - вне гарантии), затем два сеанса
#       1cv8c одновременно пишут по K заказов → все номера разные, все - члены серии, отказов нет;
#   (б) списание безналичных (банковский обмен, ветка 3 под исключительной блокировкой): по K платежей в двух сеансах →
#       номера и ключи платежа (цифровой хвост, РаботаСДокументами.СформироватьЦифровойНомер) разные, отказов нет.
# Созданные документы удаляются при выходе (ловушка EXIT). Итог - также в build/gate/numbering-concurrency-<версия>.txt.
#
# Запуск - только в ВМ: scripts/vm-gate.sh -- bash scripts/numbering-concurrency.sh
# База - NUMCONC_IB (по умолчанию build/ib-numconc: копия build/ib-gate, пересоздаётся каждым запуском, если
# NUMCONC_KEEP не задан); доступ - SMOKE_USER/SMOKE_PWD. K - NUMCONC_K (заказы, 30) и NUMCONC_K_PAY (платежи, 15).
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
set +e

IB="${NUMCONC_IB:-$BUILD/ib-numconc}"
SRC_IB="${NUMCONC_SOURCE:-$BUILD/ib-gate}"
K="${NUMCONC_K:-30}"
K_PAY="${NUMCONC_K_PAY:-15}"
TIMEOUT="${NUMCONC_TIMEOUT:-900}"
WORK="$BUILD/numbering-check/concurrency"
NAME="КонкурентностьНумерации"
EPF="$WORK/$NAME.epf"
TAG="numbering-concurrency $(date +%Y%m%d%H%M%S)"
VERSION="$(sed -n 's:.*<version>\(.*\)</version>.*:\1:p' "$SRC_CF/src/Configuration/Configuration.mdo" | head -1)"
OUT="$BUILD/gate/numbering-concurrency-$VERSION.txt"
mkdir -p "$WORK" "$BUILD/gate"
exec > >(tee "$OUT") 2>&1

AUTH=()
[ -n "${SMOKE_USER:-}" ] && AUTH+=(/N "$SMOKE_USER")
[ -n "${SMOKE_PWD:-}" ] && AUTH+=(/P "$SMOKE_PWD")

echo "== Нумерация: конкурентная запись, версия $VERSION, $(date '+%Y-%m-%d %H:%M:%S') =="
if [ -z "${NUMCONC_KEEP:-}" ] || [ ! -f "$IB/1Cv8.1CD" ]; then
	[ -f "$SRC_IB/1Cv8.1CD" ] || { echo "Нет базы-источника $SRC_IB"; echo "ИТОГ;ОШИБКА"; exit 1; }
	rm -rf "$IB"; mkdir -p "$IB"
	cp "$SRC_IB/1Cv8.1CD" "$IB/1Cv8.1CD" || { echo "Копия базы не создана"; echo "ИТОГ;ОШИБКА"; exit 1; }
	echo "База: копия $(basename "$SRC_IB") -> $(basename "$IB")"
fi

BODY="$(dirname "${BASH_SOURCE[0]}")/numbering-concurrency/run.bsl"
if [ ! -f "$EPF" ] || [ "$BODY" -nt "$EPF" ]; then
	rm -f "$EPF"
	python3 "$(dirname "${BASH_SOURCE[0]}")/print-preview/build_epf.py" "$NAME" "$BODY" "$WORK/src"
	"$V8" DESIGNER /F "$IB" ${AUTH[@]+"${AUTH[@]}"} /LoadExternalDataProcessorOrReportFromFiles \
		"$WORK/src/$NAME.xml" "$EPF" "${V8_BATCH[@]}" /Out "$WORK/build.log"
	sleep 3
	while pgrep -f "1cv8.*LoadExternalDataProcessor" >/dev/null; do sleep 2; done
	[ -f "$EPF" ] || { cat "$WORK/build.log"; echo "Обработка теста не собрана"; echo "ИТОГ;ОШИБКА"; exit 1; }
fi

# Шаг в фоне; отчёт - $WORK/<имя>.txt. Аргументы: имя отчёта, шаг, вид, барьер, число записей.
start_step() {
	local rep="$WORK/$1.txt"
	rm -f "$rep"
	"$V8_DIR/1cv8c" ENTERPRISE /F "$IB" ${AUTH[@]+"${AUTH[@]}"} /DisableUnsafeActionProtection ".*$(basename "$IB").*" \
		/Execute "$EPF" /C "$rep|$2|$3|${4:-}|$TAG|${5:-0}|$1" "${V8_BATCH[@]}" /Out "$WORK/$1.client.log" &
}
wait_report() {
	local rep="$WORK/$1.txt" t=0
	until [ -f "$rep" ] && grep -q 'ИТОГ;' "$rep"; do
		sleep 2; t=$((t + 2))
		if [ "$t" -gt "$TIMEOUT" ]; then
			echo "Таймаут ${TIMEOUT} с: шаг $1 не дописал отчёт (журнал клиента: $WORK/$1.client.log)"
			return 2
		fi
	done
	# 1С пишет отчёт с CRLF (BOM - только у первой строки «СТАРТ;», разбору не мешает).
	tr -d '\r' < "$rep" > "$rep.tmp" && mv "$rep.tmp" "$rep"
	grep -q 'ИТОГ;ОК' "$rep" || { echo "Шаг $1 упал:"; grep -v '^НОМЕР;' "$rep" | cut -c1-600; return 1; }
}
run_step() { start_step "$@"; wait_report "$1"; }
wait_ready() {
	local t=0
	until [ -f "$1.$2.ready" ] && [ -f "$1.$3.ready" ]; do
		sleep 1; t=$((t + 1))
		if [ "$t" -gt "$TIMEOUT" ]; then echo "ОШИБКА;сеансы не дошли до барьера за ${TIMEOUT} с"; return 1; fi
	done
	return 0
}

FAIL=0
CLEANED=0
on_exit() {
	set +e
	[ "$CLEANED" = 1 ] && return
	CLEANED=1
	if run_step cleanup cleanup "" "" >/dev/null; then
		echo "Очистка: удалено документов прогона $(grep '^УДАЛЕНО;' "$WORK/cleanup.txt" | cut -d';' -f2)"
	else
		echo "ОШИБКА;очистка документов прогона (метка «${TAG}») - документы теста остались в базе $IB"
		FAIL=1
	fi
}
trap on_exit EXIT

# Один вариант: вид, число записей на сеанс, подпись, признак проверки ключа платежа.
variant() {
	local kind="$1" k="$2" title="$3" keys="$4" barrier="$WORK/barrier-$1"
	rm -f "$barrier" "$barrier".*.ready
	if ! run_step "prep-$kind" prepare "$kind" "" 0; then
		echo "ОШИБКА;$title: первый документ серии не записан"; FAIL=1; return
	fi
	local setting first
	setting="$(grep '^НАСТРОЙКА;' "$WORK/prep-$kind.txt" | head -1)"
	first="$(grep '^ПЕРВЫЙ;' "$WORK/prep-$kind.txt" | cut -d';' -f2)"
	echo "$title: настройка «${setting#НАСТРОЙКА;}», первый номер серии $first"
	# Старт клиентов разнесён на 5 с (две файловые базы в одну секунду падают на 1Cv8tmp.1CD); одновременность
	# записи даёт барьер, который открывается, когда оба сеанса готовы.
	start_step "w1-$kind" write "$kind" "$barrier" "$k"; sleep 5
	start_step "w2-$kind" write "$kind" "$barrier" "$k"
	if wait_ready "$barrier" "w1-$kind" "w2-$kind"; then touch "$barrier"; else touch "$barrier"; FAIL=1; fi
	local r1=0 r2=0
	wait_report "w1-$kind" || r1=$?
	wait_report "w2-$kind" || r2=$?
	if [ "$r1$r2" = "00" ]; then echo "ОК;$title: оба сеанса завершились"; else echo "ОШИБКА;$title: сеансы завершились с кодами $r1 и $r2"; FAIL=1; fi
	run_step "check-$kind" check "$kind" "" 0 || FAIL=1
	python3 - "$WORK/prep-$kind.txt" "$WORK/w1-$kind.txt" "$WORK/w2-$kind.txt" "$WORK/check-$kind.txt" "$k" "$title" "$keys" <<'PY' || FAIL=1
import re, sys
prep, w1, w2, chk, k, title, keys = sys.argv[1:]
k = int(k)
lines = lambda p: [l.rstrip('\n') for l in open(p, encoding='utf-8')]
st = next(l for l in lines(prep) if l.startswith('НАСТРОЙКА;')).split(';')
prefix, tmpl, sep = st[1], st[2], st[3]
date = next(l for l in lines(prep) if l.startswith('ДАТА;')).split(';')[1]
first = next(l for l in lines(prep) if l.startswith('ПЕРВЫЙ;')).split(';')[1]
# Образец номера из шаблона: самый длинный элемент первым (как РазобратьШаблон).
rx, i = '', 0
while i < len(tmpl):
    for el, sub in (('YYYY', date[:4]), ('DDD', r'\d{3}'), ('YY', date[2:4]), ('MM', r'\d{2}'), ('WW', r'\d{2}'),
                    ('PP', re.escape(prefix)), ('CC', '[A-Za-z0-9]{2}'), ('R', re.escape(sep))):
        if tmpl.startswith(el, i):
            rx += sub; i += len(el); break
    else:
        if tmpl[i] == 'N':
            n = len(tmpl) - i - len(tmpl[i:].lstrip('N'))
            rx += r'\d{%d}' % n; i += n
        else:
            print('ОШИБКА;%s: неизвестный элемент шаблона %r' % (title, tmpl)); sys.exit(1)
pattern = re.compile('^' + rx + '$')
fail = 0
def check(ok, text):
    global fail
    print(('ОК;' if ok else 'ОШИБКА;') + title + ': ' + text)
    fail |= not ok
sess = {}
for name, p in (('сеанс 1', w1), ('сеанс 2', w2)):
    ls = lines(p)
    sess[name] = ([l.split(';', 2)[2] for l in ls if l.startswith('НОМЕР;')], [l.split(';', 2)[2] for l in ls if l.startswith('ОТКАЗ;')])
    t0 = [int(l.split(';')[1]) for l in ls if l.startswith('НАЧАЛО;')]
    t1 = [int(l.split(';')[1]) for l in ls if l.startswith('КОНЕЦ;')]
    span = '%d-%d мс от первого старта' % (t0[0], t1[0]) if t0 and t1 else 'без отметок времени'
    sess[name] += (t0[0] if t0 else 0, t1[0] if t1 else 0)
starts = [v[2] for v in sess.values()]; ends = [v[3] for v in sess.values()]
if all(starts) and all(ends):
    overlap = min(ends) - max(starts)
    check(overlap > 0, 'интервалы записи сеансов перекрываются (%d мс; сеанс 1 - %d мс, сеанс 2 - %d мс)' % (
        overlap, ends[0] - starts[0], ends[1] - starts[1]))
nums = [first]
for name, (ok, err, *_ ) in sess.items():
    nums += ok
    check(len(err) == 0, '%s: записано %d из %d, отказов %d' % (name, len(ok), k, len(err)))
    for e in err[:5]:
        print('    отказ: ' + e[:400])
check(len(nums) == len(set(nums)), 'номера разные: %d номеров, уникальных %d' % (len(nums), len(set(nums))))
bad = [n for n in nums if not pattern.match(n)]
check(not bad, 'все номера - члены серии (образец %s)%s' % (rx, '' if not bad else ', не по образцу: ' + ', '.join(bad[:5])))
db = [l.split(';', 1)[1] for l in lines(chk) if l.startswith('ДОК;')]
check(sorted(db) == sorted(nums), 'в базе %d документов прогона, номера совпадают с выданными сеансам' % len(db))
if keys == '1':
    def tail(s):
        m = re.search('[1-9]', s)
        return s[m.start():] if m else ''
    ks = [tail(n) for n in nums]
    check(len(ks) == len(set(ks)) and all(ks), 'ключи платежа (цифровой хвост) разные: %d, уникальных %d' % (len(ks), len(set(ks))))
nn = sorted(nums)
print('    номера: %s ... %s' % (', '.join(nn[:3]), ', '.join(nn[-3:])))
sys.exit(1 if fail else 0)
PY
}

variant order "$K" "(а) заказ покупателя, ветка 1" 0
variant pay "$K_PAY" "(б) списание безналичных, ветка 3" 1

on_exit
[ "$FAIL" = 0 ] && echo "ИТОГ;ОК" || { echo "ИТОГ;ОШИБКА"; exit 1; }
