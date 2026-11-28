#!/usr/bin/env bash
# Гейт базы одной командой: src/cf -> отдельная база гейта -> CheckConfig, смок, тесты документов -> штамп.
# Использование: scripts/gate.sh            прогон (GATE_MODE=auto: тесты интерфейса по составу правки)
#                GATE_MODE=full scripts/gate.sh   полный прогон - перед релизом обязателен
#                scripts/gate.sh --check    только ответить, есть ли штамп PASS на текущее дерево src/cf
#                scripts/gate.sh --check-full   то же, но штамп должен быть полного прогона (релиз)
#
# Выборочный гейт (решение владельца 2026-11-28): CheckConfig, смок и тесты документов - всегда полностью (быстрые);
# тесты интерфейса - строки tests/ui по объектам, которые задевает правка относительно GATE_BASE (по умолчанию HEAD),
# см. scripts/impact.py. Правка ядра (общие формы, роли, подсистемы, ПВХ, интерфейс конфигурации, тест-клиент,
# общий модуль с широким кругом вызывающих) - полный прогон. Штамп выборочного прогона помечен «выборочно: ...».
#
# Зачем (разбор качества 2026-11-21): из 204 финальных проверок 185 шли без тестов на базе - build/ib
# обновляет из EDT владелец, и она занята IDE. Сборки уходили на тест со статикой и вердиктом
# «ALL GATES PASSED». У гейта своя база build/ib-gate: её не открывает никто, кроме этого скрипта,
# поэтому прогон не зависит ни от владельца, ни от EDT.
#
# База гейта создаётся копией GATE_IB_SOURCE (по умолчанию build/ib-kp, иначе build/ib) при первом запуске.
# Порог смока и тестов - scripts/smoke-floor.txt: меньше проверок, чем записано, или пропущенный сценарий -
# провал, а не «пройдено» (20.11 смок дал 0 клиентских проверок при 100 пропусках и остался зелёным).
#
# Итог - строка в build/gate-stamps.txt: результат, отпечаток src/cf (scripts/srchash.sh), версия, время.
# Время: выгрузка ~4 мин, загрузка ~2 мин, CheckConfig ~4 мин, смок до 20 мин, тесты документов ~20 мин,
# тесты интерфейса ~25 мин.
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
set +e
SCRIPTS="$(dirname "${BASH_SOURCE[0]}")"
GATE_IB="${GATE_IB:-$BUILD/ib-gate}"
STAMPS="$BUILD/gate-stamps.txt"
LOG_DIR="$BUILD/gate"
mkdir -p "$LOG_DIR"

version() { sed -n 's:.*<version>\(.*\)</version>.*:\1:p' "$SRC_CF/src/Configuration/Configuration.mdo" | head -1; }

if [ "${1:-}" = "--check" ] || [ "${1:-}" = "--check-full" ]; then
	TREE="$("$SCRIPTS/srchash.sh")"
	# Действует последняя строка по дереву: PASS, за которым на том же дереве пришёл FAIL, штампом не считается.
	LAST="$(grep -E "^[A-Z]+ $TREE " "$STAMPS" 2>/dev/null | tail -1)"
	if [ "${1:-}" = "--check-full" ] && [[ "$LAST" == *"выборочно"* ]]; then
		echo "Штамп на дерево $TREE - выборочного прогона; для релиза нужен GATE_MODE=full scripts/gate.sh"
		exit 1
	fi
	if [[ "$LAST" == "PASS $TREE "* ]]; then
		echo "$LAST"
		exit 0
	fi
	echo "Штампа гейта базы на текущее дерево src/cf нет ($TREE) - нужен scripts/gate.sh"
	exit 1
fi

if [ -z "${SMOKE_USER:-}" ] || [ -z "${SMOKE_PWD:-}" ]; then
	echo "SMOKE_USER/SMOKE_PWD не заданы - база не пустит" >&2
	exit 1
fi

