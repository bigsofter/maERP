# Final check — doc-numbering
_20261126T200023Z_


## Scope

```
.ai/reports/doc-numbering-acceptance.md
.ai/reports/doc-numbering-final-check.md
.ai/reviews/doc-numbering/03-code-review.json
.ai/reviews/doc-numbering/03b-code-review-verify.json
.ai/reviews/doc-numbering/04-database-review.json
docs/ARCHITECTURE.md
docs/plans/doc-numbering.md
docs/plans/order-payment-state.md
docs/ROADMAP.md
docs/TECHDEBT.md
docs/TESTING.md
docs/testing/doc-scenarios.md
scripts/numbering-check/first-numbers.bsl
scripts/numbering-check/newbase.bsl
scripts/numbering-check/newbase.sh
scripts/numbering-check/prefixes.bsl
scripts/numbering-check/reset-row.bsl
scripts/numbering-check/why-prefix.bsl
scripts/numbering-concurrency.sh
scripts/numbering-concurrency/run.bsl
scripts/numbering-conversion.sh
scripts/numbering-conversion/run.bsl
scripts/numbering-roles-check.sh
scripts/numbering-roles/run.bsl
scripts/run-bsl.sh
scripts/smoke-floor.txt
scripts/uitest.sh
src/cf/src/Catalogs/Контрагенты/Контрагенты.mdo
src/cf/src/Catalogs/Контрагенты/Forms/ФормаВыбора/Form.form
src/cf/src/Catalogs/Контрагенты/Forms/ФормаЭлемента/Form.form
src/cf/src/Catalogs/Контрагенты/Forms/ФормаВыбораРозница/Form.form
src/cf/src/Catalogs/Контрагенты/Forms/ФормаВыбораECommerce/Form.form
src/cf/src/Catalogs/Контрагенты/Forms/ФормаЭлементаECommerce/Form.form
src/cf/src/Catalogs/Организации/ObjectModule.bsl
src/cf/src/CommonModules/НумерацияДокументов/НумерацияДокументов.mdo
src/cf/src/CommonModules/ОрдераСклада/Module.bsl
src/cf/src/CommonModules/ФирменнаяПечать/Module.bsl
src/cf/src/CommonModules/ПодпискиНаСобытия/Module.bsl
src/cf/src/CommonModules/РаботаСДокументами/Module.bsl
src/cf/src/CommonModules/НумерацияДокументов/Module.bsl
src/cf/src/CommonModules/КассовыеСменыПереопределяемый/Module.bsl
src/cf/src/CommonModules/ОбновлениеПрограммыОбработчики/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/НастройкиПрограммы/НастройкиПрограммы.mdo
src/cf/src/DataProcessors/ЛичныйКабинетПартнера/ЛичныйКабинетПартнера.mdo
src/cf/src/DataProcessors/НастройкиПрограммы/Commands/НумерацияДокументов/CommandModule.bsl
src/cf/src/DataProcessors/НастройкиПрограммы/Forms/НумерацияДокументов/Form.form
src/cf/src/DataProcessors/НастройкиПрограммы/Forms/НумерацияДокументов/Module.bsl
src/cf/src/DataProcessors/КлиентБанк/ManagerModule.bsl
src/cf/src/DataProcessors/АРМПроизводство/ManagerModule.bsl
src/cf/src/Documents/АктРазбора/АктРазбора.mdo
src/cf/src/Documents/ОперацияБух/ОперацияБух.mdo
src/cf/src/Documents/КассоваяСмена/КассоваяСмена.mdo
src/cf/src/Documents/КадровыйПриказ/КадровыйПриказ.mdo
src/cf/src/Documents/ВыплатаЗарплаты/ВыплатаЗарплаты.mdo
src/cf/src/Documents/ВозвратПоставщику/ВозвратПоставщику.mdo
src/cf/src/Documents/КорректировкаДолга/КорректировкаДолга.mdo
src/cf/src/Documents/ВозвратОтПокупателя/ВозвратОтПокупателя.mdo
src/cf/src/Documents/ОприходованиеТоваров/ОприходованиеТоваров.mdo
src/cf/src/Documents/ПредложениеПоставщика/ПредложениеПоставщика.mdo
src/cf/src/Documents/КорректировкаРегистров/КорректировкаРегистров.mdo
src/cf/src/Documents/КоммерческоеПредложение/КоммерческоеПредложение.mdo
src/cf/src/Documents/ПоступлениеИзПереработки/ПоступлениеИзПереработки.mdo
src/cf/src/Documents/НалоговаяНакладнаяПокупка/НалоговаяНакладнаяПокупка.mdo
src/cf/src/Documents/ВозвратПоставщикуНалоговый/ВозвратПоставщикуНалоговый.mdo
src/cf/src/Documents/ПриказНаНачислениеУдержание/ПриказНаНачислениеУдержание.mdo
src/cf/src/Documents/ВозвратОтПокупателяНалоговый/ВозвратОтПокупателяНалоговый.mdo
src/cf/src/Documents/УстановкаЦенНоменклатурыВручную/УстановкаЦенНоменклатурыВручную.mdo
src/cf/src/Documents/ПоступлениеДополнительныхРасходов/ПоступлениеДополнительныхРасходов.mdo
src/cf/src/Documents/СписаниеБезналичныхДенежныхСредств/СписаниеБезналичныхДенежныхСредств.mdo
src/cf/src/Documents/ПоступлениеБезналичныхДенежныхСредств/ПоступлениеБезналичныхДенежныхСредств.mdo
src/cf/src/Documents/ПересчётТоваров/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/ЗаказПокупателя/ManagerModule.bsl
src/cf/src/Documents/ВозвратПоставщику/ManagerModule.bsl
src/cf/src/Documents/НалоговаяНакладная/ManagerModule.bsl
src/cf/src/Documents/ВозвратОтПокупателя/ManagerModule.bsl
src/cf/src/Documents/ПередачаВПереработку/ManagerModule.bsl
src/cf/src/Documents/ПредложениеПоставщика/ManagerModule.bsl
src/cf/src/Documents/ПриходныйКассовыйОрдер/ManagerModule.bsl
src/cf/src/Documents/КоммерческоеПредложение/ManagerModule.bsl
src/cf/src/Documents/ПоступлениеИзПереработки/ManagerModule.bsl
src/cf/src/Documents/НалоговаяНакладнаяПокупка/ManagerModule.bsl
src/cf/src/Documents/СписаниеБезналичныхДенежныхСредств/ManagerModule.bsl
src/cf/src/Documents/СверкаВзаиморасчётов/ObjectModule.bsl
src/cf/src/EventSubscriptions/ПриУстановкеНовогоНомера/ПриУстановкеНовогоНомера.mdo
src/cf/src/EventSubscriptions/НумерацияДокументовПриЗаписи/НумерацияДокументовПриЗаписи.mdo
src/cf/src/EventSubscriptions/НумерацияДокументовПередЗаписью/НумерацияДокументовПередЗаписью.mdo
src/cf/src/EventSubscriptions/ПередЗаписьюДокументаСНумерациейПоОрганизации/ПередЗаписьюДокументаСНумерациейПоОрганизации.mdo
src/cf/src/InformationRegisters/НомераПоНастройке/НомераПоНастройке.mdo
src/cf/src/InformationRegisters/НумерацияДокументов/НумерацияДокументов.mdo
src/cf/src/Roles/ЛичныйКабинет/Rights.rights
src/cf/src/Subsystems/Сервис/Subsystems/НастройкиПрограммы/CommandInterface.cmi
tests/ui/core.bsl
tests/ui/forms.txt
tests/ui/role-scenarios.txt
tests/ui/scenarios.txt
```

