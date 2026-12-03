# Final check — margin-report
_20261129T215026Z_


## Scope

```
.ai/reports/cash-print-groups-acceptance.md
.ai/reports/margin-report-acceptance.md
.ai/reports/margin-report-final-check.md
.ai/reviews/margin-report/03-code-review.json
.ai/reviews/margin-report/03-code-review.round1.json
.ai/reviews/margin-report/03b-code-review-verify.json
docs/ARCHITECTURE.md
docs/BILLING.md
docs/plans/order-payment-state.md
docs/ROADMAP.md
docs/TECHDEBT.md
scripts/smoke-floor.txt
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
src/cf/src/Documents/ПоступлениеТоваровУслуг/ПоступлениеТоваровУслуг.mdo
src/cf/src/Documents/ПоступлениеТоваровУслуг/Commands/Маржинальность/CommandModule.bsl
src/cf/src/Reports/МаржинальностьПартий/МаржинальностьПартий.mdo
src/cf/src/Reports/МаржинальностьПартий/ManagerModule.bsl
src/cf/src/Reports/МаржинальностьПартий/ObjectModule.bsl
src/cf/src/Reports/МаржинальностьПартий/Templates/ОсновнаяСхемаКомпоновкиДанных/Template.dcs
src/cf/src/Roles/ПросмотрОтчетов/Rights.rights
src/cf/src/Roles/МенеджерПоЗакупкам/Rights.rights
src/cf/src/Subsystems/Закупки/Закупки.mdo
src/cf/src/Subsystems/Закупки/CommandInterface.cmi
tests/ui/core.bsl
tests/ui/role-scenarios.txt
tests/ui/scenarios.txt
```

## Gates

### уровень 0: scripts/lint.sh (BSL LS)
```
line 1:0 token recognition error at: '﻿'
line 1:0 token recognition error at: '﻿'
2026-11-29T22:50:40.330+01:00  INFO 34173 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/914 (0:00:00 / ?) Analyzing files...   1% [                        ]  14/914 (0:00:01 / 0:01:04) Analyzing files...   3% [                        ]  34/914 (0:00:02 / 0:00:52) Analyzing files...  10% [==                      ]  96/914 (0:00:03 / 0:00:25) Analyzing files...  16% [===                     ] 150/914 (0:00:04 / 0:00:20) Analyzing files...  22% [=====                   ] 202/914 (0:00:05 / 0:00:17) Analyzing files...  30% [=======                 ] 281/914 (0:00:06 / 0:00:13) Analyzing files...  38% [=========               ] 352/914 (0:00:07 / 0:00:11) Analyzing files...  43% [==========              ] 399/914 (0:00:08 / 0:00:10) Analyzing files...  52% [============            ] 481/914 (0:00:11 / 0:00:09) Analyzing files...  58% [==============          ] 536/914 (0:00:12 / 0:00:08) Analyzing files...  65% [===============         ] 599/914 (0:00:13 / 0:00:06) Analyzing files...  75% [==================      ] 693/914 (0:00:14 / 0:00:04) Analyzing files...  84% [====================    ] 768/914 (0:00:15 / 0:00:02) Analyzing files...  90% [=====================   ] 825/914 (0:00:16 / 0:00:01) Analyzing files... 100% [========================] 914/914 (0:00:16 / 0:00:00) Analyzing files... 100% [========================] 914/914 (0:00:16 / 0:00:00) 
2026-11-29T22:51:02.714+01:00  INFO 34173 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-10-18 20:37:12; изменённых модулей: 4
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
Сверка навигации форм: ссылка «Файлы» скрыта во всех формах документов (форм — 50)
```
**PASS**
### уровень 0.9: scripts/colfont.py (шрифт шапки колонок)
```
Колонки без шрифта шапки: 0 (в формах 0); с titleFont: 2764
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
Языков: 4, пунктов изменений: 12
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.18.12.json
версия 2.0.18.12: ru=3, fr=3, en=3, es=3
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS 9b1dae89e6a0e7aacbc778d8e5e29dc849087763 2.0.18.12 2026-11-29T21:50:22
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/margin-report-acceptance.md
```
Приёмка закрыта: критериев 13, однотипных объектов 13
```
**PASS**
### карта архитектуры актуальна: scripts/archmap.py --check (обновить: python3 scripts/archmap.py)
```
archmap: docs/ARCHITECTURE.md актуален
```
**PASS**
### неслитые ветки с правками конфигурации: scripts/branchcheck.sh
```
Сверка веток: неслитых правок конфигурации нет (проверено веток: 18)
```
**PASS**

## Git hygiene

### git status
```
 M docs/ARCHITECTURE.md
 M docs/BILLING.md
 M docs/ROADMAP.md
 M docs/TECHDEBT.md
 M scripts/smoke-floor.txt
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/ПоступлениеТоваровУслуг.mdo
 M src/cf/src/Roles/МенеджерПоЗакупкам/Rights.rights
 M src/cf/src/Roles/МенеджерПоПродажам/Rights.rights
 M src/cf/src/Roles/ПросмотрОтчетов/Rights.rights
 M src/cf/src/Subsystems/Закупки/CommandInterface.cmi
 M src/cf/src/Subsystems/Закупки/Закупки.mdo
 M tests/ui/core.bsl
 M tests/ui/role-scenarios.txt
 M tests/ui/scenarios.txt
?? .ai/reports/cash-print-groups-acceptance.md
?? .ai/reports/margin-report-acceptance.md
?? .ai/reports/margin-report-final-check.md
?? .ai/reviews/margin-report/03-code-review.json
?? .ai/reviews/margin-report/03-code-review.round1.json
?? .ai/reviews/margin-report/03b-code-review-verify.json
?? docs/plans/order-payment-state.md
?? src/cf/src/Documents/ПоступлениеТоваровУслуг/Commands/Маржинальность/
?? src/cf/src/Reports/МаржинальностьПартий/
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
```
+// BSLLS:MagicNumber-off - количества и цены сценариев маржинальности партий - данные примеров.
```
Каждое подавление — осознанное: проверь, что оно не прячет настоящую ошибку.

### Версия конфигурации
2.0.18.11 → 2.0.18.12

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- новые объекты/формы (1 файлов), а реестр docs/TESTS.xlsx не менялся — изменение состава тестов фиксируется в реестре
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
