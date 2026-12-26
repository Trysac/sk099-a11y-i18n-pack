# a11y-i18n-pack

Orchestrator skill for frontend release readiness. It runs three audits in a fixed order so their fixes do not contradict each other, then asks for one consolidated report and a draft accessibility statement.

## The three skills

| Order | Skill | Covers | Price alone |
|-------|-------|--------|-------------|
| 1 | i18n-extraction-audit | hardcoded text, plurals, dates, currencies | USD 12 |
| 2 | eaa-wcag-conformance-report | WCAG 2.2 AA report, statement draft | USD 15 |
| 3 | web-perf-budget-review | page weight, images, fonts, load order | USD 9 |

Bundle: USD 29 instead of USD 36 for the three bought separately.

## Install

Copy `skill/a11y-i18n-pack/` into your agent skills folder. The three component skills are installed separately by name; the full orchestrator with vendored pro versions is the paid pack.

This skill is only a router: it decides which reviews apply and in what order, and holds none of their rules.
Install the skills it calls, each from its own repository:

- [i18n-extraction-audit](https://github.com/Trysac/sk067-i18n-extraction-audit)
- [eaa-wcag-conformance-report](https://github.com/Trysac/sk066-eaa-wcag-conformance-report)
- [web-perf-budget-review](https://github.com/Trysac/sk072-web-perf-budget-review)

## Usage

1. Ask the agent to prepare the site for the European market or for localization.
2. The skill lists template and translation files:

```
sh skill/a11y-i18n-pack/scripts/list-templates.sh path/to/project
```

3. It then routes to i18n, accessibility and performance in that order and resolves conflicts with the precedence rule in `docs/rules.md`.

Details: `docs/usage.md`.

## Exit codes

- `list-templates.sh`: 0 listing done (even if nothing found), 2 missing or unreadable folder argument.
- `scripts/check.sh`: 0 every check passed, 1 a check failed.

## Limits

This does not replace an audit with real users, assistive technology testing or legal advice. The accessibility statement is a draft built only from data you supply.

## Repository map

- `skill/a11y-i18n-pack/` lite orchestrator and file lister
- `docs/usage.md`, `docs/rules.md`, `docs/process-log.md`
- `tests/fixtures/` sample project layouts
- `scripts/check.sh` local verification

License: MIT.
