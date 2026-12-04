# Rules

## Order

1. i18n first: externalized text is the input of every later check.
2. Accessibility second: it needs final language attributes, labels and direction.
3. Performance third: it measures the page after text and markup changes.

## Precedence between conflicting fixes

Accessibility requirement > correct localization > performance.

Examples:

- A shorter label saves bytes but removes the accessible name: keep the name.
- A translated string overflows a fixed-width button: widen the control or allow wrapping; do not truncate the text.
- A per-language font adds weight: subset it and keep it; do not fall back to a font missing the script.
- Lazy-loading an image that is the LCP candidate: performance rule yields only if alt text stays intact; otherwise keep both.

Every settled conflict is listed in the report with both fixes, the winner and the reason.
