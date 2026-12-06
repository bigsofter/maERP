# Final check — build-2-0-19-3
_20261206T112338Z_


## Scope

```
.ai/reports/build-2-0-19-3-acceptance.md
.ai/reports/build-2-0-19-3-final-check.md
.ai/reviews/build-2-0-19-3/03-code-review.json
.ai/reviews/build-2-0-19-3/03b-code-review-verify.json
docs/ARCHITECTURE.md
docs/DEPLOY.md
docs/kb/release-2.0.19/01-besoins-points-de-vente.kb.json
docs/plans/order-payment-state.md
docs/ROADMAP.md
docs/TECHDEBT.md
scripts/bsl-baseline-counts.json
scripts/lint.sh
scripts/webclientcheck.py
src/cf/src/CommonModules/РаботаСДокументамиКлиентСервер/Module.bsl
src/cf/src/CommonModules/ОбщегоНазначенияВызовСервераПовтИсп/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
src/cf/src/Documents/ПотребностьТорговойТочки/ПотребностьТорговойТочки.mdo
src/cf/src/Documents/ПотребностьТорговойТочки/Forms/ФормаДокумента/Form.form
src/cf/src/Documents/ПотребностьТорговойТочки/Forms/ФормаДокумента/Module.bsl
src/cf/src/FunctionalOptions/ИспользоватьУпаковку/ИспользоватьУпаковку.mdo
src/cf/src/FunctionalOptions/ИспользоватьСерииНоменклатуры/ИспользоватьСерииНоменклатуры.mdo
src/cf/src/FunctionalOptions/ИспользоватьХарактеристикиНоменклатуры/ИспользоватьХарактеристикиНоменклатуры.mdo
tests/ui/scenarios.txt
```

## Gates

### уровень 0: scripts/lint.sh (BSL LS)
```
Веб-клиент: нарушений 0
line 1:0 token recognition error at: '﻿'
line 1:0 token recognition error at: '﻿'
2026-12-06T12:24:02.036+01:00  INFO 88943 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/915 (0:00:00 / ?) Analyzing files...   0% [                        ]   9/915 (0:00:01 / 0:01:40) Analyzing files...   3% [                        ]  33/915 (0:00:03 / 0:01:20) Analyzing files...  10% [==                      ]  98/915 (0:00:04 / 0:00:33) Analyzing files...  18% [====                    ] 166/915 (0:00:05 / 0:00:22) Analyzing files...  26% [======                  ] 242/915 (0:00:06 / 0:00:16) Analyzing files...  36% [========                ] 334/915 (0:00:07 / 0:00:12) Analyzing files...  43% [==========              ] 397/915 (0:00:08 / 0:00:10) Analyzing files...  57% [=============           ] 522/915 (0:00:09 / 0:00:06) Analyzing files...  57% [=============           ] 530/915 (0:00:10 / 0:00:07) Analyzing files...  63% [===============         ] 583/915 (0:00:11 / 0:00:06) Analyzing files...  70% [================        ] 642/915 (0:00:12 / 0:00:05) Analyzing files...  75% [==================      ] 687/915 (0:00:13 / 0:00:04) Analyzing files...  80% [===================     ] 737/915 (0:00:14 / 0:00:03) Analyzing files...  97% [======================= ] 896/915 (0:00:15 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:15 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:15 / 0:00:00) 
2026-12-06T12:24:26.605+01:00  INFO 88943 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-12-06 10:54:16; изменённых модулей: 4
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
Языков: 4, пунктов изменений: 16
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.19.3.json
версия 2.0.19.3: ru=4, fr=4, en=4, es=4
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS ecc372864d7a2aacb583cd3818f07d6456114654 2.0.19.3 2026-12-06T11:23:11
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/build-2-0-19-3-acceptance.md
```
Приёмка закрыта: критериев 19, однотипных объектов 9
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
 M scripts/bsl-baseline-counts.json
 M scripts/lint.sh
 M src/cf/src/CommonModules/ОбщегоНазначенияВызовСервераПовтИсп/Module.bsl
 M src/cf/src/CommonModules/РаботаСДокументамиКлиентСервер/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M src/cf/src/Documents/ПотребностьТорговойТочки/ПотребностьТорговойТочки.mdo
 M src/cf/src/FunctionalOptions/ИспользоватьСерииНоменклатуры/ИспользоватьСерииНоменклатуры.mdo
 M src/cf/src/FunctionalOptions/ИспользоватьУпаковку/ИспользоватьУпаковку.mdo
 M src/cf/src/FunctionalOptions/ИспользоватьХарактеристикиНоменклатуры/ИспользоватьХарактеристикиНоменклатуры.mdo
 M tests/ui/scenarios.txt
?? .ai/reports/build-2-0-19-3-acceptance.md
?? .ai/reports/build-2-0-19-3-final-check.md
?? .ai/reviews/build-2-0-19-3/
?? docs/kb/release-2.0.19/
?? docs/plans/order-payment-state.md
?? scripts/webclientcheck.py
?? src/cf/src/Documents/ПотребностьТорговойТочки/Forms/ФормаДокумента/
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
2.0.19.2 → 2.0.19.3

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- новые объекты/формы (1 файлов), а реестр docs/TESTS.xlsx не менялся — изменение состава тестов фиксируется в реестре
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
