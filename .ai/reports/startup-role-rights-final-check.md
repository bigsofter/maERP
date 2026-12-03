# Final check — startup-role-rights
_20261203T192630Z_


## Scope

```
.ai/reports/startup-role-rights-acceptance.md
.ai/reports/startup-role-rights-final-check.md
.ai/reviews/startup-role-rights/02-plan-review.json
.ai/reviews/startup-role-rights/03-code-review.json
.ai/reviews/startup-role-rights/05-security-review.json
docs/ARCHITECTURE.md
docs/DEPLOY.md
docs/plans/order-payment-state.md
docs/ROADMAP.md
docs/TECHDEBT.md
scripts/bsl-baseline-counts.json
src/cf/src/CommonModules/ОбщегоНазначенияВызовСервера/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
tests/ui/core.bsl
```

## Gates

### уровень 0: scripts/lint.sh (BSL LS)
```
line 1:0 token recognition error at: '﻿'
line 1:0 token recognition error at: '﻿'
2026-12-03T20:26:37.684+01:00  INFO 21451 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/914 (0:00:00 / ?) Analyzing files...   2% [                        ]  21/914 (0:00:01 / 0:00:42) Analyzing files...  15% [===                     ] 145/914 (0:00:02 / 0:00:10) Analyzing files...  32% [=======                 ] 297/914 (0:00:03 / 0:00:06) Analyzing files...  45% [===========             ] 419/914 (0:00:04 / 0:00:04) Analyzing files...  51% [============            ] 469/914 (0:00:05 / 0:00:04) Analyzing files...  64% [===============         ] 588/914 (0:00:06 / 0:00:03) Analyzing files...  78% [==================      ] 713/914 (0:00:07 / 0:00:01) Analyzing files...  95% [======================= ] 877/914 (0:00:08 / 0:00:00) Analyzing files... 100% [========================] 914/914 (0:00:08 / 0:00:00) Analyzing files... 100% [========================] 914/914 (0:00:08 / 0:00:00) 
2026-12-03T20:26:49.404+01:00  INFO 21451 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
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
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.18.17.json
версия 2.0.18.17: ru=1, fr=1, en=1, es=1
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS 63329be0ac55354d6cfbfc5619504b57768c936f 2.0.18.17 2026-12-03T14:00:46
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/startup-role-rights-acceptance.md
```
Приёмка закрыта: критериев 7, однотипных объектов 13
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
 M src/cf/src/CommonModules/ОбщегоНазначенияВызовСервера/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M tests/ui/core.bsl
?? .ai/reports/startup-role-rights-acceptance.md
?? .ai/reports/startup-role-rights-final-check.md
?? .ai/reviews/startup-role-rights/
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
2.0.18.15 → 2.0.18.17

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
