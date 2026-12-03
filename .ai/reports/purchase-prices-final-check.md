# Final check — purchase-prices
_20261129T135115Z_


## Scope

```
.ai/reports/purchase-prices-acceptance.md
.ai/reports/purchase-prices-final-check.md
.ai/reviews/purchase-prices/03-code-review.json
.ai/reviews/purchase-prices/03b-code-review-verify.json
.ai/reviews/purchase-prices/03b-code-review-verify.round1.json
.ai/reviews/purchase-prices/03b-code-review-verify.round2.json
docs/ARCHITECTURE.md
docs/plans/order-payment-state.md
docs/TECHDEBT.md
scripts/smoke-floor.txt
src/cf/src/Catalogs/Контрагенты/Контрагенты.mdo
src/cf/src/Catalogs/Контрагенты/Forms/ФормаЭлемента/Form.form
src/cf/src/Catalogs/ВидыЦен/ObjectModule.bsl
src/cf/src/CommonModules/ЗагрузкаИзФайла/Module.bsl
src/cf/src/CommonModules/РаботаСДокументами/Module.bsl
src/cf/src/CommonModules/ОбщегоНазначенияВызовСервера/Module.bsl
src/cf/src/CommonModules/ОбновлениеПрограммыОбработчики/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
src/cf/src/Documents/ПоступлениеТоваровУслуг/ПоступлениеТоваровУслуг.mdo
src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаДокумента/Form.form
src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/КоммерческоеПредложение/ManagerModule.bsl
src/cf/src/Documents/ПоступлениеТоваровУслуг/ObjectModule.bsl
src/cf/src/InformationRegisters/ЦеныНоменклатуры/ManagerModule.bsl
tests/ui/core.bsl
tests/ui/scenarios.txt
```

## Gates

### уровень 0: scripts/lint.sh (BSL LS)
```
line 1:0 token recognition error at: '﻿'
line 1:0 token recognition error at: '﻿'
2026-11-29T14:51:23.939+01:00  INFO 86497 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/911 (0:00:00 / ?) Analyzing files...   2% [                        ]  26/911 (0:00:01 / 0:00:34) Analyzing files...  11% [==                      ] 103/911 (0:00:02 / 0:00:15) Analyzing files...  20% [====                    ] 188/911 (0:00:03 / 0:00:11) Analyzing files...  29% [=======                 ] 269/911 (0:00:04 / 0:00:09) Analyzing files...  35% [========                ] 320/911 (0:00:05 / 0:00:09) Analyzing files...  48% [===========             ] 442/911 (0:00:06 / 0:00:06) Analyzing files...  62% [===============         ] 571/911 (0:00:07 / 0:00:04) Analyzing files...  80% [===================     ] 735/911 (0:00:08 / 0:00:01) Analyzing files... 100% [========================] 911/911 (0:00:08 / 0:00:00) Analyzing files... 100% [========================] 911/911 (0:00:08 / 0:00:00) 
2026-11-29T14:51:36.254+01:00  INFO 86497 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-10-18 20:37:12; изменённых модулей: 10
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
Языков: 4, пунктов изменений: 20
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.18.11.json
версия 2.0.18.11: ru=5, fr=5, en=5, es=5
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS 347898caf46f979ca0a3ab811341bd20c19a84ac 2.0.18.11 2026-11-29T13:51:00 выборочно: интерфейс 59 из 68
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/purchase-prices-acceptance.md
```
Приёмка закрыта: критериев 18, однотипных объектов 15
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
 M src/cf/src/Catalogs/ВидыЦен/ObjectModule.bsl
 M src/cf/src/Catalogs/Контрагенты/Forms/ФормаЭлемента/Form.form
 M src/cf/src/Catalogs/Контрагенты/Контрагенты.mdo
 M src/cf/src/CommonModules/ЗагрузкаИзФайла/Module.bsl
 M src/cf/src/CommonModules/ОбновлениеПрограммыОбработчики/Module.bsl
 M src/cf/src/CommonModules/ОбщегоНазначенияВызовСервера/Module.bsl
 M src/cf/src/CommonModules/РаботаСДокументами/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M src/cf/src/Documents/КоммерческоеПредложение/ManagerModule.bsl
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаДокумента/Form.form
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/ManagerModule.bsl
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/ObjectModule.bsl
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/ПоступлениеТоваровУслуг.mdo
 M src/cf/src/InformationRegisters/ЦеныНоменклатуры/ManagerModule.bsl
 M tests/ui/core.bsl
 M tests/ui/scenarios.txt
?? .ai/reports/purchase-prices-acceptance.md
?? .ai/reports/purchase-prices-final-check.md
?? .ai/reviews/purchase-prices/03-code-review.json
?? .ai/reviews/purchase-prices/03b-code-review-verify.json
?? .ai/reviews/purchase-prices/03b-code-review-verify.round1.json
?? .ai/reviews/purchase-prices/03b-code-review-verify.round2.json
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
+// BSLLS:SetPrivilegedMode-off
+// BSLLS:SetPrivilegedMode-on
+// BSLLS:MagicNumber-off - количества и цены сценариев закупочных цен - данные примеров.
+// BSLLS:MagicNumber-on
+	// BSLLS:QueryNestedFieldsByDot-off
+	// BSLLS:QueryNestedFieldsByDot-on
```
Каждое подавление — осознанное: проверь, что оно не прячет настоящую ошибку.

### Версия конфигурации
2.0.18.10 → 2.0.18.11

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
