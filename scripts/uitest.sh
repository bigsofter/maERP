#!/usr/bin/env bash
# Тесты интерфейса (уровень 4): обход форм на клиенте через тест-клиент, под администратором и под ролями.
# Использование: scripts/uitest.sh [каталог-базы]        (по умолчанию build/ib-gate)
#                UITEST_ROLES="Администратор Кладовщик" scripts/uitest.sh    часть ролей (отладка, без порога)
#                UITEST_CLIENT_ARGS="/DEBUG" - ключи запуска тест-клиента (отладка: подробности окна ошибки)
#                UITEST_FORMS=<файл> - свой список форм вместо tests/ui/forms.txt (отладка)
#
# Тест-менеджер (администратор, /TESTMANAGER) выполняет tests/ui/core.bsl внешней обработкой и управляет
# тест-клиентом (/TESTCLIENT), запущенным под пользователем роли. Роли не нужны права ни на тесты, ни на
# внешние обработки - в поставку конфигурации ничего не добавляется. Пользователей «Тест <Роль>» заводит
# tests/ui/role-users.bsl, пароль - build/gate/role-users.env (в git не попадает).
# Формы - tests/ui/forms.txt; под ролью обходятся те, на объект которых у роли есть «Просмотр».
# Итог - build/uitest-report.txt; порог ФормОбойдено и КомандНажато - scripts/smoke-floor.txt (SMOKE_FLOOR=1).
# План, факты пробы и критерии: docs/plans/ui-tests.md.
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"
set +e
SCRIPTS="$(dirname "${BASH_SOURCE[0]}")"
IB="${1:-$BUILD/ib-gate}"
WORK="$BUILD/uitest"
REPORT="$BUILD/uitest-report.txt"
PORT="${UITEST_PORT:-1548}"
TIMEOUT="${UITEST_TIMEOUT:-2700}"
# Сторож зависшего сеанса: без явного UITEST_TIMEOUT предел сеанса - по числу строк его списка (5 мин + 1 мин на
# строку, не больше 2700 с): зависший сеанс выборочного прогона не ждёт 45 минут (решение владельца 2026-11-28).
session_timeout() {
	if [ -n "${UITEST_TIMEOUT:-}" ]; then echo "$UITEST_TIMEOUT"; return; fi
	local n; n=$(grep -c . "$1" 2>/dev/null || echo 40)
	local t=$((300 + 60 * n)); [ "$t" -gt 2700 ] && t=2700; echo "$t"
}
ALL_ROLES="${UITEST_ALL_ROLES:-Администратор ОператорПроизводства+ИзменениеЗаказаПоставщику ОператорПроизводства Кладовщик МенеджерПоПродажам МенеджерПоПродажам+ПросмотрОтчетов МенеджерПоЗакупкам Казначей Оператор ОператорПроизводства+ЧтениеЗаказаПоставщику ОператорПроизводства+СкладскиеОрдера ОператорПроизводства+СкладскиеОрдера+ЧтениеЗаказаПоставщику Руководитель PDV ПросмотрОтчетов ОператорПроизводства+ТолькоСвойСклад ОператорПроизводства+ПотребностиТорговыхТочек+ТолькоСвойСклад}"
# Набор с изменением заказа поставщику идёт раньше оператора: его сценарий записывает заказ поставщику, на который
# опирается сценарий отказа прямого поступления у оператора (tests/ui/role-scenarios.txt).
ROLES="${UITEST_ROLES:-$ALL_ROLES}"
[ "${UITEST_GATE:-0}" = 1 ] && ROLES="Администратор"
ENVF="$BUILD/gate/role-users.env"
V8C="$V8_DIR/1cv8c"
mkdir -p "$WORK" "$BUILD/gate"

[ -n "${SMOKE_USER:-}" ] && [ -n "${SMOKE_PWD:-}" ] || { echo "SMOKE_USER/SMOKE_PWD не заданы" >&2; exit 1; }
[ -f "$ENVF" ] || ( umask 077; echo "UITEST_PWD=$(python3 -c 'import secrets;print(secrets.token_urlsafe(12))')" > "$ENVF" )
source "$ENVF"

