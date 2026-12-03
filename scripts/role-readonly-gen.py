#!/usr/bin/env python3
"""Генератор прав роли «ПросмотрОтчетов» (docs/plans/flycdi-cashier.md, решение 4).

Роль только читает: отчёты целиком («Использование», «Просмотр» и «Просмотр» их собственных команд) и
объекты, которые уже читает хотя бы одна рабочая роль из SOURCE_ROLES, - граница доступа наследуется,
а не расширяется. Правила объединения:

- «Чтение» - если «Чтение» есть хотя бы у одной исходной роли. Ограничение доступа к данным по условию
  переносится, когда объект читают только роли с ограничением и условие у них одно; без ограничения
  читает хоть одна роль - объект без ограничения; условия разные - объект не выдаётся (предупреждение);
- «Просмотр» - если его даёт хотя бы одна исходная роль (объекты, которые рабочие роли читают только
  программно, в интерфейсе роли не появляются); «Ввод по строке» - у ссылочных объектов с «Просмотром»,
  кроме снятых у роли «Администратор» (как требует scripts/rolecheck.py);
- подчинённые реквизиты и табличные части скрываются («Просмотр» = false), только если их скрывает
  каждая исходная роль, которая видит объект;
- команды видимых объектов - те, что видит хоть одна исходная роль, и все команды печати и навигации
  (scripts/rolecheck.py, пп. 2 и 5); окно печати - если видна хоть одна команда печати;
- подсистемы - «Просмотр» тех, что видят исходные роли; параметры сеанса - «Получение»;
- права входа (объект Configuration) - как у роли «Оператор», без администрирования.

Никаких прав записи. Служебные объекты обмена (EXCLUDED) не выдаются, даже если их читает рабочая роль.

Использование: scripts/role-readonly-gen.py [--check]. С --check файл не пишется: код 1, если он устарел.
"""
import os
import re
import sys
import unicodedata
import xml.etree.ElementTree as ET
from xml.sax.saxutils import escape

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "src", "cf", "src")
TARGET = "ПросмотрОтчетов"
SOURCE_ROLES = ("Кладовщик", "МенеджерПоПродажам", "МенеджерПоЗакупкам", "Казначей", "Оператор",
                "ОператорПроизводства", "Логист", "БухгалтерПоЗарплате", "PDV")
LAUNCH_ROLE = "Оператор"
# Учётные данные обмена: логин, пароль, ключ подписи (ревью плана, круг 10, P0). ПараметрыОбменаДанными
# хранит пароль подключения к другой базе - тот же класс данных.
EXCLUDED = re.compile(r"^InformationRegister\.(УчетныеДанныеОбмена|КлючиОбмена\w*|ПараметрыОбменаДанными)$")
LAUNCH_DENIED = ("Administration", "DataAdministration", "UpdateDataBaseConfiguration", "ExclusiveMode",
                 "ActiveUsers", "EventLog", "ExternalConnection", "Automation", "InteractiveOpenExtDataProcessors",
                 "InteractiveOpenExtReports", "AllFunctionsMode", "ConfigurationExtensionsAdministration")
REFERENCE = ("Catalog", "Document", "ChartOfCharacteristicTypes", "ChartOfAccounts", "ChartOfCalculationTypes",
             "ExchangePlan", "BusinessProcess", "Task")
VIEWABLE = REFERENCE + ("InformationRegister", "AccumulationRegister", "AccountingRegister",
                        "CalculationRegister", "Constant", "DocumentJournal")
READ_ONLY = ("Sequence",)
CHILD_HIDDEN = ("Attribute", "TabularSection", "StandardAttribute", "StandardTabularSection", "Dimension",
                "Resource", "AccountingFlag", "ExtDimensionAccountingFlag")
NAV_GROUPS = ("NavigationPanel", "FormNavigationPanel", "CommandGroup.Отчёты", "CommandGroup.Перейти")
# Обработки, которые только показывают данные: роль открывает их (дашборд начальной страницы).
READONLY_DATA_PROCESSORS = ("DataProcessor.Дашборд",)
NAV_BROKEN = ("Report.ПланированиеЗакупок.Command.ВедомостьПоПродажам",)
FOLDERS = {"Catalog": "Catalogs", "Document": "Documents", "Report": "Reports",
           "InformationRegister": "InformationRegisters", "AccumulationRegister": "AccumulationRegisters",
           "AccountingRegister": "AccountingRegisters", "CalculationRegister": "CalculationRegisters",
           "ChartOfCharacteristicTypes": "ChartsOfCharacteristicTypes", "ChartOfAccounts": "ChartsOfAccounts",
           "ChartOfCalculationTypes": "ChartsOfCalculationTypes", "ExchangePlan": "ExchangePlans",
           "BusinessProcess": "BusinessProcesses", "Task": "Tasks", "DocumentJournal": "DocumentJournals",
           "DataProcessor": "DataProcessors"}
