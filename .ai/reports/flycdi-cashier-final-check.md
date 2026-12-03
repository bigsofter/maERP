# Final check — flycdi-cashier
_20261128T034519Z_


## Scope

```
.ai/reports/flycdi-cashier-acceptance.md
.ai/reports/flycdi-cashier-final-check.md
.ai/reports/item-choice-params-acceptance.md
.ai/reviews/flycdi-cashier/02-plan-review.json
.ai/reviews/flycdi-cashier/03-code-review.json
.ai/reviews/flycdi-cashier/03-code-review.round1.json
.ai/reviews/flycdi-cashier/03-code-review.round2.json
.ai/reviews/flycdi-cashier/03b-code-review-verify.json
.ai/reviews/flycdi-cashier/03b-code-review-verify.round1.json
.ai/reviews/flycdi-cashier/03b-code-review-verify.round2.json
.ai/reviews/flycdi-cashier/03b-code-review-verify.round3.json
docs/ARCHITECTURE.md
docs/plans/flycdi-cashier.md
docs/plans/order-payment-state.md
docs/ROADMAP.md
docs/TECHDEBT.md
docs/TESTING.md
docs/testing/doc-scenarios.md
scripts/bsl-baseline-counts.json
scripts/flycdi-check/compare-cashier.sh
scripts/flycdi-check/no-unsafe-warning.bsl
scripts/flycdi-check/old-dump.sh
scripts/flycdi-check/set-password.bsl
scripts/flycdi-check/user-mode.bsl
scripts/numbering-check/extcheck.sh
scripts/role-readonly-gen.py
scripts/run-bsl.sh
scripts/smoke-floor.txt
scripts/titlecheck-baseline.txt
scripts/uitest.sh
src/cf/src/CommonModules/НастройкиРабочегоМестаКассира/НастройкиРабочегоМестаКассира.mdo
src/cf/src/CommonModules/РаботаСДокументами/Module.bsl
src/cf/src/CommonModules/НастройкиРабочегоМестаКассира/Module.bsl
src/cf/src/CommonModules/ОбновлениеПрограммыОбработчики/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/Configuration/HomePageWorkArea.hpwa
src/cf/src/DataProcessors/НастройкиПрограммы/НастройкиПрограммы.mdo
src/cf/src/DataProcessors/НастройкиПрограммы/Commands/НастройкаРабочегоМестаКассира/CommandModule.bsl
src/cf/src/DataProcessors/НастройкиПрограммы/Forms/НастройкаРабочегоМестаКассира/Form.form
src/cf/src/DataProcessors/НастройкиПрограммы/Forms/НастройкаРабочегоМестаКассира/Module.bsl
src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
src/cf/src/DataProcessors/ЗагрузкаПереносаСтаройРедакции/ManagerModule.bsl
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Form.form
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
src/cf/src/Documents/ПеремещениеТоваров/ПеремещениеТоваров.mdo
src/cf/src/Documents/РеализацияТоваровУслуг/РеализацияТоваровУслуг.mdo
src/cf/src/Documents/ПеремещениеТоваров/Commands/ПеремещениеТоваров/CommandModule.bsl
src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаСпискаИнтерфейсКассира/Attributes/СписокСписание/ExtInfo/ListSettings.dcss
src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаСпискаИнтерфейсКассира/Attributes/СписокОприходование/ExtInfo/ListSettings.dcss
src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаСписка/Form.form
src/cf/src/Documents/ВозвратОтПокупателя/Forms/ФормаВыбора/Form.form
src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаСпискаИнтерфейсКассира/Form.form
src/cf/src/Documents/ОперацияБух/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/ЗаказПокупателя/Forms/ФормаСписка/Module.bsl
src/cf/src/Documents/ЗаказПокупателя/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/ВозвратОтПокупателя/Forms/ФормаСписка/Module.bsl
src/cf/src/Documents/РеализацияТоваровУслуг/Forms/ФормаВыбора/Module.bsl
src/cf/src/Documents/ПотребностьТорговойТочки/Forms/ФормаСписка/Module.bsl
src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаСпискаИнтерфейсКассира/Module.bsl
src/cf/src/Documents/РеализацияТоваровУслуг/ManagerModule.bsl
src/cf/src/Documents/ПеремещениеТоваров/ObjectModule.bsl
src/cf/src/Documents/ВозвратОтПокупателя/ObjectModule.bsl
src/cf/src/Documents/РеализацияТоваровУслуг/ObjectModule.bsl
src/cf/src/Documents/ПотребностьТорговойТочки/ObjectModule.bsl
src/cf/src/Enums/РежимыРабочегоМестаКассира/РежимыРабочегоМестаКассира.mdo
src/cf/src/InformationRegisters/НастройкиРабочихМестКассира/НастройкиРабочихМестКассира.mdo
src/cf/src/InformationRegisters/ВидимостьКнопокРабочихМестКассира/ВидимостьКнопокРабочихМестКассира.mdo
src/cf/src/InformationRegisters/НастройкиПользователей/ManagerModule.bsl
src/cf/src/InformationRegisters/НастройкиПользователей/RecordSetModule.bsl
src/cf/src/Reports/ТоварыВНаличии/ObjectModule.bsl
src/cf/src/Roles/ПросмотрОтчетов/ПросмотрОтчетов.mdo
src/cf/src/Roles/Казначей/Rights.rights
src/cf/src/Roles/ПросмотрОтчетов/Rights.rights
src/cf/src/Roles/МенеджерПоЗакупкам/Rights.rights
src/cf/src/Roles/PDV/Rights.rights
src/cf/src/Subsystems/Сервис/Subsystems/НастройкиПрограммы/CommandInterface.cmi
tests/ui/core.bsl
tests/ui/forms.txt
tests/ui/role-scenarios.txt
tests/ui/role-users.bsl
tests/ui/scenarios.txt
```