if [ ! -f "$GATE_IB/1Cv8.1CD" ]; then
	SRC_IB="${GATE_IB_SOURCE:-}"
	if [ -z "$SRC_IB" ]; then
		if [ -f "$BUILD/ib-kp/1Cv8.1CD" ]; then SRC_IB="$BUILD/ib-kp"; else SRC_IB="$IB_BUILD"; fi
	fi
	echo "== База гейта не найдена - создаю копией $SRC_IB =="
	mkdir -p "$GATE_IB"
	cp "$SRC_IB/1Cv8.1CD" "$GATE_IB/1Cv8.1CD" || { echo "Не удалось скопировать базу" >&2; exit 1; }
fi

# Отладочные переменные урезают прогон и отключают порог (SMOKE_MODE, DOCTESTS_ONLY) или подменяют список форм:
# унаследованные из окружения, они дали бы штамп на неполную проверку.
unset SMOKE_MODE DOCTESTS_ONLY UITEST_FORMS UITEST_ROLES UITEST_SHOT

# Тесты интерфейса - последний шаг, а на заблокированном экране они не идут: проверяем блокировку до часа работы
# и не даём дисплею уснуть (экран блокировался по простою, пока шли смок и тесты документов - прогон 2026-11-22).
LOCK_STATE="$(ioreg -n Root -d1 2>/dev/null || true)"
if [[ "$LOCK_STATE" == *'CGSSessionScreenIsLocked"=Yes'* ]]; then
	echo "Экран заблокирован: тесты интерфейса не исполнятся. Разблокировать и запустить заново." >&2
	exit 1
fi
caffeinate -d -i -u -w $$ &

TREE_BEFORE="$("$SCRIPTS/srchash.sh")"
VERSION="$(version)"
echo "== Гейт базы: версия $VERSION, дерево $TREE_BEFORE, база $GATE_IB =="

RESULT=PASS
NOTE=""
# Выбор тестов интерфейса по составу правки (scripts/impact.py); GATE_MODE=full - полный прогон.
UI_SELECTED=""
if [ "${GATE_MODE:-auto}" != full ]; then
	IMPACT="$(python3 "$SCRIPTS/impact.py" "$LOG_DIR/ui-selected.txt" 2>&1)"
	echo "$IMPACT" | cut -c1-300
	if [[ "$IMPACT" == *"РЕЖИМ;ВЫБОРОЧНО"* ]]; then
		UI_SELECTED="$LOG_DIR/ui-selected.txt"
		UI_COUNT="$(echo "$IMPACT" | sed -n 's/^СТРОК;\(.*\)$/\1/p')"
	fi
fi
fail() { RESULT=FAIL; NOTE="${NOTE:+$NOTE; }$1"; echo "ПРОВАЛ: $1"; }

# Выгрузка EDT иногда падает на гонке (память edt-export-race) - один повтор.
SYNC_OK=0
for attempt in 1 2; do
	echo "== Синхронизация базы, попытка $attempt =="
	if bash "$SCRIPTS/ib-sync.sh" "$GATE_IB" > "$LOG_DIR/sync-$attempt.log" 2>&1; then SYNC_OK=1; break; fi
	tail -15 "$LOG_DIR/sync-$attempt.log"
done
[ "$SYNC_OK" -eq 1 ] || fail "база не синхронизирована с src/cf (журнал $LOG_DIR/sync-*.log)"

# «Грязные» данные: сценарии интерфейса идут по документам без контрагента, непроведённым и помеченным на
# удаление. Скрипт повторно ничего не добавляет; на пересозданной базе гейта без него данные были бы «чистыми».
if [ "$RESULT" = PASS ]; then
	echo "== «Грязные» данные базы гейта =="
	bash "$SCRIPTS/dirty-data.sh" "$GATE_IB" > "$LOG_DIR/dirty.log" 2>&1 || fail "«грязные» данные (журнал $LOG_DIR/dirty.log)"
	tail -3 "$LOG_DIR/dirty.log"
fi

