#!/usr/bin/env python3
"""Методы, которых нет в веб-клиенте, в клиентском коде (src/cf).

Веб-клиент компилирует клиентский общий модуль целиком: одна такая строка ломает каждый вызов модуля. В 2.0.19.3
так нашлось XMLЗначение в РаботаСДокументамиКлиентСервер (с 2026-08-22): в веб-клиенте падало добавление строки в
любом документе («erreur inattendue», ответ сервера CompileException). Проверяются клиентские общие модули
(clientManagedApplication) целиком и процедуры форм с директивой &НаКлиенте.

Использование: scripts/webclientcheck.py <каталог src EDT-проекта>. Код выхода 1 - есть нарушения.
"""
import pathlib
import re
import sys

# Метод -> чем заменить. Список пополняется по факту CompileException веб-клиента.
FORBIDDEN = {
    "XMLЗначение": "получить значение на сервере (функция модуля ВызовСервера)",
}
CALL = re.compile(r"(?<![\wА-Яа-яЁё.])(" + "|".join(FORBIDDEN) + r")\s*\(")
DIRECTIVE = re.compile(r"^\s*&(НаКлиенте|НаСервере|НаСервереБезКонтекста|НаКлиентеНаСервереБезКонтекста|"
                       r"НаКлиентеНаСервере)\b", re.I)
PREPROC_SERVER = re.compile(r"^\s*#Если\s+(Сервер|НЕ\s+ВебКлиент)", re.I)


def strip(line):
    """Строка без комментария и строковых литералов."""
    line = re.sub(r'"[^"]*"', '""', line)
    return line.split("//", 1)[0]


def check_common(path, rows):
    # Стек веток препроцессора: Истина - ветка только для сервера (её код в веб-клиент не попадает).
    stack = []
    for no, line in enumerate(path.read_text(encoding="utf-8-sig").splitlines(), 1):
        if re.match(r"^\s*#Если\b", line, re.I):
            stack.append(bool(PREPROC_SERVER.match(line)))
            continue
        if re.match(r"^\s*#(Иначе|ИначеЕсли)\b", line, re.I) and stack:
            # Ветка после «#Если Сервер» - уже не только серверная.
            stack[-1] = False
            continue
        if re.match(r"^\s*#КонецЕсли", line, re.I) and stack:
            stack.pop()
            continue
        if any(stack):
            continue
        m = CALL.search(strip(line))
        if m:
            rows.append((path, no, m.group(1)))


def check_form(path, rows):
    client = False
    for no, line in enumerate(path.read_text(encoding="utf-8-sig").splitlines(), 1):
        d = DIRECTIVE.match(line)
        if d:
            client = d.group(1).lower().startswith("наклиент")
            continue
        if client:
            m = CALL.search(strip(line))
            if m:
                rows.append((path, no, m.group(1)))


def main():
    src = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else "src/cf/src")
    rows = []
    for mdo in sorted((src / "CommonModules").glob("*/*.mdo")):
        text = mdo.read_text(encoding="utf-8")
        if "<clientManagedApplication>true</clientManagedApplication>" in text:
            module = mdo.parent / "Module.bsl"
            if module.exists():
                check_common(module, rows)
    for module in sorted(src.glob("**/Forms/*/Module.bsl")):
        check_form(module, rows)
    for module in sorted(src.glob("CommonForms/*/Module.bsl")):
        check_form(module, rows)
    for path, no, name in rows:
        print(f"{path}:{no}: {name} нет в веб-клиенте - {FORBIDDEN[name]}")
    print(f"Веб-клиент: нарушений {len(rows)}")
    return 1 if rows else 0


if __name__ == "__main__":
    sys.exit(main())