wait_mark() {  # wait_mark <файл> <секунд>
	local i=0
	while [ "$i" -lt "$2" ]; do
		[ -f "$1" ] && grep -q 'ИТОГ;' "$1" && return 0
		sleep 2; i=$((i + 2))
	done
	return 1
}
stop_clients() {
	pkill -f "TESTCLIENT -TPort $PORT" 2>/dev/null
	pkill -f "TESTMANAGER.*$WORK" 2>/dev/null
	# Под пользователем роли запускалка порождает дочерний клиент (MNG_ENTERPRISE) без ключа TESTCLIENT в строке
	# запуска: он переживал остановку и держал порт следующей роли.
	pkill -f "MNG_ENTERPRISE /F$IB" 2>/dev/null
	sleep 2
}
# Снимок окна тест-клиента (UITEST_SHOT=<png>, строка формы с четвёртым полем «снимок=<страница>»): ждёт
# файл-сигнал ядра, выводит клиент на передний план и снимает его самое большое окно по идентификатору -
# чужие окна в снимок не попадают. Перехват фокуса на экране владельца - только с его разрешения. Размер окна -
# UITEST_SHOT_SIZE="ширина, высота" (по умолчанию 1500, 900; узкое окно 8.5 совмещает командные панели).
shoot() {  # shoot <файл-сигнал> <png>
	local i=0 pid id best
	rm -f "$1"
	[ -x "$WORK/wins" ] || swiftc -O "$ROOT/tests/ui/wins.swift" -o "$WORK/wins" || return 1
	while [ ! -f "$1" ] && [ "$i" -lt "$TIMEOUT" ]; do sleep 1; i=$((i + 1)); done
	[ -f "$1" ] || return 1
	# UITEST_SHOT_QUICK - весь экран сразу, без вывода окна вперёд и смены размера: всплывающее оповещение 8.5 гаснет
	# за секунды («В потребность» со ссылкой на потребность, сборка 2.0.19.12).
	if [ -n "${UITEST_SHOT_QUICK:-}" ]; then
		screencapture -x "$2" && echo "Снимок: $2"
		return
	fi
	pid="$(pgrep -f "MNG_ENTERPRISE /F$IB" | head -1)"
	[ -n "$pid" ] || pid="$(pgrep -f "TESTCLIENT -TPort $PORT" | head -1)"
	for i in 1 2; do
		osascript -e "tell application \"System Events\" to set frontmost of (first process whose unix id is $pid) to true" \
			2>/dev/null
		sleep 4
	done
	# Окно ставится в левый верхний угол: после смены размера оно уходило за край экрана ВМ (снимки 2.0.19.10).
	osascript -e "tell application \"System Events\" to tell (first process whose unix id is $pid) to set position of window 1 to {0, 40}" \
		2>/dev/null
	osascript -e "tell application \"System Events\" to tell (first process whose unix id is $pid) to set size of window 1 to {${UITEST_SHOT_SIZE:-1500, 900}}" \
		2>/dev/null
	sleep "${UITEST_SHOT_WAIT:-3}"
	# После смены размера клиент 8.5 перерисовывал окно не целиком (поверх формы оставались куски прежней раскладки,
	# снимки 2.0.19.10): размер покачивается на точку и возвращается - окно перерисовывается полностью.
	osascript -e "tell application \"System Events\" to tell (first process whose unix id is $pid) to set size of window 1 to {${UITEST_SHOT_SIZE:-1500, 900}}" \
		-e "tell application \"System Events\" to tell (first process whose unix id is $pid) to set size of window 1 to {1400, 800}" \
		2>/dev/null
	sleep 3
	osascript -e "tell application \"System Events\" to tell (first process whose unix id is $pid) to set size of window 1 to {${UITEST_SHOT_SIZE:-1500, 900}}" \
		2>/dev/null
	sleep 4
	best="$("$WORK/wins" | awk -v p="$pid" '$2==p && $3==0 {print $4*$5, $1}' | sort -rn | head -1 | cut -d' ' -f2)"
	if [ -n "${UITEST_SHOT_DIAG:-}" ]; then  # разбор пустого снимка: все окна 1С и весь экран рядом со снимком окна
		{ echo "pid=$pid best=$best"; "$WORK/wins"; } > "${2%.png}-wins.txt"
		screencapture -x "${2%.png}-screen.png"
	fi
	[ -n "$best" ] && screencapture -x -o -l"$best" "$2" && echo "Снимок: $2"
}
build_epf() {  # build_epf <имя> <сборщик> <модуль>
	local stamp="$WORK/$1.built"
	python3 "$2" "$1" "$3" "$WORK/src-$1" || return 1
	# Свежесть .epf - по отметке перед сборкой, а не по времени модуля: модуль приходит с хоста с его временем, а часы ВМ
	# отставали на час (2026-12-14) - собранная обработка выходила «старше» только что правленного модуля.
	rm -f "$WORK/$1.epf"; touch "$stamp"
	"$V8" DESIGNER /F "$IB" /N "$SMOKE_USER" /P "$SMOKE_PWD" /LoadExternalDataProcessorOrReportFromFiles \
		"$WORK/src-$1/$1.xml" "$WORK/$1.epf" "${V8_BATCH[@]}" /Out "$WORK/build-$1.log" || true
	local i=0
	while pgrep -f "1cv8.*LoadExternalDataProcessor" >/dev/null && [ "$i" -lt 120 ]; do sleep 2; i=$((i + 2)); done
	[ -s "$WORK/$1.epf" ] && ! [ "$stamp" -nt "$WORK/$1.epf" ] || { echo "Обработка $1 не собралась:"; cat "$WORK/build-$1.log"; return 1; }
}

