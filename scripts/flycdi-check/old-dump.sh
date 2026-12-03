#!/usr/bin/env bash
# Старая база FlyCDI (Commerce) из .dt → файловая база build/ib-flycdi-old → выгрузка конфигурации в XML
# build/flycdi-old/xml (для сравнения доработок с maERP). Только в ВМ: scripts/vm-gate.sh -- bash scripts/flycdi-check/old-dump.sh
source "$(dirname "${BASH_SOURCE[0]}")/../env.sh"
set +e
DT="$BUILD/flycdi-old/flycdi.dt"; IB="$BUILD/ib-flycdi-old"; XML="$BUILD/flycdi-old/xml"
AUTH=(); [ -n "${SMOKE_USER:-}" ] && AUTH+=(/N "$SMOKE_USER"); [ -n "${SMOKE_PWD:-}" ] && AUTH+=(/P "$SMOKE_PWD")
[ -f "$DT" ] || { echo "нет $DT"; exit 1; }
rm -rf "$IB"; mkdir -p "$IB"
"$V8" CREATEINFOBASE "File=$IB" "${V8_BATCH[@]}" /Out "$BUILD/flycdi-old/create.log"; sleep 3
while pgrep -f "1cv8 CREATEINFOBASE" >/dev/null; do sleep 2; done
"$V8" DESIGNER /F "$IB" /RestoreIB "$DT" "${V8_BATCH[@]}" /Out "$BUILD/flycdi-old/restore.log"; echo restore=$?
# NO_XML=1 - только база из .dt, без выгрузки XML (повторный перенос на свежей копии).
[ -n "${NO_XML:-}" ] && exit 0
rm -rf "$XML"; mkdir -p "$XML"
"$V8" DESIGNER /F "$IB" "${AUTH[@]}" /DumpConfigToFiles "$XML" -Format Hierarchical "${V8_BATCH[@]}" /Out "$BUILD/flycdi-old/dump.log"; echo dump=$?
cat "$BUILD/flycdi-old/restore.log" "$BUILD/flycdi-old/dump.log" 2>/dev/null | tail -5
ls "$XML" | head; find "$XML" -type f | wc -l