PRINT_FORM = "CommonForm.ПечатьДокументов"
RIGHT_ORDER = ("Read", "Use", "View", "InputByString", "Get")
NS = {"r": "http://v8.1c.ru/8.2/roles"}
COMMAND = re.compile(r"<commands uuid=\"[^\"]*\">(.*?)</commands>", re.S)


def nfc(text):
    return unicodedata.normalize("NFC", text)


def listdir_nfc(path):
    """Имена каталога в NFC и их настоящее написание на диске (бывает NFD)."""
    return {nfc(name): name for name in os.listdir(path)} if os.path.isdir(path) else {}


def read_role(role):
    """{объект: {право: (значение, условие или None)}}."""
    root = ET.parse(os.path.join(ROOT, "Roles", role, "Rights.rights")).getroot()
    result = {}
    for item in root.findall("r:object", NS):
        rights = {}
        for right in item.findall("r:right", NS):
            condition = right.find("r:restrictionByCondition/r:condition", NS)
            rights[right.find("r:name", NS).text] = (right.find("r:value", NS).text == "true",
                                                     nfc(condition.text) if condition is not None else None)
        result[nfc(item.find("r:name", NS).text)] = rights
    return result


def mdo_commands(kind, name):
    """Команды объекта из его .mdo: [(имя, группа)]."""
    folders = listdir_nfc(os.path.join(ROOT, FOLDERS.get(kind, "")))
    if kind not in FOLDERS or name not in folders:
        return []
    disk = folders[name]
    path = os.path.join(ROOT, FOLDERS[kind], disk, disk + ".mdo")
    if not os.path.exists(path):
        return []
    text = nfc(open(path, encoding="utf-8").read())
    result = []
    for block in COMMAND.finditer(text):
        command = re.search(r"<name>([^<]+)</name>", block.group(1)).group(1)
        group = re.search(r"<group>([^<]+)</group>", block.group(1))
        result.append((command, group.group(1) if group else ""))
    return result


def print_commands(document):
    folder = os.path.join(ROOT, "Documents", listdir_nfc(os.path.join(ROOT, "Documents")).get(document, document),
                          "Commands")
    result = []
    for name, disk in sorted(listdir_nfc(folder).items()):
        module = os.path.join(folder, disk, "CommandModule.bsl")
        text = open(module, encoding="utf-8").read() if os.path.exists(module) else ""
        if name.startswith("Печать") or "ПечатныеФормыКлиент." in text:
            result.append(name)
    return result


def admin_input_denied():
    admin = read_role("Администратор")
    return {name for name, rights in admin.items() if rights.get("InputByString", (True,))[0] is False}


