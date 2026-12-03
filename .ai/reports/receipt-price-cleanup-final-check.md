# Final check — receipt-price-cleanup
_20261130T162938Z_


## Scope

```
.ai/reports/receipt-price-cleanup-acceptance.md
.ai/reports/receipt-price-cleanup-final-check.md
.ai/reviews/receipt-price-cleanup/02-plan-review.json
.ai/reviews/receipt-price-cleanup/02-plan-review.round1.json
.ai/reviews/receipt-price-cleanup/03-code-review.before-rename.json
.ai/reviews/receipt-price-cleanup/03-code-review.json
.ai/reviews/receipt-price-cleanup/03-code-review.round1.json
.ai/reviews/receipt-price-cleanup/03b-code-review-verify.json
.ai/reviews/receipt-price-cleanup/03b-code-review-verify.round1.json
CLAUDE.md
docs/ARCHITECTURE.md
docs/plans/receipt-price-cleanup.md
docs/TECHDEBT.md
scripts/smoke-floor.txt
scripts/titlecheck-baseline.txt
src/cf/src/CommonModules/ЗагрузкаИзФайла/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/Constants/удалить_ВыводитьВЗакупкеТипЦен/удалить_ВыводитьВЗакупкеТипЦен.mdo
src/cf/src/DataProcessors/НастройкиПрограммы/Forms/Закупки/Form.form
src/cf/src/DataProcessors/ПечатьЭтикеток/Forms/Форма/Module.bsl
src/cf/src/DataProcessors/ПечатьЭтикеток/ManagerModule.bsl
src/cf/src/DataProcessors/АРМПроизводство/ManagerModule.bsl
src/cf/src/Documents/ПоступлениеТоваровУслуг/ПоступлениеТоваровУслуг.mdo
src/cf/src/Documents/НалоговаяНакладнаяПокупка/НалоговаяНакладнаяПокупка.mdo
src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаСписка/Form.form
src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаСписка/Form.form
src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаДокумента/Form.form
src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаДокумента/Form.form
src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/ПоступлениеТоваровУслуг/ObjectModule.bsl
src/cf/src/Documents/УстановкаЦенНоменклатуры/ObjectModule.bsl
src/cf/src/Documents/НалоговаяНакладнаяПокупка/ObjectModule.bsl
src/cf/src/InformationRegisters/ЦеныНоменклатуры/ManagerModule.bsl
src/cf/src/Roles/Клиент/Rights.rights
src/cf/src/Roles/Казначей/Rights.rights
src/cf/src/Roles/Кладовщик/Rights.rights
src/cf/src/Roles/ЛичныйКабинет/Rights.rights
src/cf/src/Roles/ПросмотрОтчетов/Rights.rights
src/cf/src/Roles/МенеджерПоЗакупкам/Rights.rights
src/cf/src/Roles/БухгалтерПоЗарплате/Rights.rights
src/cf/src/Roles/ОператорПроизводства/Rights.rights
src/cf/src/Roles/ОбменМобильнаяДоставка/Rights.rights
src/cf/src/Roles/РедактированиеКонтрагентов/Rights.rights
src/cf/src/Roles/РедактированиеТабеляУчетаРабочегоВремени/Rights.rights
src/cf/src/Roles/ECommerce/Rights.rights
src/cf/src/Roles/MobileClient/Rights.rights
src/cf/src/Roles/PDV/Rights.rights
tests/ui/scenarios.txt
```

## Gates

### уровень 0: scripts/lint.sh (BSL LS)
```
line 1:0 token recognition error at: '﻿'
line 1:0 token recognition error at: '﻿'
2026-11-30T17:29:46.011+01:00  INFO 45357 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/914 (0:00:00 / ?) Analyzing files...   0% [                        ]   9/914 (0:00:01 / 0:01:40) Analyzing files...   5% [=                       ]  49/914 (0:00:02 / 0:00:35) Analyzing files...   6% [=                       ]  63/914 (0:00:03 / 0:00:40) Analyzing files...   9% [==                      ]  88/914 (0:00:04 / 0:00:37) Analyzing files...  15% [===                     ] 139/914 (0:00:05 / 0:00:27) Analyzing files...  26% [======                  ] 244/914 (0:00:06 / 0:00:16) Analyzing files...  38% [=========               ] 354/914 (0:00:07 / 0:00:11) Analyzing files...  53% [============            ] 491/914 (0:00:08 / 0:00:06) Analyzing files...  75% [==================      ] 689/914 (0:00:09 / 0:00:02) Analyzing files... 100% [========================] 914/914 (0:00:10 / 0:00:00) Analyzing files... 100% [========================] 914/914 (0:00:10 / 0:00:00) 
2026-11-30T17:29:59.770+01:00  INFO 45357 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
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
Языков: 4, пунктов изменений: 8
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.18.15.json
версия 2.0.18.15: ru=2, fr=2, en=2, es=2
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS 69a6b1b8addfdc9556bf0859d08c3784d143adbb 2.0.18.15 2026-11-30T16:29:36 выборочно: интерфейс 51 из 72
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/receipt-price-cleanup-acceptance.md
```
Приёмка закрыта: критериев 18, однотипных объектов 18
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
 M CLAUDE.md
 M docs/ARCHITECTURE.md
 M docs/TECHDEBT.md
 M scripts/smoke-floor.txt
 M scripts/titlecheck-baseline.txt
 M src/cf/src/CommonModules/ЗагрузкаИзФайла/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
