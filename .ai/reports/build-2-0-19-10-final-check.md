# Final check — build-2-0-19-10
_20261211T113856Z_


## Scope

```
.ai/reports/build-2-0-19-10-acceptance.md
.ai/reports/build-2-0-19-10-final-check.md
.ai/reports/build-cash-threshold-fallback-acceptance.md
.ai/reports/build-reports-no-autogenerate-acceptance.md
.ai/reports/build-retail-needs-cash-acceptance.md
.ai/reviews/build-2-0-19-10/03-code-review-full-r2.json
.ai/reviews/build-2-0-19-10/03-code-review.json
.ai/reviews/build-2-0-19-10/03b-code-review-verify-round2.json
.ai/reviews/build-2-0-19-10/03b-code-review-verify-round3.json
.ai/reviews/build-2-0-19-10/03b-code-review-verify-round4.json
.ai/reviews/build-2-0-19-10/03b-code-review-verify-round5.json
.ai/reviews/build-2-0-19-10/03b-code-review-verify-round6.json
.ai/reviews/build-2-0-19-10/03b-code-review-verify.json
.ai/reviews/build-2-0-19-10/03c-verify-note.md
.ai/reviews/build-2-0-19-10/04-database-review.json
.ai/reviews/help/03-code-review.json
docs/ARCHITECTURE.md
docs/DEPLOY.md
docs/kb/release-2.0.19/07-numerotation-listes-stock-quantite.kb.json
docs/plans/order-payment-state.md
docs/RELEASE.md
docs/RELEASING.md
docs/ROADMAP.md
docs/TECHDEBT.md
docs/TESTING.md
docs/testing/doc-scenarios.md
docs/TESTS.xlsx
scripts/dist-build.sh
scripts/ib-sync.sh
scripts/smoke-floor.txt
scripts/uitest.sh
src/cf/src/CommonModules/НумерацияДокументов/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/АРМЗакупки/Forms/Форма/Form.form
src/cf/src/DataProcessors/АРМЗакупки/ManagerModule.bsl
src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
src/cf/src/Documents/АктРазбора/Forms/ФормаСписка/Form.form
src/cf/src/Documents/УценкаТоваров/Forms/ФормаСписка/Form.form
src/cf/src/Documents/ПриходныйОрдер/Forms/ФормаСписка/Form.form
src/cf/src/Documents/ВыпускПродукции/Forms/ФормаСписка/Form.form
src/cf/src/Documents/ВозвратПоставщику/Forms/ФормаСписка/Form.form
src/cf/src/Documents/НалоговаяНакладная/Forms/ФормаВыбора/Form.form
src/cf/src/Documents/ВозвратОтПокупателя/Forms/ФормаВыбора/Form.form
src/cf/src/Documents/ОприходованиеТоваров/Forms/ФормаСписка/Form.form
src/cf/src/Documents/РеализацияТоваровУслуг/Forms/ФормаВыбора/Form.form
src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаВыбора/Form.form
src/cf/src/Documents/ПоступлениеИзПереработки/Forms/ФормаСписка/Form.form
src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаВыбора/Form.form
src/cf/src/Documents/ВозвратПоставщикуНалоговый/Forms/ФормаСписка/Form.form
src/cf/src/Documents/ВозвратОтПокупателяНалоговый/Forms/ФормаВыбора/Form.form
src/cf/src/Documents/РеализацияТоваровУслуг/Forms/ФормаВыбораРозница/Form.form
src/cf/src/Documents/НалоговаяНакладная/Forms/ФормаСпискаМобильныйКлиент/Form.form
src/cf/src/Documents/РеализацияТоваровУслуг/Forms/ФормаСпискаМобильныйКлиент/Form.form
src/cf/src/Documents/СписаниеТоваров/ManagerModule.bsl
src/cf/src/Documents/РеализацияТоваровУслуг/ManagerModule.bsl
src/cf/src/Documents/ОприходованиеТоваров/ObjectModule.bsl
src/cf/src/Documents/ПоступлениеТоваровУслуг/ObjectModule.bsl
src/cf/src/InformationRegisters/ЦеныНоменклатурыПоставщиков/ManagerModule.bsl
src/cf/src/Reports/ABCАнализПродаж/Templates/ОсновнаяСхемаКомпоновкиДанных/Template.dcs
tests/ui/_one.txt
tests/ui/columns-last.txt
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
2026-12-11T14:39:09.441+03:00  INFO 43605 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/915 (0:00:00 / ?) Analyzing files...   0% [                        ]   9/915 (0:00:01 / 0:01:42) Analyzing files...  11% [==                      ] 109/915 (0:00:02 / 0:00:14) Analyzing files...  24% [=====                   ] 225/915 (0:00:03 / 0:00:09) Analyzing files...  38% [=========               ] 350/915 (0:00:04 / 0:00:06) Analyzing files...  54% [=============           ] 497/915 (0:00:05 / 0:00:04) Analyzing files...  57% [=============           ] 530/915 (0:00:06 / 0:00:04) Analyzing files...  58% [==============          ] 539/915 (0:00:07 / 0:00:04) Analyzing files...  66% [================        ] 611/915 (0:00:08 / 0:00:03) Analyzing files...  68% [================        ] 624/915 (0:00:10 / 0:00:04) Analyzing files...  70% [================        ] 641/915 (0:00:11 / 0:00:04) Analyzing files...  72% [=================       ] 666/915 (0:00:12 / 0:00:04) Analyzing files...  76% [==================      ] 701/915 (0:00:13 / 0:00:03) Analyzing files...  77% [==================      ] 712/915 (0:00:14 / 0:00:03) Analyzing files...  80% [===================     ] 736/915 (0:00:15 / 0:00:03) Analyzing files...  80% [===================     ] 738/915 (0:00:16 / 0:00:03) Analyzing files...  86% [====================    ] 792/915 (0:00:17 / 0:00:02) Analyzing files...  94% [======================  ] 863/915 (0:00:18 / 0:00:01) Analyzing files...  96% [======================= ] 883/915 (0:00:19 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:19 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:19 / 0:00:00) 
2026-12-11T14:39:33.617+03:00  INFO 43605 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-12-07 00:55:01; изменённых модулей: 8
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
Языков: 4, пунктов изменений: 16
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.19.10.json
версия 2.0.19.10: ru=4, fr=4, en=4, es=4
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS 27cb6274b7ec5b123030bb90815de4133750d82c 2.0.19.10 2026-12-11T11:38:42
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/build-2-0-19-10-acceptance.md
```
Приёмка закрыта: критериев 15, однотипных объектов 38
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
 M docs/RELEASE.md
 M docs/RELEASING.md
 M docs/ROADMAP.md
 M docs/TECHDEBT.md
 M docs/TESTING.md
 M docs/TESTS.xlsx
 M docs/testing/doc-scenarios.md
 M scripts/dist-build.sh
 M scripts/ib-sync.sh
 M scripts/smoke-floor.txt
 M scripts/uitest.sh
 M src/cf/src/CommonModules/НумерацияДокументов/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/АРМЗакупки/Forms/Форма/Form.form
 M src/cf/src/DataProcessors/АРМЗакупки/ManagerModule.bsl
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M src/cf/src/Documents/АктРазбора/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ВозвратОтПокупателя/Forms/ФормаВыбора/Form.form
 M src/cf/src/Documents/ВозвратОтПокупателя/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ВозвратОтПокупателяНалоговый/Forms/ФормаВыбора/Form.form
 M src/cf/src/Documents/ВозвратОтПокупателяНалоговый/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ВозвратПоставщику/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ВозвратПоставщикуНалоговый/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ВыпускПродукции/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/НалоговаяНакладная/Forms/ФормаВыбора/Form.form
 M src/cf/src/Documents/НалоговаяНакладная/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/НалоговаяНакладная/Forms/ФормаСпискаМобильныйКлиент/Form.form
 M src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаВыбора/Form.form
 M src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ОприходованиеТоваров/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ОприходованиеТоваров/ObjectModule.bsl
 M src/cf/src/Documents/ПередачаВПереработку/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ПересортицаТоваров/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ПересчётТоваров/Forms/ФормаВыбора/Form.form
 M src/cf/src/Documents/ПересчётТоваров/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ПоступлениеИзПереработки/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаВыбора/Form.form
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/ObjectModule.bsl
 M src/cf/src/Documents/ПотребностьТорговойТочки/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ПриходныйОрдер/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/РасходныйОрдер/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/РеализацияТоваровУслуг/Forms/ФормаВыбора/Form.form
 M src/cf/src/Documents/РеализацияТоваровУслуг/Forms/ФормаВыбораРозница/Form.form
 M src/cf/src/Documents/РеализацияТоваровУслуг/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/РеализацияТоваровУслуг/Forms/ФормаСпискаМобильныйКлиент/Form.form
 M src/cf/src/Documents/РеализацияТоваровУслуг/ManagerModule.bsl
 M src/cf/src/Documents/СписаниеТоваров/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/СписаниеТоваров/ManagerModule.bsl
 M src/cf/src/Documents/ТребованиеНакладная/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/УценкаТоваров/Forms/ФормаСписка/Form.form
 M src/cf/src/InformationRegisters/ЦеныНоменклатурыПоставщиков/ManagerModule.bsl
 M src/cf/src/Reports/ABCАнализПродаж/Templates/ОсновнаяСхемаКомпоновкиДанных/Template.dcs
 M tests/ui/core.bsl
 M tests/ui/role-scenarios.txt
 M tests/ui/scenarios.txt
?? .ai/reports/build-2-0-19-10-acceptance.md
?? .ai/reports/build-2-0-19-10-final-check.md
?? .ai/reports/build-cash-threshold-fallback-acceptance.md
?? .ai/reports/build-reports-no-autogenerate-acceptance.md
?? .ai/reports/build-retail-needs-cash-acceptance.md
?? .ai/reviews/build-2-0-19-10/
?? .ai/reviews/help/
?? docs/kb/release-2.0.19/07-numerotation-listes-stock-quantite.kb.json
?? docs/plans/order-payment-state.md
?? tests/ui/_one.txt
?? tests/ui/columns-last.txt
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
+	// BSLLS:MagicNumber-off - ставка НДС сценария.
+	// BSLLS:MagicNumber-on
```
Каждое подавление — осознанное: проверь, что оно не прячет настоящую ошибку.

### Версия конфигурации
2.0.19.9 → 2.0.19.10

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
