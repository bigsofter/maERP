# Final check — build-2-0-19-12
_20261214T230011Z_


## Scope

```
.ai/reports/build-2-0-19-12-acceptance.md
.ai/reports/build-2-0-19-12-final-check.md
.ai/reports/build-reports-no-autogenerate-acceptance.md
.ai/reports/build-retail-needs-cash-acceptance.md
.ai/reviews/build-2-0-19-12/02-plan-review-round1.json
.ai/reviews/build-2-0-19-12/02-plan-review-round2.json
.ai/reviews/build-2-0-19-12/02-plan-review-round3.json
.ai/reviews/build-2-0-19-12/02-plan-review-round4.json
.ai/reviews/build-2-0-19-12/02-plan-review.json
.ai/reviews/build-2-0-19-12/03-code-review-round1.json
.ai/reviews/build-2-0-19-12/03-code-review.json
.ai/reviews/build-2-0-19-12/03b-code-review-verify-round1.json
.ai/reviews/build-2-0-19-12/03b-code-review-verify-round2.json
.ai/reviews/build-2-0-19-12/03b-code-review-verify-round3.json
.ai/reviews/build-2-0-19-12/03b-code-review-verify.json
.ai/reviews/help/03-code-review.json
docs/ARCHITECTURE.md
docs/DEPLOY.md
docs/kb/release-2.0.19/01-besoins-points-de-vente.kb.json
docs/plans/order-payment-state.md
docs/plans/retail-needs-cash.md
docs/ROADMAP.md
docs/TECHDEBT.md
docs/TESTING.md
docs/testing/doc-scenarios.md
scripts/branchcheck-known.txt
scripts/uitest.sh
src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Form.form
src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Module.bsl
src/cf/src/CommonModules/РаботаСДокументами/Module.bsl
src/cf/src/CommonModules/ПотребностиТорговыхТочек/Module.bsl
src/cf/src/CommonModules/НастройкиРабочегоМестаКассира/Module.bsl
src/cf/src/CommonModules/ПотребностиТорговыхТочекКлиент/Module.bsl
src/cf/src/CommonModules/ПотребностиТорговыхТочекВызовСервера/Module.bsl
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/DataProcessors/НастройкиПрограммы/Forms/НастройкаРабочегоМестаКассира/Module.bsl
src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Form.form
src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
src/cf/src/Documents/ПотребностьТорговойТочки/ПотребностьТорговойТочки.mdo
src/cf/src/Documents/ПотребностьТорговойТочки/Forms/ФормаДокумента/Form.form
src/cf/src/Documents/ПотребностьТорговойТочки/Forms/ФормаСписка/Module.bsl
src/cf/src/Documents/ПотребностьТорговойТочки/Forms/ФормаДокумента/Module.bsl
src/cf/src/Documents/ПотребностьТорговойТочки/ObjectModule.bsl
src/cf/src/InformationRegisters/НастройкиПользователей/ManagerModule.bsl
src/cf/src/InformationRegisters/НастройкиПользователей/RecordSetModule.bsl
src/cf/src/Roles/ПотребностиТорговыхТочек/Rights.rights
tests/ui/_one.txt
tests/ui/core.bsl
tests/ui/role-scenarios.txt
tests/ui/role-users.bsl
tests/ui/scenarios.txt
```

## Gates

