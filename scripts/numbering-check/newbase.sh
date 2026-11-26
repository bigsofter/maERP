#!/usr/bin/env bash
# Критерий 2 приёмки doc-numbering: пустая база из CF базы гейта → первый запуск (обработчики начального заполнения)
# → строки настройки нумерации по умолчанию. Только в ВМ: scripts/vm-gate.sh -- bash scripts/numbering-check/newbase.sh
source "$(dirname "${BASH_SOURCE[0]}")/../env.sh"
set +e
IB="$BUILD/ib-numnew"; CF="$BUILD/numbering-check/gate.cf"
mkdir -p "$BUILD/numbering-check"
OUT="$BUILD/gate/numbering-newbase-$(sed -n 's:.*<version>\(.*\)</version>.*:\1:p' "$SRC_CF/src/Configuration/Configuration.mdo" | head -1).txt"
bash "$(dirname "${BASH_SOURCE[0]}")/../cf-dump.sh" "$BUILD/ib-gate" "$CF" > "$BUILD/numbering-check/newbase-dump.log" 2>&1 || { echo "CF не выгружен"; exit 1; }
rm -rf "$IB"; mkdir -p "$IB"
"$V8" CREATEINFOBASE "File=$IB" /UseTemplate "$CF" "${V8_BATCH[@]}" /Out "$BUILD/numbering-check/newbase-create.log"
sleep 3; while pgrep -f "1cv8 CREATEINFOBASE" >/dev/null; do sleep 2; done
[ -f "$IB/1Cv8.1CD" ] || { cat "$BUILD/numbering-check/newbase-create.log"; echo "База не создана"; exit 1; }
echo "== Новая база из CF базы гейта (дерево $("$(dirname "${BASH_SOURCE[0]}")/../srchash.sh")), $(date '+%Y-%m-%d %H:%M:%S') ==" > "$OUT"
RUNBSL_NOAUTH=1 bash "$(dirname "${BASH_SOURCE[0]}")/../run-bsl.sh" "$IB" "$(dirname "${BASH_SOURCE[0]}")/newbase.bsl" >> "$OUT" 2>&1
RC=$?
echo "rc=$RC" >> "$OUT"
cat "$OUT"
exit $RC
