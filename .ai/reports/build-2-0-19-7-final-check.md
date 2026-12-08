# Final check — build-2-0-19-7
_20261208T184155Z_


## Scope

```
.ai/reports/build-2-0-19-7-acceptance.md
.ai/reports/build-2-0-19-7-final-check.md
.ai/reviews/build-2-0-19-7/03-code-review-round1.json
.ai/reviews/build-2-0-19-7/03-code-review-round2.json
.ai/reviews/build-2-0-19-7/03-code-review-round3.json
.ai/reviews/build-2-0-19-7/03-code-review.json
.ai/reviews/build-2-0-19-7/03b-code-review-verify.json
.ai/reviews/help/03-code-review.json
docs/ARCHITECTURE.md
docs/DEPLOY.md
docs/kb/release-2.0.19/04-caisse-petit-ecran-attente-etat-z.kb.json
docs/plans/order-payment-state.md
docs/ROADMAP.md
docs/TECHDEBT.md
docs/testing/doc-scenarios.md
docs/TESTS.xlsx
src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Form.form
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Form.form
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
src/cf/src/Documents/КассоваяСмена/ManagerModule.bsl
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
2026-12-08T21:42:17.165+03:00  INFO 97805 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/915 (0:00:00 / ?) Analyzing files...   0% [                        ]   9/915 (0:00:01 / 0:01:40) Analyzing files...   1% [                        ]  11/915 (0:00:02 / 0:02:44) Analyzing files...   4% [=                       ]  43/915 (0:00:03 / 0:01:00) Analyzing files...   8% [==                      ]  77/915 (0:00:04 / 0:00:43) Analyzing files...  13% [===                     ] 123/915 (0:00:05 / 0:00:32) Analyzing files...  16% [===                     ] 150/915 (0:00:06 / 0:00:30) Analyzing files...  19% [====                    ] 182/915 (0:00:07 / 0:00:28) Analyzing files...  26% [======                  ] 245/915 (0:00:08 / 0:00:21) Analyzing files...  27% [======                  ] 252/915 (0:00:09 / 0:00:23) Analyzing files...  30% [=======                 ] 275/915 (0:00:10 / 0:00:23) Analyzing files...  33% [========                ] 307/915 (0:00:15 / 0:00:29) Analyzing files...  36% [========                ] 330/915 (0:00:16 / 0:00:28) Analyzing files...  41% [=========               ] 376/915 (0:00:17 / 0:00:24) Analyzing files...  45% [==========              ] 419/915 (0:00:18 / 0:00:21) Analyzing files...  48% [===========             ] 442/915 (0:00:19 / 0:00:20) Analyzing files...  51% [============            ] 474/915 (0:00:20 / 0:00:18) Analyzing files...  56% [=============           ] 515/915 (0:00:21 / 0:00:16) Analyzing files...  59% [==============          ] 547/915 (0:00:22 / 0:00:14) Analyzing files...  63% [===============         ] 578/915 (0:00:23 / 0:00:13) Analyzing files...  67% [================        ] 614/915 (0:00:24 / 0:00:11) Analyzing files...  73% [=================       ] 675/915 (0:00:25 / 0:00:08) Analyzing files...  80% [===================     ] 733/915 (0:00:26 / 0:00:06) Analyzing files...  83% [====================    ] 768/915 (0:00:27 / 0:00:05) Analyzing files...  90% [=====================   ] 824/915 (0:00:28 / 0:00:03) Analyzing files... 100% [========================] 915/915 (0:00:28 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:28 / 0:00:00) 
2026-12-08T21:42:56.067+03:00  INFO 97805 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-12-07 00:55:01; изменённых модулей: 3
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
Языков: 4, пунктов изменений: 20
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.19.7.json
версия 2.0.19.7: ru=5, fr=5, en=5, es=5
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS e937cfa0317594c5d98fd27a101bb9039d72d72b 2.0.19.7 2026-12-08T16:26:56 выборочно: интерфейс 79 из 90
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/build-2-0-19-7-acceptance.md
```
Приёмка закрыта: критериев 7, однотипных объектов 12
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
 M docs/TESTS.xlsx
 M docs/testing/doc-scenarios.md
 M src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Form.form
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Form.form
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M src/cf/src/Documents/КассоваяСмена/ManagerModule.bsl
 M tests/ui/core.bsl
 M tests/ui/role-scenarios.txt
 M tests/ui/scenarios.txt
?? .ai/reports/build-2-0-19-7-acceptance.md
?? .ai/reports/build-2-0-19-7-final-check.md
?? .ai/reviews/build-2-0-19-7/
?? .ai/reviews/help/
?? docs/kb/release-2.0.19/04-caisse-petit-ecran-attente-etat-z.kb.json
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
2.0.19.6 → 2.0.19.7

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
