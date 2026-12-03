# Final check — cash-return-ui
_20261128T153649Z_


## Scope

```
.ai/reports/cash-return-ui-acceptance.md
.ai/reports/cash-return-ui-final-check.md
.ai/reports/sales-price-field-acceptance.md
.ai/reviews/cash-return-ui/03-code-review.json
.ai/reviews/purchase-prices/02-plan-review.json
.ai/reviews/purchase-prices/02-plan-review.round1.json
.ai/reviews/purchase-prices/02-plan-review.round2.json
.ai/reviews/purchase-prices/02-plan-review.round3.json
.ai/reviews/purchase-prices/02-plan-review.round4.json
.ai/reviews/purchase-prices/02-plan-review.round5.json
.ai/reviews/purchase-prices/02-plan-review.round6.json
.ai/reviews/purchase-prices/02-plan-review.round7.json
docs/ARCHITECTURE.md
docs/plans/order-payment-state.md
docs/plans/purchase-prices-bv-draft.md
docs/plans/purchase-prices.md
docs/TECHDEBT.md
scripts/smoke-floor.txt
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Form.form
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
src/cf/src/Roles/PDV/Rights.rights
tests/ui/scenarios.txt
```

## Gates

### уровень 0: scripts/lint.sh (BSL LS)
```
line 1:0 token recognition error at: '﻿'
line 1:0 token recognition error at: '﻿'
2026-11-28T16:36:56.282+01:00  INFO 60008 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/911 (0:00:00 / ?) Analyzing files...   3% [                        ]  32/911 (0:00:01 / 0:00:27) Analyzing files...  15% [===                     ] 138/911 (0:00:02 / 0:00:11) Analyzing files...  30% [=======                 ] 280/911 (0:00:03 / 0:00:06) Analyzing files...  45% [==========              ] 413/911 (0:00:04 / 0:00:04) Analyzing files...  49% [===========             ] 454/911 (0:00:05 / 0:00:05) Analyzing files...  61% [==============          ] 561/911 (0:00:06 / 0:00:03) Analyzing files...  75% [==================      ] 688/911 (0:00:07 / 0:00:02) Analyzing files...  91% [=====================   ] 830/911 (0:00:08 / 0:00:00) Analyzing files... 100% [========================] 911/911 (0:00:08 / 0:00:00) Analyzing files... 100% [========================] 911/911 (0:00:08 / 0:00:00) 
2026-11-28T16:37:08.229+01:00  INFO 60008 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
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
Языков: 4, пунктов изменений: 8
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.18.9.json
версия 2.0.18.9: ru=2, fr=2, en=2, es=2
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS ffe212aef0848b7cb7c7b9195801071d2931c1de 2.0.18.9 2026-11-28T14:56:13 выборочно: интерфейс 6 из 67
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/cash-return-ui-acceptance.md
```
Приёмка закрыта: критериев 11, однотипных объектов 9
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
 M docs/TECHDEBT.md
 M scripts/smoke-floor.txt
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Form.form
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M src/cf/src/Roles/PDV/Rights.rights
 M tests/ui/scenarios.txt
?? .ai/reports/cash-return-ui-acceptance.md
?? .ai/reports/cash-return-ui-final-check.md
?? .ai/reports/sales-price-field-acceptance.md
?? .ai/reviews/cash-return-ui/
?? .ai/reviews/purchase-prices/
?? docs/plans/order-payment-state.md
?? docs/plans/purchase-prices-bv-draft.md
?? docs/plans/purchase-prices.md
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
2.0.18.8 → 2.0.18.9

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
