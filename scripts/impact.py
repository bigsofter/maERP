#!/usr/bin/env python3
"""Выбор тестов интерфейса по составу правки (выборочный гейт, решение владельца 2026-11-28).

Сравнивает src/cf с базой (GATE_BASE, по умолчанию HEAD: правки сборки до её коммита), собирает затронутые объекты
метаданных и решает:
  ПОЛНЫЙ    - правка ядра (общие формы, роли, подсистемы, ПВХ, интерфейс конфигурации, тест-клиент и т.п.) или общий
              модуль / перечисление с широким кругом вызывающих;
  ВЫБОРОЧНО - тесты интерфейса только по затронутым объектам и рабочим местам/обработкам, которые на них ссылаются.
Тесты документов, смок и CheckConfig гейт гоняет всегда полностью: они быстрые.

Использование: scripts/impact.py [файл-вывода-строк]  ->  печатает «РЕЖИМ;ПОЛНЫЙ|ВЫБОРОЧНО;причина»,
«ОБЪЕКТЫ;...», «СТРОК;N из M»; при ВЫБОРОЧНО пишет отобранные строки forms.txt + scenarios.txt в файл-вывода.
"""
import os
import re
import subprocess
import sys
import unicodedata

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, "src", "cf", "src")
BASE = os.environ.get("GATE_BASE", "HEAD")
# Вызывающих больше - правка считается правкой ядра.
WIDE = int(os.environ.get("GATE_WIDE", "12"))

KIND = {"Documents": "Document", "Catalogs": "Catalog", "DataProcessors": "DataProcessor", "Reports": "Report",
        "InformationRegisters": "InformationRegister", "AccumulationRegisters": "AccumulationRegister",
        "AccountingRegisters": "AccountingRegister", "DocumentJournals": "DocumentJournal",
        "ChartsOfAccounts": "ChartOfAccounts", "ExchangePlans": "ExchangePlan"}
RU = {"Document": ("Документы", "Документ"), "Catalog": ("Справочники", "Справочник"),
      "DataProcessor": ("Обработки", "Обработка"), "Report": ("Отчеты", "Отчет"),
      "InformationRegister": ("РегистрыСведений", "РегистрСведений"),
      "AccumulationRegister": ("РегистрыНакопления", "РегистрНакопления"),
      "AccountingRegister": ("РегистрыБухгалтерии", "РегистрБухгалтерии")}
# Папки, правка в которых бьёт по всей программе: полный прогон.
# Роли - не ядро для гейта: он идёт под администратором, права проверяют прогоны под ролями и тесты документов.
CORE = {"CommonForms", "Subsystems", "ChartsOfCharacteristicTypes", "SessionParameters", "EventSubscriptions",
        "CommonCommands", "CommandGroups", "FunctionalOptions", "FunctionalOptionsParameters", "DefinedTypes",
        "CommonAttributes", "StyleItems", "Styles", "CommonPictures", "Languages", "SettingsStorages",
        "WebServices", "HTTPServices", "XDTOPackages", "Interfaces", "Sequences", "FilterCriteria"}
# Обработки тестов и загрузок: своих форм в тестах интерфейса нет, расширять ими выбор незачем.
TEST_PROCESSORS = {"ТестыДокументов", "СмокТест", "ТестовыеДанные", "ЗагрузкаПереносаСтаройРедакции", "НачальноеЗаполнение"}
# Файлы вне src/cf, от которых зависит сам прогон интерфейса: правка запуска - полный прогон; правка тест-клиента
# (новые виды сценариев) - в прогон все сценарии ввода tests/ui/scenarios.txt, обход форм - по объектам.
TEST_RUNNER = ("scripts/uitest.sh", "tests/ui/role-users.bsl")
TEST_CLIENT = ("tests/ui/core.bsl",)
# Списки форм и сценариев: в прогон - добавленные и изменённые строки.
TEST_LISTS = ("tests/ui/forms.txt", "tests/ui/scenarios.txt")
# Объявление метода модуля 1С.
METHOD = re.compile(r"^\s*(?:Процедура|Функция|Procedure|Function)\s+([\wА-Яа-яЁё]+)\s*\(", re.M | re.I)