R  src/cf/src/Constants/ВыводитьВЗакупкеТипЦен/ВыводитьВЗакупкеТипЦен.mdo -> src/cf/src/Constants/удалить_ВыводитьВЗакупкеТипЦен/удалить_ВыводитьВЗакупкеТипЦен.mdo
 M src/cf/src/DataProcessors/АРМПроизводство/ManagerModule.bsl
 M src/cf/src/DataProcessors/НастройкиПрограммы/Forms/Закупки/Form.form
 M src/cf/src/DataProcessors/ПечатьЭтикеток/Forms/Форма/Module.bsl
 M src/cf/src/DataProcessors/ПечатьЭтикеток/ManagerModule.bsl
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаДокумента/Form.form
 M src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/НалоговаяНакладнаяПокупка/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/НалоговаяНакладнаяПокупка/ObjectModule.bsl
 M src/cf/src/Documents/НалоговаяНакладнаяПокупка/НалоговаяНакладнаяПокупка.mdo
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаДокумента/Form.form
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/ObjectModule.bsl
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/ПоступлениеТоваровУслуг.mdo
 M src/cf/src/Documents/УстановкаЦенНоменклатуры/ObjectModule.bsl
 M src/cf/src/InformationRegisters/ЦеныНоменклатуры/ManagerModule.bsl
 M src/cf/src/Roles/ECommerce/Rights.rights
 M src/cf/src/Roles/MobileClient/Rights.rights
 M src/cf/src/Roles/PDV/Rights.rights
 M src/cf/src/Roles/БухгалтерПоЗарплате/Rights.rights
 M src/cf/src/Roles/Казначей/Rights.rights
 M src/cf/src/Roles/Кладовщик/Rights.rights
 M src/cf/src/Roles/Клиент/Rights.rights
 M src/cf/src/Roles/ЛичныйКабинет/Rights.rights
 M src/cf/src/Roles/Логист/Rights.rights
 M src/cf/src/Roles/МенеджерПоЗакупкам/Rights.rights
 M src/cf/src/Roles/МенеджерПоПродажам/Rights.rights
 M src/cf/src/Roles/ОбменМобильнаяДоставка/Rights.rights
 M src/cf/src/Roles/Оператор/Rights.rights
 M src/cf/src/Roles/ОператорПроизводства/Rights.rights
 M src/cf/src/Roles/ПросмотрОтчетов/Rights.rights
 M src/cf/src/Roles/РедактированиеКонтрагентов/Rights.rights
 M src/cf/src/Roles/РедактированиеНоменклатуры/Rights.rights
 M src/cf/src/Roles/РедактированиеТабеляУчетаРабочегоВремени/Rights.rights
 M tests/ui/scenarios.txt
?? .ai/reports/receipt-price-cleanup-acceptance.md
?? .ai/reports/receipt-price-cleanup-final-check.md
?? .ai/reviews/receipt-price-cleanup/
?? docs/plans/receipt-price-cleanup.md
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
+	// BSLLS:DeprecatedMethodCall-off - прежние значения документов действуют до удаления реквизитов (TECHDEBT «удалить_»)
+	// BSLLS:DeprecatedMethodCall-on
+// BSLLS:SetPrivilegedMode-off
+// BSLLS:SetPrivilegedMode-on
+	// BSLLS:DeprecatedMethodCall-off - прежние значения документов действуют до удаления реквизитов
+	// BSLLS:DeprecatedMethodCall-on
```
Каждое подавление — осознанное: проверь, что оно не прячет настоящую ошибку.

### Версия конфигурации
2.0.18.14 → 2.0.18.15

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
