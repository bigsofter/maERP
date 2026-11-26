#!/usr/bin/env bash
# Сохранение номеров документов при обновлении на настраиваемую нумерацию (docs/plans/doc-numbering.md, Э3 - смена
# типа номера девяти документов с числа на строку, длина 15; критерий 10 приёмки) на копии базы клиента.
#   1. до обновления - по каждому виду документа число документов и номера (выгрузка в каталог работы, не в отчёт);
#   2. обновление копии так же, как scripts/ib-sync.sh (загрузка XML и реструктуризация), замер времени;
#   3. первый запуск - обработчики обновления (явно, если не выполнились при старте клиента), замер времени;
#   4. после обновления - то же, что в шаге 1, и строки регистра НумерацияДокументов;
#   5. сверка: число документов, набор ссылок, номер после = номер до у каждого документа (у видов с числовым номером
#      до обновления - числовое значение строки без ведущих нулей и пробелов), вид преобразования чисел.
# В отчёт (build/gate/numbering-conversion-<база>-<версия>.txt) - только количества и формы номеров, без данных клиента.
#
# Запуск - только в ВМ: scripts/vm-gate.sh -- bash scripts/numbering-conversion.sh [каталог-копии] [метка]
# Копия базы - первый аргумент (по умолчанию build/ib-2mzl-num), создаётся заранее; выгрузка XML - build/xml от
# текущего дерева src/cf (IB_SYNC_XML_READY=1, как в vm-gate.sh). Доступ - SMOKE_USER/SMOKE_PWD.
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
set +e

IB="${1:-$BUILD/ib-2mzl-num}"
LABEL="${2:-2mzl}"
TIMEOUT="${NUMCONV_TIMEOUT:-3600}"
WORK="$BUILD/numbering-check/conversion-$LABEL"
NAME="НомераПриОбновлении"
EPF="$WORK/$NAME.epf"
VERSION="$(sed -n 's:.*<version>\(.*\)</version>.*:\1:p' "$SRC_CF/src/Configuration/Configuration.mdo" | head -1)"
OUT="$BUILD/gate/numbering-conversion-$LABEL-$VERSION.txt"
mkdir -p "$WORK" "$BUILD/gate"
exec > >(tee "$OUT") 2>&1

AUTH=()
[ -n "${SMOKE_USER:-}" ] && AUTH+=(/N "$SMOKE_USER")
[ -n "${SMOKE_PWD:-}" ] && AUTH+=(/P "$SMOKE_PWD")

echo "== Номера документов при обновлении на $VERSION: копия базы «${LABEL}», $(date '+%Y-%m-%d %H:%M:%S') =="
[ -f "$IB/1Cv8.1CD" ] || { echo "Нет копии базы $IB"; echo "ИТОГ;ОШИБКА"; exit 1; }
IB="$(cd "$IB" && pwd)"
echo "Размер базы: $(du -sh "$IB/1Cv8.1CD" | cut -f1); свободно на диске: $(df -h "$IB" | awk 'NR==2 {print $4}')"

BODY="$(dirname "${BASH_SOURCE[0]}")/numbering-conversion/run.bsl"
rm -f "$EPF"
python3 "$(dirname "${BASH_SOURCE[0]}")/print-preview/build_epf.py" "$NAME" "$BODY" "$WORK/src"
"$V8" DESIGNER /F "$IB" ${AUTH[@]+"${AUTH[@]}"} /LoadExternalDataProcessorOrReportFromFiles \
	"$WORK/src/$NAME.xml" "$EPF" "${V8_BATCH[@]}" /Out "$WORK/build.log"
sleep 3
while pgrep -f "1cv8.*LoadExternalDataProcessor" >/dev/null; do sleep 2; done
[ -f "$EPF" ] || { cat "$WORK/build.log"; echo "Обработка не собрана"; echo "ИТОГ;ОШИБКА"; exit 1; }

# Окно «Предупреждение безопасности» на внешнюю обработку: у пользователей копии базы клиента защита включена, а ключ
# /DisableUnsafeActionProtection его не снимает (проверено 2026-11-26 в ВМ). Ответ «Да» - Shift+Tab и пробел (кнопки
# окна 1С рисует сама, щелчок System Events их не нажимает). Снять защиту записью пользователя ИБ из сеанса той же
# файловой базы не вышло: ПользователиИнформационнойБазы Записать() висел без загрузки процессора (2026-11-26).
# Окно - «1C:Enterprise» процесса 1cv8c; главное окно носит имя базы.
answer_security() {
	osascript -e 'tell application "System Events" to tell process "1cv8c"' \
		-e 'if not (exists window "1C:Enterprise") then return' -e 'set frontmost to true' \
		-e 'perform action "AXRaise" of window "1C:Enterprise"' -e 'end tell' -e 'delay 1' \
		-e 'tell application "System Events" to key code 48 using shift down' -e 'delay 0.5' \
		-e 'tell application "System Events" to key code 49' >/dev/null 2>&1
}