if [ "$RESULT" = PASS ]; then
	export SMOKE_START_TIMEOUT="${SMOKE_START_TIMEOUT:-600}"
	echo "== Смок =="
	# Код 141 без строк в журнале - SIGPIPE на старте клиента, не результат: один повтор.
	for attempt in 1 2; do
		SMOKE_FLOOR=1 bash "$SCRIPTS/smoke.sh" "$GATE_IB" > "$LOG_DIR/smoke.log" 2>&1; RC=$?
		[ "$RC" -ne 141 ] && break
	done
	tail -25 "$LOG_DIR/smoke.log"
	[ "$RC" -eq 0 ] || fail "смок (журнал $LOG_DIR/smoke.log)"

	echo "== Тесты документов =="
	for attempt in 1 2; do
		SMOKE_FLOOR=1 bash "$SCRIPTS/doctests.sh" "$GATE_IB" > "$LOG_DIR/doctests.log" 2>&1; RC=$?
		[ "$RC" -ne 141 ] && break
	done
	grep -a 'ИТОГ;\|ОШИБКА;\|ПРОПУСК;\|ТЕСТЫ\|ПОРОГ' "$LOG_DIR/doctests.log" | tail -30
	[ "$RC" -eq 0 ] || fail "тесты документов (журнал $LOG_DIR/doctests.log)"

	# Уровень 4: формы на клиенте (обход закладок, команды сортировки и обновления) и сценарии ввода - под
	# администратором. Окна тест-клиента на время шага появляются на экране.
	echo "== Тесты интерфейса на клиенте =="
	if [ -n "$UI_SELECTED" ] && [ ! -s "$UI_SELECTED" ]; then
		echo "Правка не задевает формы тестов интерфейса - шаг пропущен (выборочный гейт)"
		NOTE="${NOTE:+$NOTE; }выборочно: интерфейс 0 из ${UI_COUNT#* из }"
	elif [ -n "$UI_SELECTED" ]; then
		# Выборочно: свой список, без порога числа форм (порог - для полного прогона).
		UITEST_GATE=1 UITEST_FORMS="$UI_SELECTED" bash "$SCRIPTS/uitest.sh" "$GATE_IB" > "$LOG_DIR/uitest.log" 2>&1; RC=$?
		grep -a '^ИТОГ;Ролей\|^ОШИБКА;\|ТЕСТЫ\|ПОРОГ' "$LOG_DIR/uitest.log" | cut -c1-400 | tail -30
		[ "$RC" -eq 0 ] || fail "тесты интерфейса (отчёт $BUILD/uitest-report.txt)"
		NOTE="${NOTE:+$NOTE; }выборочно: интерфейс $UI_COUNT"
	else
		UITEST_GATE=1 SMOKE_FLOOR=1 bash "$SCRIPTS/uitest.sh" "$GATE_IB" > "$LOG_DIR/uitest.log" 2>&1; RC=$?
		grep -a '^ИТОГ;Ролей\|^ОШИБКА;\|ТЕСТЫ\|ПОРОГ' "$LOG_DIR/uitest.log" | cut -c1-400 | tail -30
		[ "$RC" -eq 0 ] || fail "тесты интерфейса (отчёт $BUILD/uitest-report.txt)"
	fi
fi

TREE_AFTER="$("$SCRIPTS/srchash.sh")"
if [ "$TREE_AFTER" != "$TREE_BEFORE" ]; then
	fail "src/cf менялся во время прогона ($TREE_BEFORE -> $TREE_AFTER): проверена смесь, прогон повторить"
fi

echo "$RESULT $TREE_BEFORE $VERSION $(date '+%Y-%m-%dT%H:%M:%S')${NOTE:+ $NOTE}" >> "$STAMPS"
if [ "$RESULT" = PASS ]; then
	echo "ГЕЙТ БАЗЫ ПРОЙДЕН: версия $VERSION, дерево $TREE_BEFORE"
	exit 0
fi
echo "ГЕЙТ БАЗЫ НЕ ПРОЙДЕН: $NOTE"
exit 1
