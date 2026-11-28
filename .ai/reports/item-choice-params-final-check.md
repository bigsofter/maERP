# Final check — item-choice-params
_20261128T083418Z_


## Scope

```
.ai/reports/item-choice-params-acceptance.md
.ai/reports/item-choice-params-final-check.md
.ai/reviews/item-choice-params/03-code-review.json
.ai/reviews/sales-series/02-plan-review.json
.ai/reviews/sales-series/02-plan-review.round1.json
.ai/reviews/sales-series/02-plan-review.round2.json
CLAUDE.md
docs/ARCHITECTURE.md
docs/plans/order-payment-state.md
docs/plans/sales-series.md
docs/RELEASING.md
docs/ROADMAP.md
docs/TECHDEBT.md
docs/testing/doc-scenarios.md
scripts/impact.py
scripts/smoke-floor.txt
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
src/cf/src/Documents/АктРазбора/АктРазбора.mdo
src/cf/src/Documents/УценкаТоваров/УценкаТоваров.mdo
src/cf/src/Documents/ПересчётТоваров/ПересчётТоваров.mdo
src/cf/src/Documents/ПеремещениеТоваров/ПеремещениеТоваров.mdo
src/cf/src/Documents/ВозвратОтПокупателя/ВозвратОтПокупателя.mdo
src/cf/src/Documents/ОприходованиеТоваров/ОприходованиеТоваров.mdo
src/cf/src/Documents/ПотребностьТорговойТочки/ПотребностьТорговойТочки.mdo
src/cf/src/Documents/ВозвратОтПокупателяНалоговый/ВозвратОтПокупателяНалоговый.mdo
tests/ui/core.bsl
tests/ui/scenarios.txt
```

## Gates

### уровень 0: scripts/lint.sh (BSL LS)
```
line 1:0 token recognition error at: '﻿'
line 1:0 token recognition error at: '﻿'
2026-11-28T09:34:27.531+01:00  INFO 91924 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/911 (0:00:00 / ?) Analyzing files...   3% [                        ]  30/911 (0:00:01 / 0:00:29) Analyzing files...  12% [===                     ] 118/911 (0:00:02 / 0:00:13) Analyzing files...  20% [====                    ] 183/911 (0:00:03 / 0:00:11) Analyzing files...  25% [======                  ] 236/911 (0:00:04 / 0:00:11) Analyzing files...  33% [=======                 ] 303/911 (0:00:05 / 0:00:10) Analyzing files...  34% [========                ] 310/911 (0:00:06 / 0:00:11) Analyzing files...  43% [==========              ] 398/911 (0:00:07 / 0:00:09) Analyzing files...  56% [=============           ] 514/911 (0:00:08 / 0:00:06) Analyzing files...  68% [================        ] 620/911 (0:00:09 / 0:00:04) Analyzing files...  79% [==================      ] 720/911 (0:00:10 / 0:00:02) Analyzing files...  86% [====================    ] 791/911 (0:00:11 / 0:00:01) Analyzing files...  99% [======================= ] 909/911 (0:00:12 / 0:00:00) Analyzing files... 100% [========================] 911/911 (0:00:12 / 0:00:00) Analyzing files... 100% [========================] 911/911 (0:00:12 / 0:00:00) 
2026-11-28T09:34:43.394+01:00  INFO 91924 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-10-18 20:37:12; изменённых модулей: 1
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
Языков: 4, пунктов изменений: 4
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.18.8.json
версия 2.0.18.8: ru=1, fr=1, en=1, es=1
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS 6c3e05e2cf4caa181c7e23c974763fc2cae9497b 2.0.18.8 2026-11-28T07:55:32
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/item-choice-params-acceptance.md
```
Приёмка закрыта: критериев 8, однотипных объектов 21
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
 M .ai/reports/item-choice-params-acceptance.md
 M CLAUDE.md
 M docs/ARCHITECTURE.md
 M docs/RELEASING.md
 M docs/ROADMAP.md
 M docs/TECHDEBT.md
 M docs/testing/doc-scenarios.md
 M scripts/smoke-floor.txt
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M src/cf/src/Documents/АктРазбора/АктРазбора.mdo
 M src/cf/src/Documents/ВозвратОтПокупателя/ВозвратОтПокупателя.mdo
 M src/cf/src/Documents/ВозвратОтПокупателяНалоговый/ВозвратОтПокупателяНалоговый.mdo
 M src/cf/src/Documents/ОприходованиеТоваров/ОприходованиеТоваров.mdo
 M src/cf/src/Documents/ПеремещениеТоваров/ПеремещениеТоваров.mdo
 M src/cf/src/Documents/ПересортицаТоваров/ПересортицаТоваров.mdo
 M src/cf/src/Documents/ПересчётТоваров/ПересчётТоваров.mdo
 M src/cf/src/Documents/ПотребностьТорговойТочки/ПотребностьТорговойТочки.mdo
 M src/cf/src/Documents/СписаниеТоваров/СписаниеТоваров.mdo
 M src/cf/src/Documents/УценкаТоваров/УценкаТоваров.mdo
 M tests/ui/core.bsl
 M tests/ui/scenarios.txt
?? .ai/reports/item-choice-params-final-check.md
?? .ai/reviews/item-choice-params/
?? .ai/reviews/sales-series/
?? docs/plans/order-payment-state.md
?? docs/plans/sales-series.md
?? scripts/impact.py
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
2.0.18.7 → 2.0.18.8

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
