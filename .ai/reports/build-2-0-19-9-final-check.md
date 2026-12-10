# Final check — build-2-0-19-9
_20261210T060627Z_


## Scope

```
.ai/reports/build-2-0-19-9-acceptance.md
.ai/reports/build-2-0-19-9-final-check.md
.ai/reviews/build-2-0-19-9/02-plan-review.json
.ai/reviews/build-2-0-19-9/03-code-review.json
.ai/reviews/build-2-0-19-9/03b-code-review-verify-round2.json
.ai/reviews/build-2-0-19-9/03b-code-review-verify-round3.json
.ai/reviews/build-2-0-19-9/03b-code-review-verify-round4.json
.ai/reviews/build-2-0-19-9/03b-code-review-verify-round5.json
.ai/reviews/build-2-0-19-9/03b-code-review-verify.json
.ai/reviews/build-2-0-19-9/03c-verify-note.md
.ai/reviews/build-2-0-19-9/04-database-review.json
.ai/reviews/build-2-0-19-9/05-security-review.json
.ai/reviews/help/03-code-review.json
docs/ARCHITECTURE.md
docs/DEPLOY.md
docs/kb/release-2.0.19/06-session-fermee-administrateur.kb.json
docs/plans/closed-shift-edit.md
docs/plans/order-payment-state.md
docs/ROADMAP.md
docs/TECHDEBT.md
docs/TESTING.md
docs/testing/doc-scenarios.md
docs/TESTS.xlsx
src/cf/src/CommonModules/ПодпискиНаСобытия/Module.bsl
src/cf/src/CommonModules/НезавершенныеПродажиКассы/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
src/cf/src/EventSubscriptions/ПравкаЗакрытойСменыОтменаПроведения/ПравкаЗакрытойСменыОтменаПроведения.mdo
tests/ui/_one.txt
tests/ui/core.bsl
tests/ui/scenarios.txt
```

## Gates

### уровень 0: scripts/lint.sh (BSL LS)
```
Веб-клиент: нарушений 0
line 1:0 token recognition error at: '﻿'
line 1:0 token recognition error at: '﻿'
2026-12-10T09:06:36.347+03:00  INFO 65535 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/915 (0:00:00 / ?) Analyzing files...   1% [                        ]  15/915 (0:00:01 / 0:01:00) Analyzing files...  17% [====                    ] 158/915 (0:00:02 / 0:00:09) Analyzing files...  32% [=======                 ] 296/915 (0:00:03 / 0:00:06) Analyzing files...  49% [===========             ] 456/915 (0:00:04 / 0:00:04) Analyzing files...  53% [============            ] 487/915 (0:00:05 / 0:00:04) Analyzing files...  65% [===============         ] 602/915 (0:00:06 / 0:00:03) Analyzing files...  77% [==================      ] 711/915 (0:00:07 / 0:00:02) Analyzing files...  92% [======================  ] 849/915 (0:00:08 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:08 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:08 / 0:00:00) 
2026-12-10T09:06:48.332+03:00  INFO 65535 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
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
Языков: 4, пунктов изменений: 12
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.19.9.json
версия 2.0.19.9: ru=3, fr=3, en=3, es=3
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS c18ebbfa89ea33a4b5a9582432f562a01540765c 2.0.19.9 2026-12-10T06:06:00
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/build-2-0-19-9-acceptance.md
```
Приёмка закрыта: критериев 14, однотипных объектов 11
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
 M docs/TESTS.xlsx
 M docs/testing/doc-scenarios.md
 M src/cf/src/CommonModules/НезавершенныеПродажиКассы/Module.bsl
 M src/cf/src/CommonModules/ПодпискиНаСобытия/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M tests/ui/core.bsl
 M tests/ui/scenarios.txt
?? .ai/reports/build-2-0-19-9-acceptance.md
?? .ai/reports/build-2-0-19-9-final-check.md
?? .ai/reviews/build-2-0-19-9/
?? .ai/reviews/help/
?? docs/kb/release-2.0.19/06-session-fermee-administrateur.kb.json
?? docs/plans/closed-shift-edit.md
?? docs/plans/order-payment-state.md
?? src/cf/src/EventSubscriptions/ПравкаЗакрытойСменыОтменаПроведения/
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
```
+	// BSLLS:YoLetterUsage-off
+	// BSLLS:YoLetterUsage-on
+	// BSLLS:YoLetterUsage-off
+	// BSLLS:YoLetterUsage-on
```
Каждое подавление — осознанное: проверь, что оно не прячет настоящую ошибку.

### Версия конфигурации
2.0.19.8 → 2.0.19.9

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