## Gates

### уровень 0: scripts/lint.sh (BSL LS)
```
line 1:0 token recognition error at: '﻿'
line 1:0 token recognition error at: '﻿'
2026-11-26T21:00:33.921+01:00  INFO 3641 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/908 (0:00:00 / ?) Analyzing files...   0% [                        ]   9/908 (0:00:01 / 0:01:40) Analyzing files...   6% [=                       ]  57/908 (0:00:03 / 0:00:44) Analyzing files...  13% [===                     ] 123/908 (0:00:04 / 0:00:25) Analyzing files...  26% [======                  ] 237/908 (0:00:05 / 0:00:14) Analyzing files...  38% [=========               ] 350/908 (0:00:06 / 0:00:09) Analyzing files...  50% [============            ] 463/908 (0:00:07 / 0:00:06) Analyzing files...  57% [=============           ] 524/908 (0:00:09 / 0:00:06) Analyzing files...  64% [===============         ] 583/908 (0:00:10 / 0:00:05) Analyzing files...  79% [===================     ] 722/908 (0:00:11 / 0:00:02) Analyzing files...  94% [======================  ] 854/908 (0:00:12 / 0:00:00) Analyzing files... 100% [========================] 908/908 (0:00:12 / 0:00:00) Analyzing files... 100% [========================] 908/908 (0:00:12 / 0:00:00) 
2026-11-26T21:00:52.135+01:00  INFO 3641 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-10-18 20:37:12; изменённых модулей: 25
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
Колонки без шрифта шапки: 0 (в формах 0); с titleFont: 2774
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
Языков: 4, пунктов изменений: 44
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.18.6.json
версия 2.0.18.6: ru=11, fr=11, en=11, es=11
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS e8d4e90ec77111817575e903ce3fd6b41393eb35 2.0.18.6 2026-11-26T19:59:17
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/doc-numbering-acceptance.md
```
Приёмка закрыта: критериев 14, однотипных объектов 73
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
 M .ai/reports/doc-numbering-acceptance.md
 M docs/ARCHITECTURE.md
 M docs/ROADMAP.md
 M docs/TECHDEBT.md
 M docs/TESTING.md
 M docs/plans/doc-numbering.md
 M docs/testing/doc-scenarios.md
 M scripts/smoke-floor.txt
 M scripts/uitest.sh
 M src/cf/src/Catalogs/Контрагенты/Forms/ФормаВыбора/Form.form
 M src/cf/src/Catalogs/Контрагенты/Forms/ФормаВыбораECommerce/Form.form
 M src/cf/src/Catalogs/Контрагенты/Forms/ФормаВыбораРозница/Form.form
 M src/cf/src/Catalogs/Контрагенты/Forms/ФормаСпискаECommerce/Form.form
 M src/cf/src/Catalogs/Контрагенты/Forms/ФормаЭлемента/Form.form
 M src/cf/src/Catalogs/Контрагенты/Forms/ФормаЭлементаECommerce/Form.form
 M src/cf/src/Catalogs/Контрагенты/Контрагенты.mdo
 M src/cf/src/CommonModules/КассовыеСменыПереопределяемый/Module.bsl
 M src/cf/src/CommonModules/ОбновлениеПрограммыОбработчики/Module.bsl
 M src/cf/src/CommonModules/ОрдераСклада/Module.bsl
 M src/cf/src/CommonModules/ПодпискиНаСобытия/Module.bsl
 M src/cf/src/CommonModules/РаботаСДокументами/Module.bsl
 M src/cf/src/CommonModules/ФирменнаяПечать/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/АРМПроизводство/ManagerModule.bsl
 M src/cf/src/DataProcessors/КлиентБанк/ManagerModule.bsl
 M src/cf/src/DataProcessors/ЛичныйКабинетПартнера/ЛичныйКабинетПартнера.mdo
 M src/cf/src/DataProcessors/НастройкиПрограммы/НастройкиПрограммы.mdo
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M src/cf/src/Documents/АктРазбора/АктРазбора.mdo
 M src/cf/src/Documents/ВозвратОтПокупателя/ManagerModule.bsl
 M src/cf/src/Documents/ВозвратОтПокупателя/ВозвратОтПокупателя.mdo
 M src/cf/src/Documents/ВозвратОтПокупателяНалоговый/ВозвратОтПокупателяНалоговый.mdo
 M src/cf/src/Documents/ВозвратПоставщику/ManagerModule.bsl
 M src/cf/src/Documents/ВозвратПоставщику/ВозвратПоставщику.mdo
 M src/cf/src/Documents/ВозвратПоставщикуНалоговый/ВозвратПоставщикуНалоговый.mdo
 M src/cf/src/Documents/ВыплатаЗарплаты/ВыплатаЗарплаты.mdo
 M src/cf/src/Documents/ВыпускПродукции/ВыпускПродукции.mdo
 M src/cf/src/Documents/ЗаданиеНаПересчет/ЗаданиеНаПересчет.mdo
 M src/cf/src/Documents/ЗаказПокупателя/ManagerModule.bsl
 M src/cf/src/Documents/ЗаказПокупателя/ЗаказПокупателя.mdo
 M src/cf/src/Documents/ЗаказПоставщику/ManagerModule.bsl
 M src/cf/src/Documents/ЗаказПоставщику/ЗаказПоставщику.mdo
 M src/cf/src/Documents/ЗаявкаНаПоискТовара/ЗаявкаНаПоискТовара.mdo
 M src/cf/src/Documents/КадровыйПриказ/КадровыйПриказ.mdo
 M src/cf/src/Documents/КассоваяСмена/КассоваяСмена.mdo
 M src/cf/src/Documents/КоммерческоеПредложение/ManagerModule.bsl
 M src/cf/src/Documents/КоммерческоеПредложение/КоммерческоеПредложение.mdo
 M src/cf/src/Documents/КорректировкаДолга/КорректировкаДолга.mdo
 M src/cf/src/Documents/КорректировкаРегистров/КорректировкаРегистров.mdo
 M src/cf/src/Documents/НалоговаяНакладная/ManagerModule.bsl
 M src/cf/src/Documents/НалоговаяНакладная/НалоговаяНакладная.mdo
 M src/cf/src/Documents/НалоговаяНакладнаяПокупка/ManagerModule.bsl
 M src/cf/src/Documents/НалоговаяНакладнаяПокупка/НалоговаяНакладнаяПокупка.mdo
 M src/cf/src/Documents/НачислениеЗарплаты/НачислениеЗарплаты.mdo
 M src/cf/src/Documents/ОбслуживаниеСтанка/ОбслуживаниеСтанка.mdo
 M src/cf/src/Documents/ОперацияБух/ОперацияБух.mdo
 M src/cf/src/Documents/ОприходованиеТоваров/ОприходованиеТоваров.mdo
 M src/cf/src/Documents/ПередачаВПереработку/ManagerModule.bsl
 M src/cf/src/Documents/ПередачаВПереработку/ПередачаВПереработку.mdo
 M src/cf/src/Documents/ПеремещениеТоваров/ПеремещениеТоваров.mdo
 M src/cf/src/Documents/ПересортицаТоваров/ПересортицаТоваров.mdo
 M src/cf/src/Documents/ПересчётТоваров/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/ПересчётТоваров/ManagerModule.bsl
 M src/cf/src/Documents/ПересчётТоваров/ПересчётТоваров.mdo
 M src/cf/src/Documents/ПлатёжнаяВедомостьНаАванс/ПлатёжнаяВедомостьНаАванс.mdo
 M src/cf/src/Documents/ПоступлениеБезналичныхДенежныхСредств/ПоступлениеБезналичныхДенежныхСредств.mdo
 M src/cf/src/Documents/ПоступлениеДополнительныхРасходов/ПоступлениеДополнительныхРасходов.mdo
 M src/cf/src/Documents/ПоступлениеИзПереработки/ManagerModule.bsl
 M src/cf/src/Documents/ПоступлениеИзПереработки/ПоступлениеИзПереработки.mdo
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/ManagerModule.bsl
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/ПоступлениеТоваровУслуг.mdo
 M src/cf/src/Documents/ПотребностьТорговойТочки/ПотребностьТорговойТочки.mdo
 M src/cf/src/Documents/ПравилоЦенообразования/ПравилоЦенообразования.mdo
 M src/cf/src/Documents/ПредложениеПоставщика/ManagerModule.bsl
 M src/cf/src/Documents/ПредложениеПоставщика/ПредложениеПоставщика.mdo
 M src/cf/src/Documents/ПриказНаНачислениеУдержание/ПриказНаНачислениеУдержание.mdo
 M src/cf/src/Documents/ПриходныйКассовыйОрдер/ManagerModule.bsl
 M src/cf/src/Documents/ПриходныйКассовыйОрдер/ПриходныйКассовыйОрдер.mdo
 M src/cf/src/Documents/ПриходныйОрдер/ПриходныйОрдер.mdo
 M src/cf/src/Documents/ПрочиеРасходы/ПрочиеРасходы.mdo
 M src/cf/src/Documents/ПрочиеРасходыВозврат/ПрочиеРасходыВозврат.mdo
 M src/cf/src/Documents/РасходныйКассовыйОрдер/ManagerModule.bsl
 M src/cf/src/Documents/РасходныйКассовыйОрдер/РасходныйКассовыйОрдер.mdo
 M src/cf/src/Documents/РасходныйОрдер/РасходныйОрдер.mdo
 M src/cf/src/Documents/РеализацияТоваровУслуг/ManagerModule.bsl
 M src/cf/src/Documents/РеализацияТоваровУслуг/РеализацияТоваровУслуг.mdo
 M src/cf/src/Documents/СверкаВзаиморасчётов/ManagerModule.bsl
 M src/cf/src/Documents/СверкаВзаиморасчётов/ObjectModule.bsl
 M src/cf/src/Documents/СверкаВзаиморасчётов/СверкаВзаиморасчётов.mdo
 M src/cf/src/Documents/СписаниеБезналичныхДенежныхСредств/ManagerModule.bsl
 M src/cf/src/Documents/СписаниеБезналичныхДенежныхСредств/СписаниеБезналичныхДенежныхСредств.mdo
 M src/cf/src/Documents/СписаниеТоваров/СписаниеТоваров.mdo
 M src/cf/src/Documents/ТабельУчётаРабочегоВремени/ТабельУчётаРабочегоВремени.mdo
 M src/cf/src/Documents/ТехнологическаяКарта/ТехнологическаяКарта.mdo
 M src/cf/src/Documents/ТребованиеНакладная/ТребованиеНакладная.mdo
 M src/cf/src/Documents/УдержаниеНДСПокупателем/УдержаниеНДСПокупателем.mdo
 M src/cf/src/Documents/УстановкаПлановыхПоказателей/УстановкаПлановыхПоказателей.mdo
 M src/cf/src/Documents/УстановкаЦенНоменклатуры/УстановкаЦенНоменклатуры.mdo
 M src/cf/src/Documents/УстановкаЦенНоменклатурыВручную/УстановкаЦенНоменклатурыВручную.mdo
 M src/cf/src/Documents/УценкаТоваров/УценкаТоваров.mdo
 D src/cf/src/EventSubscriptions/ПередЗаписьюДокументаСНумерациейПоОрганизации/ПередЗаписьюДокументаСНумерациейПоОрганизации.mdo
 M src/cf/src/EventSubscriptions/ПриУстановкеНовогоНомера/ПриУстановкеНовогоНомера.mdo
 M src/cf/src/Roles/ЛичныйКабинет/Rights.rights
 M src/cf/src/Subsystems/Сервис/Subsystems/НастройкиПрограммы/CommandInterface.cmi
 M tests/ui/core.bsl
 M tests/ui/forms.txt
 M tests/ui/role-scenarios.txt
 M tests/ui/scenarios.txt