## Gates

### уровень 0: scripts/lint.sh (BSL LS)
```
line 1:0 token recognition error at: '﻿'
line 1:0 token recognition error at: '﻿'
2026-11-28T04:45:27.565+01:00  INFO 81737 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/911 (0:00:00 / ?) Analyzing files...   1% [                        ]  12/911 (0:00:01 / 0:01:15) Analyzing files...   9% [==                      ]  83/911 (0:00:02 / 0:00:20) Analyzing files...  22% [=====                   ] 203/911 (0:00:03 / 0:00:10) Analyzing files...  40% [=========               ] 371/911 (0:00:04 / 0:00:05) Analyzing files...  46% [===========             ] 425/911 (0:00:05 / 0:00:05) Analyzing files...  57% [=============           ] 527/911 (0:00:06 / 0:00:04) Analyzing files...  66% [===============         ] 605/911 (0:00:07 / 0:00:03) Analyzing files...  70% [=================       ] 646/911 (0:00:08 / 0:00:03) Analyzing files...  90% [=====================   ] 824/911 (0:00:09 / 0:00:00) Analyzing files...  99% [======================= ] 906/911 (0:00:10 / 0:00:00) Analyzing files... 100% [========================] 911/911 (0:00:10 / 0:00:00) Analyzing files... 100% [========================] 911/911 (0:00:10 / 0:00:00) 
2026-11-28T04:45:41.823+01:00  INFO 81737 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-10-18 20:37:12; изменённых модулей: 24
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
Языков: 4, пунктов изменений: 44
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.18.7.json
версия 2.0.18.7: ru=11, fr=11, en=11, es=11
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS 937a6f355f5842126d257c47867d546ba25b6c91 2.0.18.7 2026-11-28T01:09:03
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/flycdi-cashier-acceptance.md
```
Приёмка закрыта: критериев 16, однотипных объектов 31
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
 M docs/ROADMAP.md
 M docs/TECHDEBT.md
 M docs/TESTING.md
 M docs/testing/doc-scenarios.md
 M scripts/bsl-baseline-counts.json
 M scripts/run-bsl.sh
 M scripts/smoke-floor.txt
 M scripts/titlecheck-baseline.txt
 M scripts/uitest.sh
 M src/cf/src/CommonModules/ОбновлениеПрограммыОбработчики/Module.bsl
 M src/cf/src/CommonModules/РаботаСДокументами/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/Configuration/HomePageWorkArea.hpwa
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Form.form
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
 M src/cf/src/DataProcessors/ЗагрузкаПереносаСтаройРедакции/ManagerModule.bsl
 M src/cf/src/DataProcessors/НастройкиПрограммы/НастройкиПрограммы.mdo
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M src/cf/src/Documents/ВозвратОтПокупателя/Forms/ФормаВыбора/Form.form
 M src/cf/src/Documents/ВозвратОтПокупателя/Forms/ФормаСписка/Module.bsl
 M src/cf/src/Documents/ВозвратОтПокупателя/ObjectModule.bsl
 M src/cf/src/Documents/ЗаказПокупателя/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/ЗаказПокупателя/Forms/ФормаСписка/Module.bsl
 M src/cf/src/Documents/НалоговаяНакладная/Forms/ФормаВыбора/Module.bsl
 M src/cf/src/Documents/ОперацияБух/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/ПеремещениеТоваров/Commands/ПеремещениеТоваров/CommandModule.bsl
 M src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаСписка/Form.form
 M src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаСписка/Module.bsl
 D src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаСпискаИнтерфейсКассира/Attributes/СписокОприходование/ExtInfo/ListSettings.dcss
 D src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаСпискаИнтерфейсКассира/Attributes/СписокСписание/ExtInfo/ListSettings.dcss
 D src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаСпискаИнтерфейсКассира/Form.form
 D src/cf/src/Documents/ПеремещениеТоваров/Forms/ФормаСпискаИнтерфейсКассира/Module.bsl
 M src/cf/src/Documents/ПеремещениеТоваров/ObjectModule.bsl
 M src/cf/src/Documents/ПеремещениеТоваров/ПеремещениеТоваров.mdo
 M src/cf/src/Documents/ПотребностьТорговойТочки/Forms/ФормаСписка/Module.bsl
 M src/cf/src/Documents/ПотребностьТорговойТочки/ObjectModule.bsl
 M src/cf/src/Documents/РеализацияТоваровУслуг/Forms/ФормаВыбора/Module.bsl
 M src/cf/src/Documents/РеализацияТоваровУслуг/Forms/ФормаСписка/Module.bsl
 M src/cf/src/Documents/РеализацияТоваровУслуг/ManagerModule.bsl
 M src/cf/src/Documents/РеализацияТоваровУслуг/ObjectModule.bsl
 M src/cf/src/Documents/РеализацияТоваровУслуг/РеализацияТоваровУслуг.mdo
 M src/cf/src/InformationRegisters/НастройкиПользователей/ManagerModule.bsl
 M src/cf/src/InformationRegisters/НастройкиПользователей/RecordSetModule.bsl
 M src/cf/src/Reports/ТоварыВНаличии/ObjectModule.bsl
 M src/cf/src/Roles/PDV/Rights.rights
 M src/cf/src/Roles/Казначей/Rights.rights
 M src/cf/src/Roles/МенеджерПоЗакупкам/Rights.rights
 M src/cf/src/Subsystems/Сервис/Subsystems/НастройкиПрограммы/CommandInterface.cmi
 M tests/ui/core.bsl
 M tests/ui/forms.txt
 M tests/ui/role-scenarios.txt
 M tests/ui/role-users.bsl
 M tests/ui/scenarios.txt
