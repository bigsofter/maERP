# Final check — build-file-load
_20261215T025105Z_


## Scope

```
.ai/reports/build-file-load-acceptance.md
.ai/reports/build-file-load-final-check.md
.ai/reports/build-file-load.md
.ai/reports/build-reports-no-autogenerate-acceptance.md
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
.ai/reviews/build-file-load/15-merge-gate.txt
.ai/reviews/help/03-code-review.json
docs/ARCHITECTURE.md
docs/DEPLOY.md
docs/kb/release-2.0.19/09-chargement-fichier-excel.kb.json
docs/plans/build-file-load.md
docs/plans/order-payment-state.md
docs/ROADMAP.md
docs/TECHDEBT.md
docs/TESTING.md
docs/testing/doc-scenarios.md
docs/TESTS.xlsx
scripts/branchcheck-known.txt
scripts/roles-run.sh
scripts/smoke-floor.txt
scripts/srchash.sh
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
2026-12-15T05:51:18.283+03:00  INFO 97395 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/916 (0:00:00 / ?) Analyzing files...   1% [                        ]  17/916 (0:00:01 / 0:00:53) Analyzing files...   9% [==                      ]  86/916 (0:00:02 / 0:00:19) Analyzing files...  19% [====                    ] 177/916 (0:00:03 / 0:00:12) Analyzing files...  28% [======                  ] 265/916 (0:00:04 / 0:00:09) Analyzing files...  40% [=========               ] 373/916 (0:00:05 / 0:00:07) Analyzing files...  45% [==========              ] 416/916 (0:00:06 / 0:00:07) Analyzing files...  50% [============            ] 459/916 (0:00:09 / 0:00:08) Analyzing files...  53% [============            ] 487/916 (0:00:10 / 0:00:08) Analyzing files...  58% [=============           ] 532/916 (0:00:11 / 0:00:07) Analyzing files...  69% [================        ] 635/916 (0:00:12 / 0:00:05) Analyzing files...  75% [==================      ] 693/916 (0:00:13 / 0:00:04) Analyzing files...  84% [====================    ] 770/916 (0:00:14 / 0:00:02) Analyzing files...  87% [====================    ] 800/916 (0:00:15 / 0:00:02) Analyzing files...  93% [======================  ] 858/916 (0:00:16 / 0:00:01) Analyzing files...  98% [======================= ] 903/916 (0:00:17 / 0:00:00) Analyzing files... 100% [========================] 916/916 (0:00:18 / 0:00:00) Analyzing files... 100% [========================] 916/916 (0:00:18 / 0:00:00) 
2026-12-15T05:51:45.570+03:00  INFO 97395 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-12-07 00:55:01; изменённых модулей: 12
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
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.19.13.json
версия 2.0.19.13: ru=9, fr=9, en=9, es=9
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS d16eae3faf7c154194a2562644144174f970e407 2.0.19.13 2026-12-15T02:50:13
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
НЕ СЛИТО: worktree-agent-af71e4e178a8eb93a (ff2ed43)
    ff2ed43 2026-12-14 Сборка 2.0.19.13: загрузка из файла без файлов на сервере, в установку цен (и вручную), складские документы, шаблон (тикеты 2607166
Сверка веток: в HEAD не входят правки конфигурации из веток - 1 (проверено веток: 22).
Слить, удалить ветку или записать вершину в scripts/branchcheck-known.txt с причиной.
```
**FAIL**

## Git hygiene

