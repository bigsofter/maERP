#!/usr/bin/env bash
# Статический анализ модулей BSL Language Server по правилам из .bslls.json.
# Использование: scripts/lint.sh [каталог-с-исходниками]
source "$(dirname "${BASH_SOURCE[0]}")/env.sh"

SRC="${1:-$SRC_CF}"
REPORT="$BUILD/bsl-json.json"

# BSL LS требует Java 21, а поставляемая с EDT — 17, поэтому отдельный JDK
# в ~/.local. Раскладка macOS-сборки Temurin — Contents/Home.
if [ -z "${JAVA:-}" ]; then
	for candidate in \
		"$HOME/.local/jdk-21/Contents/Home/bin/java" \
		"$HOME/.local/jdk-21/bin/java"
	do
		[ -x "$candidate" ] && { JAVA="$candidate"; break; }
	done
fi
BSL_LS_JAR="${BSL_LS_JAR:-$HOME/.local/share/bsl-language-server/bsl-language-server.jar}"

if [ -z "${JAVA:-}" ] || [ ! -x "$JAVA" ]; then
	echo "Не найден JDK 21 в ~/.local/jdk-21. Java из комплекта EDT (17) не подходит:" >&2
	echo "BSL LS собран под 21. Поставь JDK 21 туда либо задай JAVA." >&2
	exit 1
fi
if [ ! -f "$BSL_LS_JAR" ]; then
  echo "Не найден BSL Language Server: $BSL_LS_JAR" >&2
  echo "Скачай jar с https://github.com/1c-syntax/bsl-language-server/releases" >&2
  echo "и положи по этому пути либо задай BSL_LS_JAR." >&2
  exit 1
fi

# Пути в индексе git — только в NFC. macOS отдаёт имена с «ё»/«й» в NFD, его
# файловая система этого не различает, а на Windows такой каталог не совпадает
# с именем объекта в Configuration.mdo: EDT показывает объект серым, база не
# обновляется (2026-10-09).
NFD_PATHS="$(git -C "$ROOT" -c core.quotepath=false ls-files -z | python3 -c '
import sys, unicodedata
for p in sys.stdin.buffer.read().decode().split("\0"):
	if p and unicodedata.normalize("NFC", p) != p:
		print(p)
')"
if [ -n "$NFD_PATHS" ]; then
	echo "Пути в индексе git в NFD (на Windows объекты не найдутся):" >&2
	echo "$NFD_PATHS" >&2
	echo "Исправление: git rm --cached по NFD-пути и git update-index --add --cacheinfo по NFC-пути." >&2
	exit 1
fi

# Право «Просмотр» без «Ввода по строке»: поле не подбирает по набранному
# тексту у урезанной роли, у администратора всё работает (2026-11-01). Роли -
# всего проекта, а не переданного каталога.
python3 "$ROOT/scripts/rolecheck.py" "$SRC_CF" || exit 1
# Методы, которых нет в веб-клиенте, в клиентском коде (XMLЗначение сломало веб-клиент с 2026-08-22, найдено 2.0.19.3).
python3 "$ROOT/scripts/webclientcheck.py" "$SRC_CF/src" || exit 1

"$JAVA" -jar "$BSL_LS_JAR" \
  --analyze \
  --srcDir "$SRC" \
  --configuration "$ROOT/.bslls.json" \
  --reporter json \
  --outputDir "$BUILD"
echo "Отчёт: $REPORT"