?? .ai/reports/flycdi-cashier-acceptance.md
?? .ai/reports/flycdi-cashier-final-check.md
?? .ai/reports/item-choice-params-acceptance.md
?? .ai/reviews/flycdi-cashier/
?? docs/plans/flycdi-cashier.md
?? docs/plans/order-payment-state.md
?? scripts/flycdi-check/
?? scripts/numbering-check/extcheck.sh
?? scripts/role-readonly-gen.py
?? src/cf/src/CommonModules/НастройкиРабочегоМестаКассира/
?? src/cf/src/DataProcessors/НастройкиПрограммы/Commands/НастройкаРабочегоМестаКассира/
?? src/cf/src/DataProcessors/НастройкиПрограммы/Forms/НастройкаРабочегоМестаКассира/
?? src/cf/src/Documents/ВозвратОтПокупателя/Forms/ФормаВыбора/Module.bsl
?? src/cf/src/Enums/РежимыРабочегоМестаКассира/
?? src/cf/src/InformationRegisters/ВидимостьКнопокРабочихМестКассира/
?? src/cf/src/InformationRegisters/НастройкиРабочихМестКассира/
?? src/cf/src/Roles/ПросмотрОтчетов/
?? src/cf/src/Roles/ТолькоСвойСклад/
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
+	// BSLLS:LogicalOrInTheWhereSectionOfQuery-off - разовый обработчик по непроведённым документам, условие кассы как есть
+	// BSLLS:LogicalOrInTheWhereSectionOfQuery-on
+	// BSLLS:SetPrivilegedMode-off - чтение ролей текущего пользователя ИБ, решение от режима не зависит
+	// BSLLS:SetPrivilegedMode-on
+	// BSLLS:SetPrivilegedMode-off - чтение ролей текущего пользователя ИБ, решение от режима не зависит
+	// BSLLS:SetPrivilegedMode-on
+	// BSLLS:MagicNumber-off - значение варианта переключателя формы.
+	// BSLLS:MagicNumber-on
+		// BSLLS:SetPrivilegedMode-off - прежние строки набора читает проверка, а не пишущий пользователь
+		// BSLLS:SetPrivilegedMode-on
+	// BSLLS:SetPrivilegedMode-off - роли другого пользователя ИБ читает проверка записи
+	// BSLLS:SetPrivilegedMode-on
```
Каждое подавление — осознанное: проверь, что оно не прячет настоящую ошибку.

### Версия конфигурации
2.0.18.6 → 2.0.18.7

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- новые объекты/формы (6 файлов), а реестр docs/TESTS.xlsx не менялся — изменение состава тестов фиксируется в реестре
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