### git status
```
AM .ai/reports/build-file-load-acceptance.md
AM .ai/reports/build-file-load-final-check.md
A  .ai/reports/build-file-load.md
 M .ai/reports/build-reports-no-autogenerate-acceptance.md
A  .ai/reviews/build-file-load/00-prefix-doctests-report.txt
A  .ai/reviews/build-file-load/02-plan-review-round1.json
A  .ai/reviews/build-file-load/02-plan-review-round2.json
A  .ai/reviews/build-file-load/02-plan-review.json
A  .ai/reviews/build-file-load/03-code-review-round1.json
A  .ai/reviews/build-file-load/03-code-review.json
A  .ai/reviews/build-file-load/03b-code-review-verify-round1.json
A  .ai/reviews/build-file-load/03b-code-review-verify-round2.json
A  .ai/reviews/build-file-load/03b-code-review-verify-round3.json
A  .ai/reviews/build-file-load/03b-code-review-verify-round4.json
A  .ai/reviews/build-file-load/03b-code-review-verify-round5.json
A  .ai/reviews/build-file-load/03b-code-review-verify.json
A  .ai/reviews/build-file-load/04-findings-disposition.md
A  .ai/reviews/build-file-load/05-postfix-doctests-report.txt
A  .ai/reviews/build-file-load/06-gate-doctests.txt
A  .ai/reviews/build-file-load/06-gate-uitest.txt
A  .ai/reviews/build-file-load/07-roles-report.txt
A  .ai/reviews/build-file-load/08-code-review-full-2026-12-13.json
A  .ai/reviews/build-file-load/09-gate-doctests.txt
A  .ai/reviews/build-file-load/09-gate-uitest.txt
A  .ai/reviews/build-file-load/10-roles-report.txt
A  .ai/reviews/build-file-load/11-gate-doctests.txt
A  .ai/reviews/build-file-load/11-gate-uitest.txt
A  .ai/reviews/build-file-load/12-roles-report.txt
A  .ai/reviews/build-file-load/13-supplier-offer.txt
A  .ai/reviews/build-file-load/14-roles-ruk.txt
M  docs/ARCHITECTURE.md
 M docs/DEPLOY.md
 M docs/ROADMAP.md
M  docs/TECHDEBT.md
M  docs/TESTING.md
M  docs/TESTS.xlsx
A  docs/plans/build-file-load.md
M  docs/testing/doc-scenarios.md
M  scripts/branchcheck-known.txt
M  scripts/roles-run.sh
MM scripts/smoke-floor.txt
M  scripts/srchash.sh
M  scripts/uitest.sh
M  src/cf/src/CommonModules/ЗагрузкаИзФайла/Module.bsl
M  src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
M  src/cf/src/Configuration/Configuration.mdo
M  src/cf/src/DataProcessors/ЗагрузкаИзФайла/Forms/Форма/Form.form
M  src/cf/src/DataProcessors/ЗагрузкаИзФайла/Forms/Форма/Module.bsl
M  src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
M  src/cf/src/Documents/ЗаказПоставщику/Forms/ФормаДокумента/Module.bsl
M  src/cf/src/Documents/НалоговаяНакладная/Forms/ФормаДокумента/Form.form
M  src/cf/src/Documents/НалоговаяНакладная/Forms/ФормаДокумента/Module.bsl
M  src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаДокумента/Form.form
M  src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаДокумента/Module.bsl
M  src/cf/src/Documents/ОприходованиеТоваров/Forms/ФормаДокумента/Form.form
M  src/cf/src/Documents/ОприходованиеТоваров/Forms/ФормаДокумента/Module.bsl
M  src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаДокумента/Form.form
M  src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаДокумента/Module.bsl
M  src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаДокумента/Module.bsl
M  src/cf/src/Documents/ПредложениеПоставщика/Forms/ФормаДокумента/Module.bsl
M  src/cf/src/Documents/РеализацияТоваровУслуг/Forms/ФормаДокумента/Module.bsl
M  src/cf/src/Documents/СписаниеТоваров/Forms/ФормаДокумента/Form.form
M  src/cf/src/Documents/СписаниеТоваров/Forms/ФормаДокумента/Module.bsl
M  src/cf/src/Documents/УстановкаЦенНоменклатуры/Forms/ФормаДокумента/Form.form
M  src/cf/src/Documents/УстановкаЦенНоменклатуры/Forms/ФормаДокумента/Module.bsl
M  src/cf/src/Documents/УстановкаЦенНоменклатурыВручную/Forms/ФормаДокумента/Form.form
A  src/cf/src/Documents/УстановкаЦенНоменклатурыВручную/Forms/ФормаДокумента/Module.bsl
M  tests/ui/core.bsl
M  tests/ui/role-scenarios.txt
M  tests/ui/scenarios.txt
?? .ai/reviews/build-file-load/15-merge-gate.txt
?? .ai/reviews/help/
?? docs/kb/release-2.0.19/09-chargement-fichier-excel.kb.json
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
2.0.19.12 → 2.0.19.13

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 13, FAIL: 1)

Провалились:
  - неслитые ветки с правками конфигурации: scripts/branchcheck.sh

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**FAILURES ABOVE** — do not report the task done until resolved.

---

## После коммита слияния 0309252 (2026-12-15)

Прогон выше шёл на незакоммиченном слиянии (полный состав диффа: 14 гейтов, 13 PASS). Единственный FAIL — `scripts/branchcheck.sh`: ветка `worktree-agent-af71e4e178a8eb93a` ещё не входила в HEAD. После коммита слияния:

```
Сверка веток: неслитых правок конфигурации нет (проверено веток: 22)
```

Повторный `ai-final-check build-file-load` на закоммиченном дереве (состав диффа — только незакоммиченные файлы, гейтов 4):

## Gates run

Запущено гейтов: 4 (PASS: 4, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - уровень 0 (BSL LS) — в диффе нет модулей src/cf/**.bsl
  - уровень 0.5 (refcheck) — в диффе нет src/cf/** и scripts/refcheck*
  - уровень 0.7 (listcheck) — в диффе нет src/cf/** и scripts/listcheck*
  - уровень 0.8 (queryfields) — в диффе нет src/cf/** и scripts/queryfields*
  - уровень 0.85 (navcheck) — в диффе нет src/cf/** и scripts/navcheck*
  - уровень 0.9 (colfont) — в диффе нет src/cf/** и scripts/colfont*
  - уровень 0.93 (reportstyle) — в диффе нет src/cf/** и scripts/reportstyle*
  - уровень 0.95 (menucheck) — в диффе нет src/cf/** и scripts/menucheck*
  - секция ОписаниеИзменений — в диффе нет src/cf/**

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
