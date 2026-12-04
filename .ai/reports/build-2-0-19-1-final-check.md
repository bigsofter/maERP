# Final check — build-2-0-19-1
_20261204T144839Z_


## Scope

```
.ai/reports/build-2-0-19-1-acceptance.md
.ai/reports/build-2-0-19-1-final-check.md
.ai/reviews/build-2-0-19-1/03-code-review.json
.ai/reviews/build-2-0-19-1/03b-code-review-verify.json
docs/ARCHITECTURE.md
docs/DEPLOY.md
docs/plans/order-payment-state.md
docs/ROADMAP.md
docs/TECHDEBT.md
scripts/bsl-baseline-counts.json
src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Form.form
src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/ЗагрузкаИзФайла/Forms/Форма/Module.bsl
tests/ui/core.bsl
tests/ui/scenarios.txt
```

## Gates

### уровень 0: scripts/lint.sh (BSL LS)
```
line 1:0 token recognition error at: '﻿'
line 1:0 token recognition error at: '﻿'
2026-12-04T15:48:49.424+01:00  INFO 10515 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/914 (0:00:00 / ?) Analyzing files...   0% [                        ]   9/914 (0:00:01 / 0:01:41) Analyzing files...   2% [                        ]  23/914 (0:00:02 / 0:01:17) Analyzing files...   5% [=                       ]  47/914 (0:00:03 / 0:00:55) Analyzing files...   8% [=                       ]  74/914 (0:00:04 / 0:00:45) Analyzing files...   9% [==                      ]  90/914 (0:00:05 / 0:00:45) Analyzing files...  11% [==                      ] 104/914 (0:00:06 / 0:00:46) Analyzing files...  12% [==                      ] 114/914 (0:00:07 / 0:00:49) Analyzing files...  13% [===                     ] 125/914 (0:00:10 / 0:01:03) Analyzing files...  16% [===                     ] 148/914 (0:00:11 / 0:00:56) Analyzing files...  20% [====                    ] 188/914 (0:00:12 / 0:00:46) Analyzing files...  25% [======                  ] 231/914 (0:00:13 / 0:00:38) Analyzing files...  34% [========                ] 311/914 (0:00:14 / 0:00:27) Analyzing files...  39% [=========               ] 357/914 (0:00:15 / 0:00:23) Analyzing files...  39% [=========               ] 365/914 (0:00:16 / 0:00:24) Analyzing files...  43% [==========              ] 401/914 (0:00:17 / 0:00:21) Analyzing files...  51% [============            ] 472/914 (0:00:18 / 0:00:16) Analyzing files...  59% [==============          ] 541/914 (0:00:19 / 0:00:13) Analyzing files...  77% [==================      ] 704/914 (0:00:20 / 0:00:05) Analyzing files...  82% [===================     ] 758/914 (0:00:21 / 0:00:04) Analyzing files...  86% [====================    ] 795/914 (0:00:22 / 0:00:03) Analyzing files...  94% [======================  ] 863/914 (0:00:23 / 0:00:01) Analyzing files... 100% [========================] 914/914 (0:00:23 / 0:00:00) Analyzing files... 100% [========================] 914/914 (0:00:23 / 0:00:00) 
2026-12-04T15:49:21.088+01:00  INFO 10515 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-10-18 20:37:12; изменённых модулей: 2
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
Колонки без шрифта шапки: 0 (в формах 0); с titleFont: 2765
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
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.19.1.json
версия 2.0.19.1: ru=2, fr=2, en=2, es=2
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS 38a892d06e83053b0f292256dbba57ea309c5a8e 2.0.19.1 2026-12-04T12:16:33
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/build-2-0-19-1-acceptance.md
```
Приёмка закрыта: критериев 4, однотипных объектов 11
```
**PASS**
### карта архитектуры актуальна: scripts/archmap.py --check (обновить: python3 scripts/archmap.py)
```
archmap: docs/ARCHITECTURE.md актуален
```
**PASS**
### неслитые ветки с правками конфигурации: scripts/branchcheck.sh
```
Сверка веток: неслитых правок конфигурации нет (проверено веток: 19)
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
 M src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Form.form
 M src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/ЗагрузкаИзФайла/Forms/Форма/Module.bsl
 M tests/ui/core.bsl
 M tests/ui/scenarios.txt
?? .ai/reports/build-2-0-19-1-acceptance.md
?? .ai/reports/build-2-0-19-1-final-check.md
?? .ai/reviews/build-2-0-19-1/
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
2.0.18.17 → 2.0.19.1

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