def build():
    sources = {role: read_role(role) for role in SOURCE_ROLES}
    warnings = []
    out = {}

    def grant(name, right, condition=None):
        out.setdefault(name, {})[right] = (True, condition)

    def holders(name, right):
        """{роль: условие} ролей, у которых право есть."""
        return {role: rights[name][right][1] for role, rights in sources.items()
                if name in rights and rights[name].get(right, (False,))[0]}

    top = sorted({name for rights in sources.values() for name in rights if name.count(".") == 1})
    denied = admin_input_denied()
    viewed = []
    for name in top:
        kind = name.split(".")[0]
        if kind not in VIEWABLE + READ_ONLY:
            continue
        readers = holders(name, "Read")
        if not readers:
            continue
        if EXCLUDED.match(name):
            warnings.append(f"исключено: {name} (читают: {', '.join(sorted(readers))})")
            continue
        conditions = set(readers.values())
        if None in conditions:
            condition = None
        elif len(conditions) == 1:
            condition = conditions.pop()
        else:
            warnings.append(f"исключено: {name} - у ролей разные ограничения чтения")
            continue
        grant(name, "Read", condition)
        if kind in READ_ONLY or not holders(name, "View"):
            continue
        grant(name, "View")
        viewed.append(name)
        if kind in REFERENCE and name not in denied:
            grant(name, "InputByString")

    # Подчинённые объекты видимых: скрытие - только общее для всех ролей, которые видят объект.
    children = sorted({name for rights in sources.values() for name in rights if name.count(".") >= 2})
    sees_print = False
    for parent in viewed:
        lookers = [role for role in SOURCE_ROLES if role in holders(parent, "View")]
        prefix = parent + "."
        for child in (name for name in children if name.startswith(prefix)):
            part = child.split(".")[2]
            if part == "Command":
                if holders(child, "View") and child not in NAV_BROKEN:
                    grant(child, "View")
            elif part in CHILD_HIDDEN and all(
                    sources[role].get(child, {}).get("View", (True,))[0] is False for role in lookers):
                out.setdefault(child, {})["View"] = (False, None)
        kind, short = parent.split(".")
        for command, group in mdo_commands(kind, short):
            full = f"{parent}.Command.{command}"
            if group.startswith(NAV_GROUPS) and full not in NAV_BROKEN:
                grant(full, "View")
        if kind == "Document":
            for command in print_commands(short):
                grant(f"{parent}.Command.{command}", "View")
                sees_print = True
    if sees_print:
        grant(PRINT_FORM, "View")

    # Отчёты: все, с собственными командами.
    for name, disk in sorted(listdir_nfc(os.path.join(ROOT, "Reports")).items()):
        if not os.path.exists(os.path.join(ROOT, "Reports", disk, disk + ".mdo")):
            continue
        report = f"Report.{name}"
        grant(report, "Use")
        grant(report, "View")
        # Общая форма, которой отчёт открывается (ФормаОтчёта): без права на неё отчёт отказывает «Недостаточно прав
        # для просмотра» (прогон под ролью, 2.0.18.7).
        mdo = nfc(open(os.path.join(ROOT, "Reports", disk, disk + ".mdo"), encoding="utf-8").read())
        for form in re.findall(r"<(?:default|auxiliary)(?:Settings|Variant)?Form>(CommonForm\.[^<]+)<", mdo):
            grant(form, "View")
        for command, _ in mdo_commands("Report", name):
            full = f"{report}.Command.{command}"
            if full not in NAV_BROKEN:
                grant(full, "View")

    # Начальная страница: без доступной формы на ней платформа сразу после входа показывает «Выбор начальной
    # страницы» (прогон под ролью, 2.0.18.7). Дашборд только читает данные - его роль видит.
    for name in READONLY_DATA_PROCESSORS:
        grant(name, "Use")
        grant(name, "View")
        # Видит обработку - видит и её команды навигации (тест КомандыНавигацииРолей).
        for command, _ in mdo_commands("DataProcessor", name.split(".", 1)[1]):
            grant(f"{name}.Command.{command}", "View")

    for name in sorted({name for rights in sources.values() for name in rights}):
        if name.startswith("Subsystem.") and holders(name, "View"):
            grant(name, "View")
        elif name.startswith("FilterCriterion.") and holders(name, "View"):
            grant(name, "View")
        elif name.startswith("SessionParameter.") and holders(name, "Get"):
            grant(name, "Get")

    launch = read_role(LAUNCH_ROLE)
    for name, rights in launch.items():
        if name.startswith("Configuration."):
            for right, (value, _) in rights.items():
                if value and right not in LAUNCH_DENIED:
                    out.setdefault(name, {})[right] = (True, None)
    return out, warnings


def render(objects):
    lines = ['<?xml version="1.0" encoding="UTF-8"?>',
             '<Rights xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns="http://v8.1c.ru/8.2/roles"'
             ' xsi:type="Rights">',
             "\t<setForNewObjects>false</setForNewObjects>",
             "\t<setForAttributesByDefault>true</setForAttributesByDefault>",
             "\t<independentRightsOfChildObjects>false</independentRightsOfChildObjects>"]
    order = {right: index for index, right in enumerate(RIGHT_ORDER)}
    for name in sorted(objects, key=lambda item: (not item.startswith("Configuration."), item)):
        lines += ["\t<object>", f"\t\t<name>{escape(name)}</name>"]
        for right in sorted(objects[name], key=lambda item: (order.get(item, len(order)), item)):
            value, condition = objects[name][right]
            lines += ["\t\t<right>", f"\t\t\t<name>{right}</name>", f"\t\t\t<value>{str(value).lower()}</value>"]
            if condition:
                lines += ["\t\t\t<restrictionByCondition>", f"\t\t\t\t<condition>{escape(condition)}</condition>",
                          "\t\t\t</restrictionByCondition>"]
            lines.append("\t\t</right>")
        lines.append("\t</object>")
    lines.append("</Rights>")
    return "\n".join(lines) + "\n"


def main():
    check = "--check" in sys.argv[1:]
    objects, warnings = build()
    for line in warnings:
        print("Предупреждение:", line, file=sys.stderr)
    text = render(objects)
    path = os.path.join(ROOT, "Roles", TARGET, "Rights.rights")
    current = open(path, encoding="utf-8").read() if os.path.exists(path) else None
    if check:
        if current != text:
            print(f"Устарел {path}: запустите scripts/role-readonly-gen.py", file=sys.stderr)
            return 1
        return 0
    if current != text:
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "w", encoding="utf-8", newline="\n") as handle:
            handle.write(text)
    kinds = {}
    for name, rights in objects.items():
        kind = name.split(".")[0] + (".*." + name.split(".")[2] if name.count(".") >= 2 else "")
        kinds[kind] = kinds.get(kind, 0) + 1
    for kind in sorted(kinds):
        print(f"{kind}: {kinds[kind]}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