def nfc(text):
    return unicodedata.normalize("NFC", text)


def git(*args):
    return subprocess.run(["git", *args], cwd=ROOT, capture_output=True, text=True).stdout


HEAD = os.environ.get("GATE_HEAD", "")  # проверка выбора на прошлых сборках: GATE_BASE=<до> GATE_HEAD=<сборка>


def changed_files():
    if HEAD:
        return sorted(nfc(n) for n in git("diff", "--name-only", BASE, HEAD).splitlines() if n)
    names = set(git("diff", "--name-only", BASE).splitlines())
    names |= set(git("ls-files", "--others", "--exclude-standard").splitlines())
    return sorted(nfc(n) for n in names if n)


def changed_methods(path):
    """Имена методов общего модуля, внутри которых есть изменённые строки (по диффу с нулевым контекстом)."""
    diff = git("diff", "-U0", BASE, *([HEAD] if HEAD else []), "--", path)
    new_text = git("show", f"{HEAD}:{path}") if HEAD else open(os.path.join(ROOT, path), encoding="utf-8-sig").read()
    lines = nfc(new_text).splitlines()
    starts = [(i, m.group(1)) for i, line in enumerate(lines) for m in [METHOD.match(line)] if m]
    ends = [i for i, line in enumerate(lines) if re.match(r"^\s*(КонецПроцедуры|КонецФункции|EndProcedure|EndFunction)\b", line, re.I)]
    spans = []
    for start, name in starts:
        end = next((e for e in ends if e > start), len(lines))
        spans.append((start, end, name))
    names = set()
    for hunk in re.finditer(r"^@@ -\d+(?:,\d+)? \+(\d+)(?:,(\d+))? @@", diff, re.M):
        first = int(hunk.group(1)) - 1
        count = int(hunk.group(2)) if hunk.group(2) is not None else 1
        if count == 0:
            # Только удаление строк: метод, в который попадает место удаления.
            count, first = 1, max(first, 0)
        for line in range(first, first + count):
            owner = next((name for start, end, name in spans if start <= line <= end), None)
            if owner:
                names.add(owner)
                continue
            text = lines[line].strip() if line < len(lines) else ""
            # Между методами: комментарии, директивы, пустые строки и области не меняют поведения.
            if text and not text.startswith(("//", "&", "#")):
                names.add("*")  # переменные модуля и прочее вне методов - модуль целиком
    return names


def scenario_kinds_touched(path):
    """Правка тест-клиента: виды сценариев («kind=»), чьи процедуры (или вызываемые ими помощники) изменились.
    Возвращает (виды, полный): полный - изменился обход форм или общий помощник всех сценариев."""
    text = nfc(open(os.path.join(ROOT, path), encoding="utf-8-sig").read()) if not HEAD else nfc(git("show", f"{HEAD}:{path}"))
    lines = text.splitlines()
    starts = [(i, m.group(1)) for i, line in enumerate(lines) for m in [METHOD.match(line)] if m]
    bodies = {}
    for k, (i, name) in enumerate(starts):
        end = starts[k + 1][0] if k + 1 < len(starts) else len(lines)
        bodies[name] = "\n".join(lines[i + 1:end])
    # Вид сценария -> процедура: ветка диспетчера «СтрНачинаетсяС(Описание[2], "вид=")» и первый вызов после неё.
    kinds = {}
    for match in re.finditer(r'СтрНачинаетсяС\(Описание\[2\], "([^"]+=)"\)(.*?)(?=ИначеЕсли|КонецЕсли)', bodies.get("Прогон", ""), re.S):
        call = re.search(r"(Сценарий[\wА-Яа-яЁё]*|ПоказатьДляСнимка)\(", match.group(2))
        if call:
            kinds[match.group(1)] = call.group(1)
    changed = changed_methods(path)
    # Кто зависит от изменённого метода (замыкание по вызовам внутри модуля).
    dependents, frontier = set(changed), set(changed)
    while frontier:
        nxt = set()
        for name, body in bodies.items():
            if name not in dependents and any(re.search(r"(?<![\wА-Яа-яЁё])" + re.escape(f) + r"\(", body) for f in frontier):
                nxt.add(name)
        dependents |= nxt
        frontier = nxt
    dependents.discard("Прогон")  # новая ветка диспетчера - новые строки списка, они выбираются по диффу списка
    if "*" in changed or "ОбойтиФорму" in dependents:
        return set(), True
    touched = {kind for kind, proc in kinds.items() if proc in dependents}
    # Помощник почти всех сценариев - прогон всех сценариев ввода.
    return touched, len(touched) > len(kinds) // 2