# Сценарии ввода строки исполняются только на разблокированном экране: при заблокированном сеансе клиент не
# переходит по ячейкам, и сценарии падают с «до колонки … не дошёл» (прогоны 2026-11-21 20:06 и 23:00). Обход форм
# и проход по строкам от блокировки не зависят. Сон дисплея на время прогона запрещает caffeinate.
# Свой список (UITEST_FORMS, отладка) идёт и на заблокированном экране. Вывод ioreg берётся в переменную: «| grep -q»
# под pipefail закрывал конвейер раньше ioreg, и блокировка читалась как «не заблокирован».
screen_locked() { local state; state="$(ioreg -n Root -d1 2>/dev/null || true)"; [[ "$state" == *'CGSSessionScreenIsLocked"=Yes'* ]]; }
if screen_locked && [ -z "${UITEST_FORMS:-}" ]; then
	echo "ОШИБКА;прогон;экран заблокирован: сценарии ввода на клиенте не исполняются - разблокировать и повторить"
	echo "ТЕСТЫ НЕ ПРОЙДЕНЫ"; exit 1
fi
caffeinate -d -i -w $$ &

# Порт тест-клиента занят клиентом другой базы - менеджер подключился бы к нему и проверил чужие формы.
stop_clients
if lsof -nP -iTCP:"$PORT" -sTCP:LISTEN >/dev/null 2>&1; then
	echo "ОШИБКА;прогон;порт $PORT занят другим процессом (UITEST_PORT=<другой порт> или остановить его)"
	echo "ТЕСТЫ НЕ ПРОЙДЕНЫ"; exit 1
fi

echo "== Тесты интерфейса: база $IB =="
build_epf ПользователиРолей "$ROOT/scripts/print-preview/build_epf.py" "$ROOT/tests/ui/role-users.bsl" || exit 1
build_epf ТестыИнтерфейса "$ROOT/tests/ui/build_epf.py" "$ROOT/tests/ui/core.bsl" || exit 1

