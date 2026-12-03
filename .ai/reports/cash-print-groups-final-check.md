# Final check — cash-print-groups
_20261130T060547Z_


## Scope

```
.ai/reports/cash-print-groups-acceptance.md
.ai/reports/cash-print-groups-final-check.md
.ai/reviews/cash-print-groups/03-code-review.json
.ai/reviews/cash-print-groups/03-code-review.round1.json
.ai/reviews/cash-print-groups/03b-code-review-verify.json
.ai/reviews/cash-print-groups/03b-code-review-verify.round1.json
docs/ARCHITECTURE.md
docs/plans/order-payment-state.md
docs/TECHDEBT.md
scripts/smoke-floor.txt
src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Form.form
src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Module.bsl
src/cf/src/CommonModules/ПечатныеФормыКлиент/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
tests/ui/role-scenarios.txt
tests/ui/scenarios.txt
```

## Gates

### уровень 0: scripts/lint.sh (BSL LS)
```
line 1:0 token recognition error at: '﻿'
line 1:0 token recognition error at: '﻿'
2026-11-30T07:05:54.455+01:00  INFO 40774 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/914 (0:00:00 / ?) Analyzing files...   4% [=                       ]  42/914 (0:00:01 / 0:00:20) Analyzing files...  17% [====                    ] 157/914 (0:00:02 / 0:00:09) Analyzing files...  24% [=====                   ] 221/914 (0:00:03 / 0:00:09) Analyzing files...  25% [======                  ] 234/914 (0:00:04 / 0:00:11) Analyzing files...  42% [==========              ] 392/914 (0:00:05 / 0:00:06) Analyzing files...  57% [=============           ] 528/914 (0:00:06 / 0:00:04) Analyzing files...  80% [===================     ] 734/914 (0:00:07 / 0:00:01) Analyzing files... 100% [========================] 914/914 (0:00:07 / 0:00:00) Analyzing files... 100% [========================] 914/914 (0:00:07 / 0:00:00) 
2026-11-30T07:06:05.365+01:00  INFO 40774 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-10-18 20:37:12; изменённых модулей: 3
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
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.18.13.json
версия 2.0.18.13: ru=3, fr=3, en=3, es=3
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS 0c438c660fd0f370de48cedc1380526f09a269fc 2.0.18.13 2026-11-30T06:05:06 выборочно: интерфейс 38 из 70
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/cash-print-groups-acceptance.md
```
Приёмка закрыта: критериев 8, однотипных объектов 10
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
 M src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Form.form
 M src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Module.bsl
 M src/cf/src/CommonModules/ПечатныеФормыКлиент/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
 M tests/ui/role-scenarios.txt
 M tests/ui/scenarios.txt
?? .ai/reports/cash-print-groups-acceptance.md
?? .ai/reports/cash-print-groups-final-check.md
?? .ai/reviews/cash-print-groups/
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
```
+	// BSLLS:SetPrivilegedMode-off
+	// BSLLS:SetPrivilegedMode-on
```
Каждое подавление — осознанное: проверь, что оно не прячет настоящую ошибку.

### Версия конфигурации
2.0.18.12 → 2.0.18.13

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