### уровень 0: scripts/lint.sh (BSL LS)
```
Веб-клиент: нарушений 0
line 1:0 token recognition error at: '﻿'
line 1:0 token recognition error at: '﻿'
2026-12-15T02:00:19.320+03:00  INFO 23670 --- [BSL Language Server] [-types-warmup-1] _.b.l.t.r.PlatformContextProviderFactory : Loaded 2614 platform contexts from 1C syntax helper
Analyzing files...   0% [                              ]   0/915 (0:00:00 / ?) Analyzing files...   1% [                        ]  10/915 (0:00:01 / 0:01:30) Analyzing files...  12% [==                      ] 111/915 (0:00:02 / 0:00:14) Analyzing files...  28% [======                  ] 257/915 (0:00:03 / 0:00:07) Analyzing files...  46% [===========             ] 421/915 (0:00:04 / 0:00:04) Analyzing files...  47% [===========             ] 439/915 (0:00:05 / 0:00:05) Analyzing files...  60% [==============          ] 558/915 (0:00:06 / 0:00:03) Analyzing files...  74% [=================       ] 685/915 (0:00:07 / 0:00:02) Analyzing files...  91% [=====================   ] 838/915 (0:00:08 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:08 / 0:00:00) Analyzing files... 100% [========================] 915/915 (0:00:08 / 0:00:00) 
2026-12-15T02:00:31.308+03:00  INFO 23670 --- [BSL Language Server] [           main] c.g._.b.l.reporters.JsonReporter         : JSON report saved to /Users/ivan-gurkin/Dev/maERP/build/./bsl-json.json
Отчёт: /Users/ivan-gurkin/Dev/maERP/build/bsl-json.json
```
**PASS**
### уровень 0: нет новых замечаний BSL LS против baseline в изменённых модулях
```
baseline: 2026-12-07 00:55:01; изменённых модулей: 14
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
Языков: 4, пунктов изменений: 24
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.19.12.json
версия 2.0.19.12: ru=6, fr=6, en=6, es=6
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS 4250fa2661e57e084d8e57bc70045c92ad2e8525 2.0.19.12 2026-12-14T19:53:44
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/build-2-0-19-12-acceptance.md
```
Приёмка закрыта: критериев 16, однотипных объектов 20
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
AM .ai/reports/build-2-0-19-12-acceptance.md
 M .ai/reports/build-reports-no-autogenerate-acceptance.md
D  .ai/reports/build-retail-needs-cash-acceptance.md
 M docs/ARCHITECTURE.md
 M docs/DEPLOY.md
 M docs/ROADMAP.md
 M docs/TECHDEBT.md
 M docs/TESTING.md
 M docs/kb/release-2.0.19/01-besoins-points-de-vente.kb.json
 M docs/testing/doc-scenarios.md
 M scripts/branchcheck-known.txt
 M scripts/uitest.sh
 M src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Form.form
 M src/cf/src/Catalogs/Номенклатура/Forms/FormProduitsOnStock/Module.bsl
 M src/cf/src/CommonModules/НастройкиРабочегоМестаКассира/Module.bsl
 M src/cf/src/CommonModules/ПотребностиТорговыхТочек/Module.bsl
 M src/cf/src/CommonModules/ПотребностиТорговыхТочекВызовСервера/Module.bsl
 M src/cf/src/CommonModules/ПотребностиТорговыхТочекКлиент/Module.bsl
 M src/cf/src/CommonModules/РаботаСДокументами/Module.bsl
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Form.form
 M src/cf/src/DataProcessors/VentesEnDetail/Forms/Form/Module.bsl
 M src/cf/src/DataProcessors/НастройкиПрограммы/Forms/НастройкаРабочегоМестаКассира/Module.bsl
 M src/cf/src/DataProcessors/ТестыДокументов/ManagerModule.bsl
 M src/cf/src/Documents/ПотребностьТорговойТочки/Forms/ФормаДокумента/Form.form
 M src/cf/src/Documents/ПотребностьТорговойТочки/Forms/ФормаДокумента/Module.bsl
 M src/cf/src/Documents/ПотребностьТорговойТочки/Forms/ФормаСписка/Module.bsl
 M src/cf/src/Documents/ПотребностьТорговойТочки/ObjectModule.bsl
 M src/cf/src/Documents/ПотребностьТорговойТочки/ПотребностьТорговойТочки.mdo
 M src/cf/src/InformationRegisters/НастройкиПользователей/ManagerModule.bsl
 M src/cf/src/InformationRegisters/НастройкиПользователей/RecordSetModule.bsl
 M src/cf/src/Roles/ПотребностиТорговыхТочек/Rights.rights
 M tests/ui/core.bsl
 M tests/ui/role-scenarios.txt
 M tests/ui/role-users.bsl
 M tests/ui/scenarios.txt
?? .ai/reports/build-2-0-19-12-final-check.md
?? .ai/reviews/build-2-0-19-12/
?? .ai/reviews/help/
?? docs/plans/order-payment-state.md
?? docs/plans/retail-needs-cash.md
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
+	// BSLLS:SetPrivilegedMode-off - роли текущего пользователя ИБ, решение от режима не зависит
+	// BSLLS:SetPrivilegedMode-on
+	// BSLLS:SetPrivilegedMode-off - даты запрета, роли и разрешения читает проверка, как в МожноРедактироватьДокумент
+	// BSLLS:SetPrivilegedMode-on
```
Каждое подавление — осознанное: проверь, что оно не прячет настоящую ошибку.

### Версия конфигурации
2.0.19.11 → 2.0.19.12

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 14 (PASS: 14, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