# Пользователи создаются и для наборов, названных только в UITEST_ROLES: иначе вход такого набора не проходит.
ROLE_LIST="$(echo "$ALL_ROLES $ROLES" | tr ' ' '\n' | grep -v '^Администратор$' | awk 'NF && !seen[$0]++' | paste -sd, -)"
USERS_REP="$WORK/users-report.txt"
: > "$USERS_REP"
"$V8C" ENTERPRISE /F "$IB" /N "$SMOKE_USER" /P "$SMOKE_PWD" /Execute "$WORK/ПользователиРолей.epf" \
	/C "$USERS_REP|$UITEST_PWD|$ROLE_LIST" "${V8_BATCH[@]}" /Out "$WORK/users-client.log" &
if ! wait_mark "$USERS_REP" 300 || ! grep -q 'ИТОГ;ОК' "$USERS_REP"; then
	echo "Пользователи ролей не заведены:"; cat "$USERS_REP"
	echo "ТЕСТЫ НЕ ПРОЙДЕНЫ"; exit 1
fi
sleep 3

: > "$REPORT"
FAILED=0
for ROLE in $ROLES; do
	FORMS="$WORK/forms-$ROLE.txt"
	ROLE_REP="$WORK/report-$ROLE.txt"
	python3 - "$ROOT" "$ROLE" > "$FORMS" <<'PY'
import os, re, sys, unicodedata
root, role = sys.argv[1], sys.argv[2]
rights = None
if role != 'Администратор':
    # Набор ролей одного пользователя - через «+» (основная роль и роли-дополнения): права складываются.
    base = os.path.join(root, 'src/cf/src/Roles')
    rights = ''
    for part in role.split('+'):
        folder = [d for d in os.listdir(base) if unicodedata.normalize('NFC', d) == part]
        if not folder:
            sys.exit('нет роли ' + part)
        rights += open(os.path.join(base, folder[0], 'Rights.rights'), encoding='utf-8').read()
# Свой список (UITEST_FORMS) - как есть; иначе формы обхода и, под администратором, сценарии с вводом данных
# (под ролью ввод пока не исполняется: сценарии рассчитаны на данные и права администратора).
if os.environ.get('UITEST_FORMS'):
    sources = [os.environ['UITEST_FORMS']]
else:
    sources = [os.path.join(root, 'tests/ui/forms.txt')]
    if rights is None:
        sources.append(os.path.join(root, 'tests/ui/scenarios.txt'))
lines = []
for source in sources:
    lines += open(source, encoding='utf-8').read().splitlines()
# Сценарии под ролью (tests/ui/role-scenarios.txt): первое поле - роль или набор ролей, дальше - обычная строка сценария.
if rights is not None and not os.environ.get('UITEST_FORMS'):
    role_file = os.environ.get('UITEST_ROLE_SCENARIOS') or os.path.join(root, 'tests/ui/role-scenarios.txt')
    for line in open(role_file, encoding='utf-8').read().splitlines():
        if line.strip() and not line.startswith('#') and line.split(';', 1)[0].strip() == role:
            lines.append(line.split(';', 1)[1])
# Форма, которая под этим набором ролей должна отказать в открытии (сценарий «отказ=»), обычным обходом не идёт.
refused = {l.split(';')[0].strip() for l in lines if len(l.split(';')) > 3 and l.split(';')[3].strip().startswith('отказ=')}
for line in lines:
    line = line.strip()
    if not line or line.startswith('#'):
        continue
    parts = line.split(';')
    obj, link, name = parts[:3]
    if obj in refused and len(parts) < 4:
        continue
    if rights is not None:
        found = re.findall(r'<object>\s*<name>' + re.escape(obj) + r'</name>(.*?)</object>', rights, re.S)
        # Право объекта, не записанное в Rights.rights явно, берёт умолчание роли: у роли с правами на новые объекты
        # (setForNewObjects, например Руководитель) оно разрешено, у прочих - запрещено. Поэтому у такой роли объект
        # доступен, если «Просмотр» не запрещён явно, - и когда объект перечислен ради других запретов (интерактивное
        # удаление, отмена проведения): прежняя проверка «перечислен - нужен явный View=true» молча пропускала
        # документы Руководителя (решение владельца 2026-12-14).
        granted_new = '<setForNewObjects>true</setForNewObjects>' in rights
        view_true = any(re.search(r'<name>View</name>\s*<value>true</value>', body) for body in found)
        view_false = any(re.search(r'<name>View</name>\s*<value>false</value>', body) for body in found)
        if not view_true and not (granted_new and not view_false):
            continue
    extra = parts[3].strip() if len(parts) > 3 else ''
    separate = extra == 'отдельно'
    shot = ';' + extra if '=' in extra else ''
    print(('S' if separate else 'M') + ';' + link + ';' + name + shot)
