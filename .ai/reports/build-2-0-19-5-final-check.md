# Final check — build-2-0-19-5
_20261207T075806Z_


## Scope

```
.ai/reports/build-2-0-19-5-acceptance.md
.ai/reports/build-2-0-19-5-final-check.md
.ai/reports/build-2-0-19-5.md
.ai/reviews/build-2-0-19-5/03-code-review.json
.ai/reviews/build-2-0-19-5/03b-code-review-verify.json
.ai/reviews/cashier-other-stores-stock/02-plan-review.json
.ai/reviews/help/03-code-review.json
docs/ARCHITECTURE.md
docs/DEPLOY.md
docs/kb/release-2.0.19/02-stock-autres-magasins-caisse.kb.json
docs/kb/release-2.0.19/02-stock-autres-magasins-caisse.ru.kb.json
docs/plans/cashier-other-stores-stock.md
docs/plans/order-payment-state.md
docs/ROADMAP.md
docs/TECHDEBT.md
docs/testing/doc-scenarios.md
docs/TESTS.xlsx
scripts/bsl-baseline-counts.json
src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Module.bsl
src/cf/src/Catalogs/МестаХранения/ManagerModule.bsl
src/cf/src/CommonForms/ФормаПервогоЗапуска/Form.form
src/cf/src/CommonModules/НачальноеЗаполнениеВызовСервера/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/Constants/ПоказыватьОстаткиДругихМагазиновВКассе/ПоказыватьОстаткиДругихМагазиновВКассе.mdo
src/cf/src/DataProcessors/НастройкиПрограммы/Forms/Продажи/Form.form
src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Form.form
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
src/cf/src/FunctionalOptions/ПоказыватьОстаткиДругихМагазиновВКассе/ПоказыватьОстаткиДругихМагазиновВКассе.mdo
tests/ui/_one.txt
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
2026-12-07T08:58:16.588+01:00  INFO 40318 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/915 (0:00:00 / ?) Analyzing files...   0% [                        ]   9/915 (0:00:01 / 0:01:48) Analyzing files...   1% [                        ]  14/915 (0:00:02 / 0:02:09) Analyzing files...   8% [==                      ]  77/915 (0:00:03 / 0:00:32) Analyzing files...  12% [===                     ] 117/915 (0:00:04 / 0:00:27) Analyzing files...  13% [===                     ] 123/915 (0:00:06 / 0:00:38) Analyzing files...  14% [===                     ] 135/915 (0:00:07 / 0:00:40) Analyzing files...  16% [====                    ] 154/915 (0:00:08 / 0:00:39) Analyzing files...  20% [====                    ] 188/915 (0:00:09 / 0:00:34) Analyzing files...  24% [=====                   ] 220/915 (0:00:10 / 0:00:31) Analyzing files...  25% [======                  ] 237/915 (0:00:11 / 0:00:31) Analyzing files...  36% [========                ] 330/915 (0:00:12 / 0:00:21) Analyzing files...  42% [==========              ] 393/915 (0:00:13 / 0:00:17) Analyzing files...  50% [============            ] 458/915 (0:00:14 / 0:00:13) Analyzing files...  58% [==============          ] 539/915 (0:00:15 / 0:00:10) Analyzing files...  68% [================        ] 627/915 (0:00:16 / 0:00:07) Analyzing files...  80% [===================     ] 736/915 (0:00:17 / 0:00:04) Analyzing files...  90% [=====================   ] 827/915 (0:00:18 / 0:00:01) Analyzing files...  98% [======================= ] 905/915 (0:00:19 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:19 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:19 / 0:00:00) 
2026-12-07T08:58:43.316+01:00  INFO 40318 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-12-07 00:55:01; изменённых модулей: 5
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
Колонки без шрифта шапки: 0 (в формах 0); с titleFont: 2780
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
Языков: 4, пунктов изменений: 8
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.19.5.json
версия 2.0.19.5: ru=2, fr=2, en=2, es=2
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS ecc5f593dc9b8c2b2a46984fb9f067b077db85c0 2.0.19.5 2026-12-07T07:53:39
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/build-2-0-19-5-acceptance.md
```
Приёмка закрыта: критериев 11, однотипных объектов 11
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
 M docs/TESTS.xlsx
 M docs/testing/doc-scenarios.md
 M scripts/bsl-baseline-counts.json
 M src/cf/src/Catalogs/МестаХранения/ManagerModule.bsl
 M src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Module.bsl
 M src/cf/src/CommonForms/ФормаПервогоЗапуска/Form.form
 M src/cf/src/CommonModules/НачальноеЗаполнениеВызовСервера/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Form.form
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
 M src/cf/src/DataProcessors/НастройкиПрограммы/Forms/Продажи/Form.form
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M tests/ui/core.bsl
 M tests/ui/role-scenarios.txt
 M tests/ui/scenarios.txt
?? .ai/reports/build-2-0-19-5-acceptance.md
?? .ai/reports/build-2-0-19-5-final-check.md
?? .ai/reports/build-2-0-19-5.md
?? .ai/reviews/build-2-0-19-5/
?? .ai/reviews/cashier-other-stores-stock/
?? .ai/reviews/help/
?? docs/kb/release-2.0.19/02-stock-autres-magasins-caisse.kb.json
?? docs/kb/release-2.0.19/02-stock-autres-magasins-caisse.ru.kb.json
?? docs/plans/cashier-other-stores-stock.md
?? docs/plans/order-payment-state.md
?? src/cf/src/Constants/ПоказыватьОстаткиДругихМагазиновВКассе/
?? src/cf/src/FunctionalOptions/ПоказыватьОстаткиДругихМагазиновВКассе/
?? tests/ui/_one.txt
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
2.0.19.4 → 2.0.19.5

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