def config_only_lists(path):
    """Configuration.mdo: изменились только версия и списки объектов (новый объект - его правка учтена отдельно)."""
    diff = git("diff", BASE, *([HEAD] if HEAD else []), "--", path)
    lines = [l for l in diff.splitlines() if l[:1] in "+-" and not l.startswith(("+++", "---"))]
    listed = re.compile(r"^[+-]\s*<(?:version|documents|catalogs|dataProcessors|reports|informationRegisters|"
                        r"accumulationRegisters|enums|commonModules|roles|constants|commonTemplates|commonForms|"
                        r"subsystems)>")
    return bool(lines) and all(listed.match(l) for l in lines)


def version_only(path):
    diff = git("diff", BASE, *( [HEAD] if HEAD else [] ), "--", path)
    lines = [l for l in diff.splitlines() if l[:1] in "+-" and not l.startswith(("+++", "---"))]
    return bool(lines) and all("<version>" in l for l in lines)


def bsl_files():
    for folder, _, files in os.walk(SRC):
        for name in files:
            if name.endswith(".bsl"):
                yield os.path.join(folder, name)


def owner_of(path):
    """Объект метаданных файла src/cf: (вид, имя) или None."""
    parts = nfc(os.path.relpath(path, SRC)).split(os.sep)
    if len(parts) > 1 and parts[0] in KIND:
        return (KIND[parts[0]], parts[1])
    return None


def callers(pattern):
    """Объекты, в модулях которых встречается шаблон (обращение к модулю/объекту)."""
    found = set()
    regex = re.compile(pattern)
    for path in bsl_files():
        try:
            text = nfc(open(path, encoding="utf-8-sig").read())
        except OSError:
            continue
        if regex.search(text):
            owner = owner_of(path)
            if owner:
                found.add(owner)
    return found


def register_writers(kind, name):
    """Документы, у которых регистр в registerRecords."""
    found = set()
    full = f"{kind}.{name}"
    docs = os.path.join(SRC, "Documents")
    for doc in os.listdir(docs):
        mdo = os.path.join(docs, doc, doc + ".mdo")
        if os.path.exists(mdo) and f"<registerRecords>{full}</registerRecords>" in nfc(open(mdo, encoding="utf-8").read()):
            found.add(("Document", nfc(doc)))
    return found


