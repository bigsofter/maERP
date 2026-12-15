#!/usr/bin/env bash
# Отпечаток состояния src/cf: хэш git-дерева каталога.
# Использование: scripts/srchash.sh            рабочее дерево (с незакоммиченными и новыми файлами)
#                scripts/srchash.sh --staged   то, что уйдёт в коммит (индекс)
#
# Зачем: гейт базы (scripts/gate.sh) записывает отпечаток проверенного дерева в build/gate-stamps.txt,
# а хук коммита сборки и отправка в хаб сверяют с ним то, что сдаётся. Правка src/cf после прогона
# меняет отпечаток - штамп перестаёт подходить, и сборка без повторного гейта не уходит.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
if [ "${1:-}" = "--staged" ]; then
	git write-tree --prefix=src/cf/
	exit 0
fi
TMP_INDEX="$(mktemp)"
trap 'rm -f "$TMP_INDEX"' EXIT
if ! GIT_DIR_PATH="$(git rev-parse --git-dir 2>/dev/null)"; then
	# Копия рабочей копии git worktree в ВМ (scripts/vm-gate.sh): .git - файл-ссылка на каталог хоста, которого в ВМ
	# нет. Хэш дерева зависит только от содержимого src/cf, поэтому считается во временном пустом репозитории - тот же,
	# что на хосте (2026-12-12, параллельная сессия в worktree).
	TMP_REPO="$(mktemp -d)"
	trap 'rm -f "$TMP_INDEX"; rm -rf "$TMP_REPO"' EXIT
	git init -q "$TMP_REPO"
	git --git-dir="$TMP_REPO/.git" --work-tree="$ROOT" add -A src/cf >/dev/null
	git --git-dir="$TMP_REPO/.git" --work-tree="$ROOT" write-tree --prefix=src/cf/
	exit 0
fi
cp "$GIT_DIR_PATH/index" "$TMP_INDEX"
GIT_INDEX_FILE="$TMP_INDEX" git add -A src/cf >/dev/null
GIT_INDEX_FILE="$TMP_INDEX" git write-tree --prefix=src/cf/