# Шаг клиента: имя отчёта, шаг, файл выгрузки. Код возврата - 0 при ИТОГ;ОК.
run_step() {
	local rep="$WORK/$1.txt" t=0
	rm -f "$rep"
	"$V8_DIR/1cv8c" ENTERPRISE /F "$IB" ${AUTH[@]+"${AUTH[@]}"} /DisableUnsafeActionProtection ".*$(basename "$IB").*" \
		/Execute "$EPF" /C "$rep|$2|${3:-}" "${V8_BATCH[@]}" /Out "$WORK/$1.client.log" &
	until [ -f "$rep" ] && grep -q 'ИТОГ;' "$rep"; do
		[ ! -f "$rep" ] && [ $((t % 20)) -eq 18 ] && answer_security
		sleep 2; t=$((t + 2))
		if [ "$t" -gt "$TIMEOUT" ]; then
			echo "Таймаут ${TIMEOUT} с: шаг $1 не дописал отчёт (журнал клиента: $WORK/$1.client.log)"
			return 2
		fi
	done
	tr -d '\r' < "$rep" > "$rep.tmp" && mv "$rep.tmp" "$rep"
	# Клиент завершается сам (ЗавершитьРаботуСистемы); следующий шаг ждёт освобождения базы.
	while pgrep -f "1cv8c ENTERPRISE /F $IB " >/dev/null; do sleep 2; done
	grep -q 'ИТОГ;ОК' "$rep" || { echo "Шаг $1 упал:"; cut -c1-1500 "$rep"; return 1; }
}
FAIL=0

echo "== 1. Номера до обновления =="
run_step before dump "$WORK/before.dump" || { echo "ИТОГ;ОШИБКА"; exit 1; }
grep '^ВЕРСИЯ;' "$WORK/before.txt" | sed 's/^ВЕРСИЯ;/Конфигурация;версия данных базы: /'

echo "== 2. Обновление копии (загрузка XML и реструктуризация, как scripts/ib-sync.sh) =="
T0=$(date +%s)
IB_SYNC_XML_READY=1 bash "$(dirname "${BASH_SOURCE[0]}")/ib-sync.sh" "$IB" > "$WORK/sync.log" 2>&1; RC=$?
T1=$(date +%s)
echo "Загрузка и реструктуризация: $((T1 - T0)) с, код $RC"
if [ "$RC" -ne 0 ]; then tail -20 "$WORK/sync.log"; echo "ИТОГ;ОШИБКА"; exit 1; fi

echo "== 3. Первый запуск: обработчики обновления =="
T0=$(date +%s)
run_step update update; RC=$?
T1=$(date +%s)
echo "Первый запуск клиента с обработчиками: $((T1 - T0)) с, код $RC"
grep '^ТРЕБУЕТСЯ;\|^МОНОПОЛЬНО;\|^ОБНОВЛЕНИЕ;\|^ВЕРСИЯПОСЛЕ;\|^ВЕРСИЯ;' "$WORK/update.txt" | cut -c1-1500
[ "$RC" -eq 0 ] || FAIL=1

echo "== 4. Номера после обновления =="
run_step after dump "$WORK/after.dump" || { echo "ИТОГ;ОШИБКА"; exit 1; }

echo "== 5. Сверка =="
python3 - "$WORK/before.txt" "$WORK/after.txt" "$WORK/before.dump" "$WORK/after.dump" "$SRC_CF/src/Documents" <<'PY' || FAIL=1
import collections, hashlib, os, re, sys
brep, arep, bdump, adump, docdir = sys.argv[1:]
lines = lambda p: [l.rstrip('\n').lstrip('﻿') for l in open(p, encoding='utf-8-sig')]
def meta(p):
    r = {}
    for l in lines(p):
        if l.startswith('ТИП;'):
            _, name, typ, length, cnt = l.split(';')
            r[name] = (typ, int(length), int(cnt))
    return r
