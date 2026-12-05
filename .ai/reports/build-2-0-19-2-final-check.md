# Final check — build-2-0-19-2
_20261205T072430Z_


## Scope

```
.ai/reports/build-2-0-19-2-acceptance.md
.ai/reports/build-2-0-19-2-final-check.md
.ai/reviews/build-2-0-19-2/03-code-review.json
.ai/reviews/build-2-0-19-2/03b-code-review-verify.json
docs/DEPLOY.md
docs/plans/order-payment-state.md
docs/ROADMAP.md
docs/TECHDEBT.md
scripts/uitest.sh
src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
src/cf/src/Configuration/Configuration.mdo
src/cf/src/Documents/НалоговаяНакладная/Forms/ФормаДокумента/Form.form
src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаДокумента/Form.form
tests/ui/core.bsl
tests/ui/scenarios.txt
```

## Gates

(no src/cf/**.bsl changes — BSL LS skipped)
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
Колонки без шрифта шапки: 0 (в формах 0); с titleFont: 2765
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
Описание изменений: /Users/ivan-gurkin/Dev/maERP/build/changelog-2.0.19.2.json
версия 2.0.19.2: ru=2, fr=2, en=2, es=2
```
**PASS**
### уровни 1–3: штамп гейта базы на текущее дерево src/cf
```
PASS 96d1eb368dc128e10879e568d4e4a3b0314ef5c0 2.0.19.2 2026-12-04T21:13:57
```
**PASS**
### приёмка: scripts/acceptcheck.py .ai/reports/build-2-0-19-2-acceptance.md
```
Приёмка закрыта: критериев 8, однотипных объектов 16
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
 M docs/DEPLOY.md
 M docs/ROADMAP.md
MM docs/TECHDEBT.md
 M scripts/uitest.sh
 M src/cf/src/CommonTemplates/ОписаниеИзменений/Template.txt
 M src/cf/src/Configuration/Configuration.mdo
 M src/cf/src/Documents/НалоговаяНакладная/Forms/ФормаДокумента/Form.form
 M src/cf/src/Documents/ПоступлениеТоваровУслуг/Forms/ФормаДокумента/Form.form
 M tests/ui/core.bsl
 M tests/ui/scenarios.txt
?? .ai/reports/build-2-0-19-2-acceptance.md
?? .ai/reports/build-2-0-19-2-final-check.md
?? .ai/reviews/build-2-0-19-2/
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
2.0.19.1 → 2.0.19.2

### Регламент тестов (docs/TESTING.md, п. 2) — напоминания, не FAIL
- уровни 1–3 идут на базе гейта build/ib-gate через scripts/gate.sh; сборка сдаётся только со штампом на текущее дерево src/cf

## Gates run

Запущено гейтов: 12 (PASS: 12, FAIL: 0)

Пропущены (по составу диффа или по месту запуска — сверь со «Scope» выше, пропуск НЕ равен «прошло»):
  - уровень 0 (BSL LS) — в диффе нет модулей src/cf/**.bsl
  - EDT: синтаксический контроль и ссылочная целостность метаданных — только у владельца после Refresh (CLAUDE.md), отсюда не запускается

## Verdict

**ALL GATES PASSED** — no hygiene issues flagged.
