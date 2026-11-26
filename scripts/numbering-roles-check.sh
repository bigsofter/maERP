#!/usr/bin/env bash
# Номера документов, записанных под ролями (критерий «Роли» приёмки .ai/reports/doc-numbering-acceptance.md): после
# scripts/roles-run.sh сверяет копию базы под ролями (build/ib-roles) с базой гейта, из которой она снята. Каждый новый
# документ видов, которые пишут сценарии tests/ui/role-scenarios.txt, обязан получить номер по настройке (признак
# номера по настройке записан под ролью без права на регистр - через привилегированный режим нумерации).
# Запуск - только в ВМ: scripts/vm-gate.sh -- bash scripts/numbering-roles-check.sh
# Итог - также в build/gate/numbering-roles-<версия>.txt.
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
set +e
GATE_IB="${GATE_IB:-$BUILD/ib-gate}"
ROLES_IB="${ROLES_IB:-$BUILD/ib-roles}"
WORK="$BUILD/numbering-check/roles"
NAME="НомераПодРолями"
EPF="$WORK/$NAME.epf"
VERSION="$(sed -n 's:.*<version>\(.*\)</version>.*:\1:p' "$SRC_CF/src/Configuration/Configuration.mdo" | head -1)"
OUT="$BUILD/gate/numbering-roles-$VERSION.txt"
mkdir -p "$WORK" "$BUILD/gate"
exec > >(tee "$OUT") 2>&1
AUTH=()
[ -n "${SMOKE_USER:-}" ] && AUTH+=(/N "$SMOKE_USER")
[ -n "${SMOKE_PWD:-}" ] && AUTH+=(/P "$SMOKE_PWD")
echo "== Номера документов, записанных под ролями: версия $VERSION, $(date '+%Y-%m-%d %H:%M:%S') =="
for IB in "$GATE_IB" "$ROLES_IB"; do
	[ -f "$IB/1Cv8.1CD" ] || { echo "Нет базы $IB"; echo "ИТОГ;ОШИБКА"; exit 1; }
done
BODY="$(dirname "${BASH_SOURCE[0]}")/numbering-roles/run.bsl"
rm -f "$EPF"
python3 "$(dirname "${BASH_SOURCE[0]}")/print-preview/build_epf.py" "$NAME" "$BODY" "$WORK/src"
"$V8" DESIGNER /F "$GATE_IB" ${AUTH[@]+"${AUTH[@]}"} /LoadExternalDataProcessorOrReportFromFiles \
	"$WORK/src/$NAME.xml" "$EPF" "${V8_BATCH[@]}" /Out "$WORK/build.log"
sleep 3
while pgrep -f "1cv8.*LoadExternalDataProcessor" >/dev/null; do sleep 2; done
[ -f "$EPF" ] || { cat "$WORK/build.log"; echo "Обработка проверки не собрана"; echo "ИТОГ;ОШИБКА"; exit 1; }
count() {
	local ib="$1" rep="$WORK/$2.txt" t=0
	rm -f "$rep"
	"$V8_DIR/1cv8c" ENTERPRISE /F "$ib" ${AUTH[@]+"${AUTH[@]}"} /DisableUnsafeActionProtection ".*$(basename "$ib").*" \
		/Execute "$EPF" /C "$rep" "${V8_BATCH[@]}" /Out "$WORK/$2.client.log" &
	until [ -f "$rep" ] && grep -q 'ИТОГ;' "$rep"; do
		sleep 2; t=$((t + 2))
		[ "$t" -gt 600 ] && { echo "Таймаут: $2 не дописал отчёт"; return 2; }
	done
	sleep 3
	while pgrep -f "1cv8c ENTERPRISE /F $ib " >/dev/null; do sleep 2; done
	tr -d '\r' < "$rep" > "$rep.tmp" && mv "$rep.tmp" "$rep"
	grep -q 'ИТОГ;ОК' "$rep" || { echo "Проверка $2 упала:"; cut -c1-600 "$rep"; return 1; }
}
count "$GATE_IB" gate || { echo "ИТОГ;ОШИБКА"; exit 1; }
count "$ROLES_IB" roles || { echo "ИТОГ;ОШИБКА"; exit 1; }
python3 - "$WORK/gate.txt" "$WORK/roles.txt" <<'PY'
import sys
def load(p):
    r = {}
    for l in open(p, encoding='utf-8-sig'):
        f = l.rstrip('\n').split(';')
        if f[0] == 'ВИД':
            r[f[1]] = (int(f[2]), int(f[3]), f[4])
    return r
b, a = load(sys.argv[1]), load(sys.argv[2])
fail = False; written = 0
print('Вид; документов в базе гейта -> после прогона под ролями; из них по настройке; последний номер по настройке')
for k in a:
    nb, sb, _ = b.get(k, (0, 0, ''))
    na, sa, last = a[k]
    new, new_set = na - nb, sa - sb
    written += new
    ok = new == new_set
    fail |= not ok
    print('%s%s; %d -> %d; %d -> %d; %s' % ('' if ok else 'ОШИБКА: ', k, nb, na, sb, sa, last or '-'))
    if new:
        print('%s;%s: записано под ролями %d, номер по настройке у %d' % ('ОК' if ok else 'ОШИБКА', k, new, new_set))
if written == 0:
    print('ОШИБКА;под ролями не записано ни одного документа - сверять нечего'); fail = True
sys.exit(1 if fail else 0)
PY
[ $? = 0 ] && echo "ИТОГ;ОК" || { echo "ИТОГ;ОШИБКА"; exit 1; }
