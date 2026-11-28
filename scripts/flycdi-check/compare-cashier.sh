#!/usr/bin/env bash
# Сверка рабочего места кассира под реальным пользователем в старой базе клиента и в её копии, обновлённой на maERP:
# временный пароль на обеих копиях, снимок окна кассы (UITEST_SHOT) под этим пользователем. Только в ВМ:
# scripts/vm-gate.sh -- bash scripts/flycdi-check/compare-cashier.sh "<пользователь>" <метка> <база>... (метка - в имени снимка)
source "$(dirname "${BASH_SOURCE[0]}")/../env.sh"
set +e
USR="$1"; LABEL="$2"; shift 2
PWD_TMP="T$(dd if=/dev/urandom bs=12 count=1 2>/dev/null | od -An -tx1 | tr -d ' \n')"
LIST="$BUILD/uitest/cashier-shot.txt"
mkdir -p "$BUILD/uitest" "$BUILD/gate"
# SHOT_START=1 - снимок начальной страницы сразу после входа (без открытия кассы командой).
if [ -n "${SHOT_START:-}" ]; then
	echo "Начальная;начальная;;снимок=" > "$LIST"
else
	echo "DataProcessor.VentesEnDetail;e1cib/app/Обработка.VentesEnDetail;Обработка.VentesEnDetail.;снимок=" > "$LIST"
fi
for IB in "$@"; do
	TAG="$LABEL-$(basename "$IB")"
	bash "$(dirname "${BASH_SOURCE[0]}")/../run-bsl.sh" "$IB" "$(dirname "${BASH_SOURCE[0]}")/set-password.bsl" "$USR|$PWD_TMP" | grep "ПАРОЛЬ\|ИТОГ"
	# Тест-менеджер (администратор) запускает внешнюю обработку: на копии базы клиента у него включено предупреждение.
	bash "$(dirname "${BASH_SOURCE[0]}")/../run-bsl.sh" "$IB" "$(dirname "${BASH_SOURCE[0]}")/no-unsafe-warning.bsl" "$SMOKE_USER" | grep "ЗАЩИТА\|ИТОГ"
	# Через roles-run.sh: его сторож нажимает Enter на диалоге лицензии у входа не-администратора.
	ROLES_IB="$IB" ROLES_KEEP=1 UITEST_FORMS="$LIST" UITEST_AS_USER="$USR" UITEST_AS_PWD="$PWD_TMP" \
		UITEST_SHOT="$BUILD/gate/cashier-$TAG.png" bash "$(dirname "${BASH_SOURCE[0]}")/../roles-run.sh" \
		"$BUILD/gate/cashier-$TAG.log" "Администратор" > /dev/null 2>&1
	echo "$TAG: код $?, снимок $(ls -la "$BUILD/gate/cashier-$TAG.png" 2>/dev/null | awk '{print $5}') байт"
	grep "^ОШИБКА\|^ИТОГ" "$BUILD/uitest-report.txt" | head -5
done
