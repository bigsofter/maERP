# Final check — build-file-load
_20261214T062503Z_


## Scope

```
.ai/reports/build-file-load-acceptance.md
.ai/reports/build-file-load-final-check.md
.ai/reports/build-file-load.md
.ai/reviews/build-file-load/00-prefix-doctests-report.txt
.ai/reviews/build-file-load/02-plan-review-round1.json
.ai/reviews/build-file-load/02-plan-review-round2.json
.ai/reviews/build-file-load/02-plan-review.json
.ai/reviews/build-file-load/03-code-review-round1.json
.ai/reviews/build-file-load/03-code-review.json
.ai/reviews/build-file-load/03b-code-review-verify-round1.json
.ai/reviews/build-file-load/03b-code-review-verify-round2.json
.ai/reviews/build-file-load/03b-code-review-verify-round3.json
.ai/reviews/build-file-load/03b-code-review-verify-round4.json
.ai/reviews/build-file-load/03b-code-review-verify-round5.json
.ai/reviews/build-file-load/03b-code-review-verify.json
.ai/reviews/build-file-load/04-findings-disposition.md
.ai/reviews/build-file-load/05-postfix-doctests-report.txt
.ai/reviews/build-file-load/06-gate-doctests.txt
.ai/reviews/build-file-load/06-gate-uitest.txt
.ai/reviews/build-file-load/07-roles-report.txt
.ai/reviews/build-file-load/08-code-review-full-2026-12-13.json
.ai/reviews/build-file-load/09-gate-doctests.txt
.ai/reviews/build-file-load/09-gate-uitest.txt
.ai/reviews/build-file-load/10-roles-report.txt
.ai/reviews/build-file-load/11-gate-doctests.txt
.ai/reviews/build-file-load/11-gate-uitest.txt
.ai/reviews/build-file-load/12-roles-report.txt
.ai/reviews/build-file-load/13-supplier-offer.txt
.ai/reviews/build-file-load/14-roles-ruk.txt
docs/ARCHITECTURE.md
docs/plans/build-file-load.md
docs/TECHDEBT.md
docs/TESTING.md
docs/testing/doc-scenarios.md
docs/TESTS.xlsx
scripts/smoke-floor.txt
scripts/uitest.sh
src/cf/src/CommonModules/ЗагрузкаИзФайла/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/ЗагрузкаИзФайла/Forms/Форма/Form.form
src/cf/src/DataProcessors/ЗагрузкаИзФайла/Forms/Форма/Module.bsl
src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
src/cf/src/Documents/СписаниеТоваров/Forms/ФормаДокумента/Form.form
src/cf/src/Documents/НалоговаяНакладная/Forms/ФормаДокумента/Form.form
src/cf/src/Documents/ОприходованиеТоваров/Forms/ФормаДокумента/Form.form
src/cf/src/Documents/УстановкаЦенНоменклатуры/Forms/ФормаДокумента/Form.form
src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаДокумента/Form.form
src/cf/src/Documents/УстановкаЦенНоменклатурыВручную/Forms/ФормаДокумента/Form.form
src/cf/src/Documents/ЗаказПоставщику/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/НалоговаяНакладная/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/ОприходованиеТоваров/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/ПредложениеПоставщика/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/РеализацияТоваровУслуг/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/УстановкаЦенНоменклатуры/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/УстановкаЦенНоменклатурыВручную/Forms/ФормаДокумента/Module.bsl
tests/ui/_par-roles.txt
tests/ui/_par-ui.txt
tests/ui/_par-ui3.txt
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
2026-12-14T09:25:17.001+03:00  INFO 28392 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/916 (0:00:00 / ?) Analyzing files...   2% [                        ]  19/916 (0:00:01 / 0:00:47) Analyzing files...  12% [===                     ] 119/916 (0:00:02 / 0:00:13) Analyzing files...  30% [=======                 ] 277/916 (0:00:03 / 0:00:06) Analyzing files...  43% [==========              ] 402/916 (0:00:04 / 0:00:05) Analyzing files...  52% [============            ] 482/916 (0:00:06 / 0:00:05) Analyzing files...  62% [==============          ] 569/916 (0:00:07 / 0:00:04) Analyzing files...  78% [==================      ] 718/916 (0:00:08 / 0:00:02) Analyzing files...  86% [====================    ] 794/916 (0:00:09 / 0:00:01) Analyzing files...  99% [======================= ] 910/916 (0:00:10 / 0:00:00) Analyzing files... 100% [========================] 916/916 (0:00:10 / 0:00:00) Analyzing files... 100% [========================] 916/916 (0:00:10 / 0:00:00) 
2026-12-14T09:25:31.162+03:00  INFO 28392 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/.claude/worktrees/agent-af71e4e178a8eb93a/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/.claude/worktrees/agent-af71e4e178a8eb93a/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-12-07 00:55:01 (сжатая копия из git); изменённых модулей: 12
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
Колонки без шрифта шапки: 0 (в формах 0); с titleFont: 2808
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
Языков: 4, пунктов изменений: 36
Описание изменений: /Users/ivan-gurkin/Dev/maERP/.claude/worktrees/agent-af71e4e178a8eb93a/build/changelog-2.0.19.13.json
версия 2.0.19.13: ru=9, fr=9, en=9, es=9
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS cfc7930ac7a91fa0dd4c26c4b1020843d3141155 2.0.19.13 2026-12-13T18:19:22
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/build-file-load-acceptance.md
```
Приёмка закрыта: критериев 20, однотипных объектов 35
```
**PASS**
### карта архитектуры актуальна: scripts/archmap.py --check (обновить: python3 scripts/archmap.py)
```
archmap: docs/ARCHITECTURE.md актуален
```
**PASS**
### неслитые ветки с правками конфигурации: scripts/branchcheck.sh
```
Сверка веток: неслитых правок конфигурации нет (проверено веток: 22)
```
**PASS**

## Git hygiene

### git status
```
 M docs/ARCHITECTURE.md
 M docs/TECHDEBT.md
 M docs/TESTING.md
 M docs/TESTS.xlsx
 M docs/testing/doc-scenarios.md
 M scripts/smoke-floor.txt
 M scripts/uitest.sh
 M src/cf/src/CommonModules/ЗагрузкаИзФайла/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/ЗагрузкаИзФайла/Forms/Форма/Form.form
 M src/cf/src/DataProcessors/ЗагрузкаИзФайла/Forms/Форма/Module.bsl
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M src/cf/src/Documents/ЗаказПоставщику/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/НалоговаяНакладная/Forms/ФормаДокумента/Form.form
 M src/cf/src/Documents/НалоговаяНакладная/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаДокумента/Form.form
 M src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/ОприходованиеТоваров/Forms/ФормаДокумента/Form.form
 M src/cf/src/Documents/ОприходованиеТоваров/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаДокумента/Form.form
 M src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/ПредложениеПоставщика/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/РеализацияТоваровУслуг/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/СписаниеТоваров/Forms/ФормаДокумента/Form.form
 M src/cf/src/Documents/СписаниеТоваров/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/УстановкаЦенНоменклатуры/Forms/ФормаДокумента/Form.form
 M src/cf/src/Documents/УстановкаЦенНоменклатуры/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/УстановкаЦенНоменклатурыВручную/Forms/ФормаДокумента/Form.form
 M tests/ui/core.bsl
 M tests/ui/role-scenarios.txt
 M tests/ui/scenarios.txt
?? .ai/reports/build-file-load-acceptance.md
?? .ai/reports/build-file-load-final-check.md
?? .ai/reports/build-file-load.md
?? .ai/reviews/build-file-load/
?? docs/plans/build-file-load.md
?? src/cf/src/Documents/УстановкаЦенНоменклатурыВручную/Forms/ФормаДокумента/Module.bsl
?? tests/ui/_par-roles.txt
?? tests/ui/_par-ui.txt
?? tests/ui/_par-ui3.txt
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
2.0.19.11 → 2.0.19.13

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
