# Usage

## List files

```
sh skill/a11y-i18n-pack/scripts/list-templates.sh <project-dir>
```

Output has four blocks: `templates:`, `translations:`, `locale folders:` and `total: N`. Templates are html, htm, jsx, tsx, vue, svelte. Translations are json, po, arb, xliff, xlf. Folders named node_modules, .git, dist and build are skipped. Output is sorted and deterministic.

## Run the order

1. Run the lister and share the output with the agent.
2. i18n-extraction-audit, then eaa-wcag-conformance-report, then web-perf-budget-review.
3. Ask for the consolidated report with the conflict section.

## Verify this repository

```
sh scripts/check.sh
```

Exit 0 means every check passed.

## Related

The three component skills are separate products; the paid pack bundles pro versions with the report and statement templates.