?? .ai/reports/doc-numbering-final-check.md
?? .ai/reviews/doc-numbering/03-code-review.json
?? .ai/reviews/doc-numbering/03b-code-review-verify.json
?? .ai/reviews/doc-numbering/04-database-review.json
?? docs/plans/order-payment-state.md
?? scripts/numbering-check/
?? scripts/numbering-concurrency.sh
?? scripts/numbering-concurrency/
?? scripts/numbering-conversion.sh
?? scripts/numbering-conversion/
?? scripts/numbering-roles-check.sh
?? scripts/numbering-roles/
?? scripts/run-bsl.sh
?? src/cf/src/Catalogs/Организации/ObjectModule.bsl
?? src/cf/src/CommonModules/НумерацияДокументов/
?? src/cf/src/DataProcessors/НастройкиПрограммы/Commands/НумерацияДокументов/
?? src/cf/src/DataProcessors/НастройкиПрограммы/Forms/НумерацияДокументов/
?? src/cf/src/EventSubscriptions/НумерацияДокументовПередЗаписью/
?? src/cf/src/EventSubscriptions/НумерацияДокументовПриЗаписи/
?? src/cf/src/InformationRegisters/НомераПоНастройке/
?? src/cf/src/InformationRegisters/НумерацияДокументов/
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
+	// BSLLS:MagicNumber-off
+// BSLLS:CyclomaticComplexity-off - линейный диспетчер сценариев нумерации, ветка на сценарий.
+// BSLLS:CyclomaticComplexity-on
+	// BSLLS:QueryParseError-off - имя документа подставляется параметром функции.
+	// BSLLS:QueryParseError-on
+	// BSLLS:MagicNumber-off - ставка НДС сценария.
+	// BSLLS:MagicNumber-on
+	// BSLLS:MagicNumber-off - дата сценария: 5 марта года контекста, 6 марта, если сегодня 5 марта.
+	// BSLLS:MagicNumber-on
+	// BSLLS:MagicNumber-off - ставка НДС сценария и диапазон прежнего номера.
+	// BSLLS:MagicNumber-on
+	// BSLLS:YoLetterUsage-off
+	// BSLLS:YoLetterUsage-on
```
Каждое подавление — осознанное: проверь, что оно не прячет настоящую ошибку.

### Версия конфигурации
2.0.18.5 → 2.0.18.6

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- новые объекты/формы (6 файлов), а реестр docs/TESTS.xlsx не менялся — изменение состава тестов фиксируется в реестре
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
