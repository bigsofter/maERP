#!/usr/bin/env bash
# Расширенная проверка модулей (как шаг 1б scripts/smoke.sh) на заданной базе: число строк и новые против базы известных.
source "$(dirname "${BASH_SOURCE[0]}")/../env.sh"
set +e
IB="$1"; OUT="$BUILD/extcheck-$(basename "$IB").log"
AUTH=(); [ -n "${SMOKE_USER:-}" ] && AUTH+=(/N "$SMOKE_USER"); [ -n "${SMOKE_PWD:-}" ] && AUTH+=(/P "$SMOKE_PWD")
rm -f "$OUT"
"$V8" DESIGNER /F "$IB" "${AUTH[@]}" /CheckConfig -ThinClient -Server -ExtendedModulesCheck "${V8_BATCH[@]}" /Out "$OUT"
RC=$?
sleep 3; while pgrep -f "1cv8 DESIGNER /F $IB " >/dev/null; do sleep 2; done
# Конфигуратор отвечает 1 и при найденных замечаниях; нет отчёта - проверка не выполнилась (ревью кода).
[ -s "$OUT" ] || { echo "Проверка не выполнилась (код $RC, отчёта $OUT нет)"; exit 1; }
norm(){ sed -e 's/^\xEF\xBB\xBF//' -e 's/\r$//' "$1" | sed '/^[[:space:]]*$/d' | LC_ALL=C sort -u; }
echo "строк: $(norm "$OUT" | wc -l); новых: $(comm -13 <(norm "$BUILD/checkconfig-baseline.txt") <(norm "$OUT") | wc -l)"
NEW="$(comm -13 <(norm "$BUILD/checkconfig-baseline.txt") <(norm "$OUT"))"
[ -n "$NEW" ] && { echo "$NEW"; exit 1; }
exit 0
