#!/usr/bin/env bash
# Исполняет тело обработки (процедура Главная(Части, Лог), как scripts/print-preview/build_epf.py) в базе клиентом
# 1cv8c /Execute. Только в ВМ: scripts/vm-gate.sh -- bash scripts/run-bsl.sh <база> <тело.bsl> [параметры через |]
# Отчёт - build/run-bsl/<имя тела>.txt (печатается); код 0 - отчёт с ИТОГ;ОК.
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
set +e
IB="$(cd "$1" && pwd)"; BODY="$2"; ARGS="${3:-}"
NAME="$(basename "$BODY" .bsl)"
WORK="$BUILD/run-bsl"; EPF="$WORK/$NAME.epf"; REP="$WORK/$NAME.txt"
mkdir -p "$WORK"
AUTH=()
# RUNBSL_NOAUTH=1 - база без пользователей (только что созданная): вход без имени.
[ -n "${RUNBSL_NOAUTH:-}" ] && SMOKE_USER="" && SMOKE_PWD=""
[ -n "${SMOKE_USER:-}" ] && AUTH+=(/N "$SMOKE_USER")
[ -n "${SMOKE_PWD:-}" ] && AUTH+=(/P "$SMOKE_PWD")
rm -f "$EPF" "$REP"
python3 "$(dirname "${BASH_SOURCE[0]}")/print-preview/build_epf.py" "$NAME" "$BODY" "$WORK/src-$NAME"
"$V8" DESIGNER /F "$IB" ${AUTH[@]+"${AUTH[@]}"} /LoadExternalDataProcessorOrReportFromFiles \
	"$WORK/src-$NAME/$NAME.xml" "$EPF" "${V8_BATCH[@]}" /Out "$WORK/$NAME.build.log"
sleep 3
while pgrep -f "1cv8.*LoadExternalDataProcessor" >/dev/null; do sleep 2; done
[ -f "$EPF" ] || { cat "$WORK/$NAME.build.log"; echo "Обработка не собрана"; exit 1; }
"$V8_DIR/1cv8c" ENTERPRISE /F "$IB" ${AUTH[@]+"${AUTH[@]}"} /DisableUnsafeActionProtection ".*$(basename "$IB").*" \
	/Execute "$EPF" /C "$REP${ARGS:+|$ARGS}" "${V8_BATCH[@]}" /Out "$WORK/$NAME.client.log" &
# Предупреждение безопасности о внешней обработке на копиях клиентских баз не снимается ключом
# /DisableUnsafeActionProtection: ответ Shift+Tab, пробел (как scripts/numbering-conversion.sh).
answer_security() {
	osascript -e 'tell application "System Events" to tell process "1cv8c"' \
		-e 'if not (exists window "1C:Enterprise") then return' -e 'set frontmost to true' \
		-e 'perform action "AXRaise" of window "1C:Enterprise"' -e 'end tell' -e 'delay 1' \
		-e 'tell application "System Events" to key code 48 using shift down' -e 'delay 0.5' \
		-e 'tell application "System Events" to key code 49' >/dev/null 2>&1
}
T=0
until [ -f "$REP" ] && grep -q 'ИТОГ;' "$REP"; do
	sleep 2; T=$((T + 2)); [ "$T" -gt 900 ] && { echo "Таймаут: отчёт не дописан"; exit 2; }
	# Только по запросу (RUNBSL_ANSWER_SECURITY=1): без диалога нажатия уходят в главное окно и открывают в нём другие
	# окна - сеанс зависает (2026-11-27, выбор начальной страницы).
	[ -n "${RUNBSL_ANSWER_SECURITY:-}" ] && [ ! -f "$REP" ] && [ $((T % 20)) -eq 18 ] && answer_security
done
sleep 3
while pgrep -f "1cv8c ENTERPRISE /F $IB " >/dev/null; do sleep 2; done
tr -d '\r' < "$REP"
grep -q 'ИТОГ;ОК' "$REP"
