# Final check — build-2-0-19-8
_20261209T181842Z_


## Scope

```
.ai/reports/build-2-0-19-8-acceptance.md
.ai/reports/build-2-0-19-8-final-check.md
.ai/reviews/help/03-code-review.json
docs/ARCHITECTURE.md
docs/DEPLOY.md
docs/kb/release-2.0.19/05-caisse-prix-minimal-remboursement-virgule.kb.json
docs/plans/order-payment-state.md
docs/ROADMAP.md
docs/TECHDEBT.md
docs/TESTING.md
docs/testing/doc-scenarios.md
src/cf/src/Catalogs/МестаХранения/Forms/ФормаЭлемента/Form.form
src/cf/src/CommonModules/КонтрольЦенПродажи/Module.bsl
src/cf/src/CommonModules/РозничныеПродажиКлиентСервер/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
src/cf/src/DataProcessors/VentesEnDetail/Forms/ФормаВводаЧисла/Form.form
src/cf/src/DataProcessors/VentesEnDetail/Forms/ФормаСложнойОплаты/Form.form
src/cf/src/DataProcessors/VentesEnDetail/Forms/ФормаРедактированияСтроки/Form.form
src/cf/src/DataProcessors/VentesEnDetail/Forms/ФормаВводаЧисла/Module.bsl
src/cf/src/DataProcessors/VentesEnDetail/Forms/ФормаПростойОплаты/Module.bsl
src/cf/src/DataProcessors/VentesEnDetail/Forms/ФормаРедактированияСтроки/Module.bsl
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Form.form
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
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
2026-12-09T21:18:51.301+03:00  INFO 60668 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/915 (0:00:00 / ?) Analyzing files...   1% [                        ]  10/915 (0:00:01 / 0:01:30) Analyzing files...  15% [===                     ] 141/915 (0:00:02 / 0:00:11) Analyzing files...  32% [=======                 ] 293/915 (0:00:03 / 0:00:06) Analyzing files...  45% [==========              ] 414/915 (0:00:04 / 0:00:04) Analyzing files...  47% [===========             ] 437/915 (0:00:05 / 0:00:05) Analyzing files...  54% [=============           ] 498/915 (0:00:06 / 0:00:05) Analyzing files...  65% [===============         ] 596/915 (0:00:07 / 0:00:03) Analyzing files...  78% [==================      ] 722/915 (0:00:08 / 0:00:02) Analyzing files...  94% [======================  ] 868/915 (0:00:09 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:09 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:09 / 0:00:00) 
2026-12-09T21:19:04.246+03:00  INFO 60668 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-12-07 00:55:01; изменённых модулей: 7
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
Языков: 4, пунктов изменений: 24
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.19.8.json
версия 2.0.19.8: ru=6, fr=6, en=6, es=6
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS 9ee8b83929f9034c5c69268eca468706f89514b4 2.0.19.8 2026-12-09T17:24:30
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/build-2-0-19-8-acceptance.md
```
Приёмка закрыта: критериев 12, однотипных объектов 14
```
**PASS**
### карта архитектуры актуальна: scripts/archmap.py --check (обновить: python3 scripts/archmap.py)
```
archmap: docs/ARCHITECTURE.md актуален
```
**PASS**
### неслитые ветки с правками конфигурации: scripts/branchcheck.sh
```
Сверка веток: неслитых правок конфигурации нет (проверено веток: 21)
```
**PASS**

## Git hygiene

### git status
```
 M docs/ARCHITECTURE.md
 M docs/DEPLOY.md
 M docs/ROADMAP.md
 M docs/TECHDEBT.md
 M docs/TESTING.md
 M docs/testing/doc-scenarios.md
 M src/cf/src/Catalogs/МестаХранения/Forms/ФормаЭлемента/Form.form
 M src/cf/src/CommonModules/КонтрольЦенПродажи/Module.bsl
 M src/cf/src/CommonModules/РозничныеПродажиКлиентСервер/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Form.form
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/ФормаВводаЧисла/Form.form
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/ФормаВводаЧисла/Module.bsl
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/ФормаПростойОплаты/Module.bsl
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/ФормаРедактированияСтроки/Form.form
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/ФормаРедактированияСтроки/Module.bsl
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/ФормаСложнойОплаты/Form.form
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/ФормаСложнойОплаты/Module.bsl
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M tests/ui/core.bsl
 M tests/ui/role-scenarios.txt
 M tests/ui/scenarios.txt
?? .ai/reports/build-2-0-19-8-acceptance.md
?? .ai/reports/build-2-0-19-8-final-check.md
?? .ai/reviews/help/
?? docs/kb/release-2.0.19/05-caisse-prix-minimal-remboursement-virgule.kb.json
?? docs/plans/order-payment-state.md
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
2.0.19.7 → 2.0.19.8

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
