# Process log

## Time

Start 2026-12-04T15:19:41Z, end 2026-12-04T15:22:04Z. Written by hand, no model API calls from scripts.

## Tokens

<!-- tokens: filled by orchestrator -->

## Errors, causes and fixes

| Step | Error | Cause | Fix |
|------|-------|-------|-----|
| first check.sh run | frontmatter checks failed | SKILL.md not yet written when the script ran | wrote SKILL.md, reran |

## Decisions

- Docs-only repository: no code, so the java gitignore from the repo helper is unused.
- Fixtures contain no extensionless files; the empty-folder case holds a single text note.
- Individual prices: USD 12, USD 15, USD 9 (sum USD 36); bundle USD 29.

## Verification

- `sh scripts/check.sh` exit 0 on four fixtures (react, vue, static, empty) plus missing-folder exit 2.