PY
	if [ $? -ne 0 ]; then
		echo "ОШИБКА;$ROLE;прогон;список форм не собран (кривая строка в tests/ui)" >> "$REPORT"
		FAILED=1; continue
	fi
	EXPECT=$(grep -c . "$FORMS")
	if [ "$EXPECT" -eq 0 ]; then
		echo "ОШИБКА;$ROLE;прогон;у роли нет ни одной формы из tests/ui/forms.txt" >> "$REPORT"
		FAILED=1; continue
	fi
	if [ "$ROLE" = "Администратор" ]; then CU="$SMOKE_USER"; CP="$SMOKE_PWD"; else CU="Тест $ROLE"; CP="$UITEST_PWD"; fi
	# Вход под заданным пользователем базы (сверка интерфейса под реальным кассиром на копии базы клиента, пароль
	# выставлен на копии): UITEST_AS_USER / UITEST_AS_PWD вместо пользователя роли.
	[ -n "${UITEST_AS_USER:-}" ] && CU="$UITEST_AS_USER" && CP="${UITEST_AS_PWD:-}"
	echo "-- $ROLE: форм к обходу $EXPECT"
	rm -f "$FORMS".[0-9]* "$WORK"/report-"$ROLE"-*.txt
	# Сеансы клиента: общий - формы без пометки, и по одному на каждую форму с пометкой «отдельно».
	grep '^M;' "$FORMS" | cut -d';' -f2- > "$FORMS.0"
	N=0
	grep '^S;' "$FORMS" | cut -d';' -f2- | while IFS= read -r line; do N=$((N + 1)); echo "$line" > "$FORMS.$N"; done
	DONE=0
	for SESSION in "$FORMS".[0-9]*; do
		[ -s "$SESSION" ] || continue
		stop_clients
		ROLE_REP="$WORK/report-$ROLE-$(basename "$SESSION" | sed 's/.*\.//')-$(date +%H%M%S).txt"
		"$V8C" ENTERPRISE /F "$IB" /N "$CU" /P "$CP" /TESTCLIENT -TPort "$PORT" ${UITEST_CLIENT_ARGS:-} /Out "$WORK/tc-$ROLE.log" &
		sleep 20
		"$V8C" ENTERPRISE /F "$IB" /N "$SMOKE_USER" /P "$SMOKE_PWD" /TESTMANAGER /Execute "$WORK/ТестыИнтерфейса.epf" \
			/C "$ROLE_REP|$PORT|$ROLE|$SESSION" /Out "$WORK/tm-$ROLE.log" &
		# Под ролью снимок - свой файл на набор и сеанс: прогон нескольких наборов не перезаписывает снимок первого.
		SHOT="${UITEST_SHOT:-}"; [ "$ROLE" != "Администратор" ] && SHOT="${SHOT%.png}-$(basename "$ROLE_REP" .txt).png"
		[ -n "${UITEST_SHOT:-}" ] && shoot "$ROLE_REP.ready" "$SHOT" &
		TIMEOUT="$(session_timeout "$SESSION")"
		if wait_mark "$ROLE_REP" "$TIMEOUT"; then
			sed -e 's/^\xEF\xBB\xBF//' "$ROLE_REP" | grep -v '^СТАРТ;' >> "$REPORT"; echo >> "$REPORT"
			GOT=$(grep -a 'ИТОГ;' "$ROLE_REP" | sed -n 's/.*ФормОбойдено=\([0-9]*\).*/\1/p')
			DONE=$((DONE + ${GOT:-0}))
			grep -a 'ИТОГ;' "$ROLE_REP"
		else
			echo "ОШИБКА;$ROLE;прогон;нет итога за ${TIMEOUT}с (журналы $WORK/tm-$ROLE.log, $WORK/tc-$ROLE.log)" >> "$REPORT"
			# Промежуточный отчёт сеанса (tests/ui/core.bsl пишет его перед каждым шагом списка) - на каком шаге встал
			# прогон. Пометка «ЗАВИС;» - чтобы его строки не считались второй раз в ошибках и проверенных сценариях.
			[ -f "$ROLE_REP" ] && sed -e 's/^\xEF\xBB\xBF//' "$ROLE_REP" | grep -av '^СТАРТ;' | sed 's/^/ЗАВИС;/' >> "$REPORT"
		fi
		sleep 3
	done
	rm -f "$FORMS".[0-9]*
	if [ "$DONE" -ne "$EXPECT" ]; then
		echo "ОШИБКА;$ROLE;прогон;обойдено форм $DONE из $EXPECT" >> "$REPORT"
	fi
