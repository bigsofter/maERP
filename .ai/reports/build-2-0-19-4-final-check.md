# Final check — build-2-0-19-4
_20261206T153232Z_


## Scope

```
.ai/reports/build-2-0-19-4-acceptance.md
.ai/reports/build-2-0-19-4-final-check.md
.ai/reviews/build-2-0-19-4/03-code-review.json
.ai/reviews/build-2-0-19-4/03b-code-review-verify.json
docs/ARCHITECTURE.md
docs/DEPLOY.md
docs/plans/order-payment-state.md
docs/ROADMAP.md
docs/TECHDEBT.md
src/cf/src/CommonForms/ФормаОтчёта/Module.bsl
src/cf/src/CommonModules/НумерацияДокументов/Module.bsl
src/cf/src/CommonModules/НастройкиРабочегоМестаКассира/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/НастройкиПрограммы/Forms/НастройкаРабочегоМестаКассира/Form.form
src/cf/src/DataProcessors/НастройкиПрограммы/Forms/НастройкаРабочегоМестаКассира/Module.bsl
src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Attributes/ДокументыВОжидании/ExtInfo/ListSettings.dcss
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
tests/ui/core.bsl
tests/ui/role-scenarios.txt
tests/ui/scenarios.txt
```

## Gates

### уровень 0: scripts/lint.sh (BSL LS)
```
Веб-клиент: нарушений 0
line 1:0 token recognition error at: '﻿'
line 1:0 token recognition error at: '﻿'
2026-12-06T16:32:41.844+01:00  INFO 85350 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/915 (0:00:00 / ?) Analyzing files...   0% [                        ]   9/915 (0:00:01 / 0:01:40) Analyzing files...   6% [=                       ]  58/915 (0:00:02 / 0:00:29) Analyzing files...  21% [=====                   ] 196/915 (0:00:03 / 0:00:11) Analyzing files...  35% [========                ] 328/915 (0:00:04 / 0:00:07) Analyzing files...  45% [==========              ] 412/915 (0:00:05 / 0:00:06) Analyzing files...  51% [============            ] 473/915 (0:00:06 / 0:00:05) Analyzing files...  63% [===============         ] 583/915 (0:00:07 / 0:00:03) Analyzing files...  75% [==================      ] 687/915 (0:00:08 / 0:00:02) Analyzing files...  91% [======================  ] 840/915 (0:00:09 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:09 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:09 / 0:00:00) 
2026-12-06T16:32:55.366+01:00  INFO 85350 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-12-06 10:54:16; изменённых модулей: 6
новых замечаний нет
```
**PASS**
### уровень 0.5: scripts/refcheck.py
```
Сверка ссылок: расхождений нет (известных — 48)
```
**PASS**
### уровень 0.7: scripts/listcheck.py
```
Проверка динамических списков: расхождений нет (известных — 0)
```
**PASS**
### уровень 0.8: scripts/queryfields.py
```
Сверка полей запросов: расхождений нет (известных — 4)
```
**PASS**
### уровень 0.85: scripts/navcheck.py
```
Сверка навигации форм: ссылка «Файлы» скрыта во всех формах документов (форм — 51)
```
**PASS**
### уровень 0.9: scripts/colfont.py (шрифт шапки колонок)
```
Колонки без шрифта шапки: 0 (в формах 0); с titleFont: 2778
```
**PASS**
### уровень 0.93: scripts/reportstyle.py (оформление отчётов)
```
reportstyle: расхождений 0
```
**PASS**
### уровень 0.95: scripts/menucheck.py (фактическое меню разделов)
```

Сверка меню: подсистем 45, расхождений сверх базы 0, протухших строк базы 0
```
**PASS**
### ОписаниеИзменений: секция текущей версии на ru/fr/en/es
```
Языков: 4, пунктов изменений: 20
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.19.4.json
версия 2.0.19.4: ru=5, fr=5, en=5, es=5
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS 656317c80e2453072df40bae9e91d5039cf40057 2.0.19.4 2026-12-06T15:32:21
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/build-2-0-19-4-acceptance.md
```
Приёмка закрыта: критериев 13, однотипных объектов 10
```
**PASS**
### карта архитектуры актуальна: scripts/archmap.py --check (обновить: python3 scripts/archmap.py)
```
archmap: docs/ARCHITECTURE.md актуален
```
**PASS**
### неслитые ветки с правками конфигурации: scripts/branchcheck.sh
```
Сверка веток: неслитых правок конфигурации нет (проверено веток: 20)
```
**PASS**

## Git hygiene

### git status
```
 M docs/ARCHITECTURE.md
 M docs/DEPLOY.md
 M docs/ROADMAP.md
 M docs/TECHDEBT.md
 M src/cf/src/CommonForms/ФормаОтчёта/Module.bsl
 M src/cf/src/CommonModules/НастройкиРабочегоМестаКассира/Module.bsl
 M src/cf/src/CommonModules/НумерацияДокументов/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Attributes/ДокументыВОжидании/ExtInfo/ListSettings.dcss
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
 M src/cf/src/DataProcessors/НастройкиПрограммы/Forms/НастройкаРабочегоМестаКассира/Form.form
 M src/cf/src/DataProcessors/НастройкиПрограммы/Forms/НастройкаРабочегоМестаКассира/Module.bsl
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M tests/ui/core.bsl
 M tests/ui/role-scenarios.txt
 M tests/ui/scenarios.txt
?? .ai/reports/build-2-0-19-4-acceptance.md
?? .ai/reports/build-2-0-19-4-final-check.md
?? .ai/reviews/build-2-0-19-4/
?? docs/plans/order-payment-state.md
```

### Запретные пути (CLAUDE.md «Не трогаю»)
нет

### Бинарники 1С в индексе/untracked
нет

### NFC/NFD-дубликаты путей (tiny1C workflow-007)
нет

### Secret heuristic (grep + значение SMOKE_PWD из env; не сканер секретов)
no hits (grep heuristic only — not a real secret scanner)

### New TODO/FIXME introduced (added lines only)
none found

### Новые подавления BSL LS (added lines only)
none found

### Версия конфигурации
2.0.19.3 → 2.0.19.4

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