def main():
    out = sys.argv[1] if len(sys.argv) > 1 else None
    files = changed_files()
    reasons = []
    affected = set()
    all_scenarios = False
    new_lines = set()
    touched_kinds = set()
    for name in files:
        if name in TEST_RUNNER:
            reasons.append(f"запуск тестов интерфейса: {name}")
            continue
        if name in TEST_CLIENT:
            kinds, everything = scenario_kinds_touched(name)
            if everything:
                all_scenarios = True
            touched_kinds |= kinds
            continue
        if name in TEST_LISTS:
            diff = git("diff", BASE, *([HEAD] if HEAD else []), "--", name)
            new_lines |= {nfc(l[1:]).strip() for l in diff.splitlines() if l.startswith("+") and not l.startswith("+++")}
            continue
        if not name.startswith("src/cf/src/"):
            continue
        parts = name[len("src/cf/src/"):].split("/")
        top = parts[0]
        if top == "Configuration":
            if name.endswith("Configuration.mdo") and config_only_lists(name):
                continue
            reasons.append(f"конфигурация: {parts[-1]}")
        elif top == "CommonTemplates":
            if len(parts) > 1 and parts[1] == "ОписаниеИзменений":
                continue
            reasons.append(f"общий макет {parts[1]}")
        elif top in CORE:
            reasons.append(f"{top}/{parts[1] if len(parts) > 1 else ''}")
        elif top == "CommonModules":
            module = parts[1]
            methods = changed_methods(name) if name.endswith(".bsl") else {"*"}
            if "*" in methods:
                pattern = r"(?<![\wА-Яа-яЁё])" + re.escape(module) + r"\."
            else:
                # Вызывающие только изменённых методов (а также сам модуль, если метод вызывается изнутри него).
                pattern = r"(?<![\wА-Яа-яЁё])" + re.escape(module) + r"\.(?:" + "|".join(map(re.escape, methods)) + r")\b"
            who = callers(pattern)
            if len(who) > WIDE:
                reasons.append(f"общий модуль {module} ({', '.join(sorted(methods))[:60]}): вызывающих {len(who)}")
            affected |= who
        elif top == "Enums":
            enum = parts[1]
            who = callers(r"Перечисления\." + re.escape(enum) + r"\b|Перечисление\." + re.escape(enum) + r"\b")
            if len(who) > WIDE:
                reasons.append(f"перечисление {enum}: используют {len(who)}")
            affected |= who
        elif top == "Constants":
            const = parts[1]
            affected |= callers(r"Константы\." + re.escape(const) + r"\b")
        elif top == "Roles":
            continue
        elif top in KIND:
            obj = (KIND[top], parts[1])
            affected.add(obj)
            if obj[0] in ("AccumulationRegister", "InformationRegister", "AccountingRegister"):
                affected |= register_writers(*obj)
        else:
            reasons.append(f"папка {top}")
    # Рабочие места и обработки, которые обращаются к затронутым объектам: их сценарии тоже в прогон.
    for kind, name in sorted(affected.copy()):
        if kind in RU:
            many, one = RU[kind]
            for owner in callers(rf"(?:{many}|{one})\.{re.escape(name)}\b"):
                if owner[0] == "DataProcessor" and owner[1] not in TEST_PROCESSORS:
                    affected.add(owner)
    lines, total = [], 0
    for source in ("tests/ui/forms.txt", "tests/ui/scenarios.txt"):
        for line in open(os.path.join(ROOT, source), encoding="utf-8").read().splitlines():
            if not line.strip() or line.startswith("#"):
                continue
            total += 1
            obj = line.split(";", 1)[0].strip()
            kind, _, name = obj.partition(".")
            fields = line.split(";")
            scenario = fields[3].strip() if len(fields) > 3 else ""
            if ((kind, name) in affected or line.strip() in new_lines
                    or any(scenario.startswith(k) for k in touched_kinds)
                    or (all_scenarios and source.endswith("scenarios.txt"))):
                lines.append(line)
    objects = ", ".join(sorted(f"{k}.{n}" for k, n in affected))
    if reasons:
        print("РЕЖИМ;ПОЛНЫЙ;" + "; ".join(reasons[:8]))
    elif not lines:
        print("РЕЖИМ;ВЫБОРОЧНО;правка не задевает формы тестов интерфейса")
    else:
        print("РЕЖИМ;ВЫБОРОЧНО;по затронутым объектам")
    print("ОБЪЕКТЫ;" + (objects or "-"))
    print(f"СТРОК;{0 if reasons else len(lines)} из {total}")
    if out and not reasons:
        with open(out, "w", encoding="utf-8") as handle:
            handle.write("\n".join(lines) + ("\n" if lines else ""))
    return 0


if __name__ == "__main__":
    sys.exit(main())