def dump(p):
    r = collections.defaultdict(dict)
    for l in lines(p):
        if l:
            name, ref, num = l.split(';', 2)
            r[name][ref] = num
    return r
mb, ma, db, da = meta(brep), meta(arep), dump(bdump), dump(adump)
ver = lambda p: next(l for l in lines(p) if l.startswith('ВЕРСИЯ;')).split(';')[1:]
reg = next((l.split(';')[1] for l in lines(arep) if l.startswith('РЕГИСТР;')), '?')
src_docs = sorted(d for d in os.listdir(docdir) if not d.startswith('.'))
fail = 0
def check(ok, text):
    global fail
    print(('ОК;' if ok else 'ОШИБКА;') + text)
    fail |= not ok
print('Версия до: конфигурация %s, данные %s; после: конфигурация %s, данные %s' % tuple(ver(brep) + ver(arep)))
check(sorted(ma) == src_docs, 'видов документов после обновления %d, в src/cf/src/Documents %d' % (len(ma), len(src_docs)))
check(reg == '53', 'строк регистра НумерацияДокументов после обновления: %s (ожидалось 53)' % reg)
total_b = total_a = bad_types = 0
changed = []
shapes = collections.Counter()
print('Вид документа; тип номера до -> после; длина до -> после; документов до / после; расхождений номеров; хэш до = после')
for name in src_docs:
    tb = mb.get(name, ('нет', 0, 0)); ta = ma.get(name, ('нет', 0, 0))
    b, a = db.get(name, {}), da.get(name, {})
    total_b += len(b); total_a += len(a)
    conv = tb[0] == 'Число' and ta[0] == 'Строка'
    if conv:
        changed.append(name)
    # Сверка буквальная: с 2.0.18.6 обработчик обновления снимает ведущие нули, которые платформа дописывает при смене
    # типа номера с числа на строку, - после обновления номер обязан совпасть с прежним знак в знак.
    norm = lambda s: s.strip()
    miss = 0
    for ref, nb in b.items():
        na = a.get(ref)
        if na is None or norm(na) != nb.strip():
            miss += 1
            if conv and na is not None:
                shapes['с ведущими нулями до длины %d (не исправлено)' % len(na)] += 1
        elif conv:
            # Форма преобразования: точно как число, с ведущими нулями (ширина), с ведущими пробелами.
            if na == nb: shapes['как число, без ведущих нулей'] += 1
            elif na.lstrip(' ') != na: shapes['с ведущими пробелами до длины %d' % len(na)] += 1
            else: shapes['с ведущими нулями до длины %d' % len(na)] += 1
    extra = len(set(a) - set(b))
    hb = hashlib.md5('\n'.join(sorted('%s;%s' % (r, n.strip()) for r, n in b.items())).encode()).hexdigest()
    ha = hashlib.md5('\n'.join(sorted('%s;%s' % (r, norm(n)) for r, n in a.items())).encode()).hexdigest()
    ok = miss == 0 and extra == 0 and tb[2] == ta[2] == len(b) == len(a) and hb == ha
    bad_types += 0 if ok else 1
    print('%s%s; %s -> %s; %d -> %d; %d / %d; %d%s; %s' % ('' if ok else 'ОШИБКА: ', name, tb[0], ta[0], tb[1], ta[1],
        len(b), len(a), miss, ', лишних ссылок %d' % extra if extra else '', 'да' if hb == ha else 'НЕТ'))
check(total_b == total_a, 'документов всего: до %d, после %d' % (total_b, total_a))
# Девять видов со сменой типа - в конфигурации; в базе прежней версии части видов может не быть (появились позже).
absent_num = [n for n in src_docs if mb.get(n, ('нет',))[0] == 'нет']
print('Видов со сменой типа номера число -> строка в этой базе: %d (%s); видов, которых не было в прежней версии: %d (%s)' % (
    len(changed), ', '.join(changed), len(absent_num), ', '.join(absent_num)))
print('Преобразование числовых номеров в строку: ' + ('; '.join('%s - %d' % kv for kv in sorted(shapes.items())) or 'документов этих видов нет'))
check(bad_types == 0, 'номер каждого документа после обновления равен номеру до обновления (видов с расхождением: %d)' % bad_types)
sys.exit(1 if fail else 0)
PY

[ "$FAIL" = 0 ] && echo "ИТОГ;ОК" || { echo "ИТОГ;ОШИБКА"; exit 1; }