done
stop_clients

SUM() { grep -a '^ИТОГ;Роль=' "$REPORT" | sed -n "s/.*$1=\([0-9]*\).*/\1/p" | paste -sd+ - | bc; }
ERRORS=$(grep -ac '^ОШИБКА;' "$REPORT")
if [ "$ERRORS" -ne 0 ] && screen_locked; then
	echo "ЗАМЕЧАНИЕ;прогон;экран заблокирован: отказы сценариев ввода («до колонки … не дошёл») могут быть следствием" >> "$REPORT"
fi
CHECKED=$(grep -ac '^ПРОВЕРЕНО;' "$REPORT")
echo "ИТОГ;Ролей=$(grep -a '^ИТОГ;Роль=' "$REPORT" | cut -d';' -f2 | LC_ALL=C sort -u | grep -c .);ФормОбойдено=$(SUM ФормОбойдено);КомандНажато=$(SUM КомандНажато);ФормОбойденоАдминистратором=$(grep -a "^ИТОГ;Роль=Администратор;" "$REPORT" | sed -n "s/.*ФормОбойдено=\([0-9]*\).*/\1/p" | paste -sd+ - | bc);СценариевИнтерфейса=$CHECKED;ОшибокИнтерфейса=$ERRORS" >> "$REPORT"
tail -1 "$REPORT"
if [ "$ERRORS" -ne 0 ]; then
	echo "--- Ошибки интерфейса ($REPORT):"
	grep -a '^ОШИБКА;' "$REPORT" | cut -c1-600
	FAILED=1
fi
# Порог: полный прогон сверяет и число ролей; гейт базы (UITEST_GATE=1) идёт под администратором - роли в него
# войдут, когда вход пользователя роли перестанет вставать на диалоге лицензии разработчика.
if [ "${SMOKE_FLOOR:-0}" = 1 ] && [ "${UITEST_GATE:-0}" = 1 ]; then
	python3 "$SCRIPTS/floorcheck.py" "$REPORT" ФормОбойденоАдминистратором,КомандНажато,СценариевИнтерфейса || FAILED=1
elif [ "${SMOKE_FLOOR:-0}" = 1 ] && [ -z "${UITEST_ROLES:-}" ]; then
	python3 "$SCRIPTS/floorcheck.py" "$REPORT" Ролей,ФормОбойдено,КомандНажато,СценариевИнтерфейса || FAILED=1
fi
if [ "$FAILED" -ne 0 ]; then echo "ТЕСТЫ НЕ ПРОЙДЕНЫ"; exit 1; fi
echo "ТЕСТЫ ПРОЙДЕНЫ"
