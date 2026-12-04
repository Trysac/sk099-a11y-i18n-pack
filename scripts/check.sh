#!/bin/sh
# Local verification: lists fixtures, checks frontmatter and README length.
set -eu
here=$(cd "$(dirname "$0")/.." && pwd)
fail=0
lister="$here/skill/a11y-i18n-pack/scripts/list-templates.sh"
sh -n "$lister" || { echo "FAIL syntax"; fail=1; }

out=$(sh "$lister" "$here/tests/fixtures/react-app")
echo "$out" | grep -q 'App.jsx' || { echo "FAIL react fixture templates"; fail=1; }
echo "$out" | grep -q 'en.json' || { echo "FAIL react fixture translations"; fail=1; }
out=$(sh "$lister" "$here/tests/fixtures/vue-app")
echo "$out" | grep -q 'Home.vue' || { echo "FAIL vue fixture template"; fail=1; }
tr_count=$(sh "$lister" "$here/tests/fixtures/vue-app" | sed -n '/^translations:/,/^locale folders:/p' | grep -c '^  ' || true)
[ "$tr_count" -eq 0 ] || { echo "FAIL vue fixture should have no translations"; fail=1; }
out=$(sh "$lister" "$here/tests/fixtures/static-site")
echo "$out" | grep -q 'index.html' || { echo "FAIL static fixture"; fail=1; }
out=$(sh "$lister" "$here/tests/fixtures/empty-folder")
echo "$out" | grep -q 'total: 0' || { echo "FAIL empty fixture"; fail=1; }
a=$(sh "$lister" "$here/tests/fixtures/react-app")
b=$(sh "$lister" "$here/tests/fixtures/react-app")
[ "$a" = "$b" ] || { echo "FAIL determinism"; fail=1; }
set +e
sh "$lister" "$here/tests/fixtures/missing-dir" >/dev/null 2>&1
rc=$?
set -e
[ "$rc" -eq 2 ] || { echo "FAIL missing dir exit code $rc"; fail=1; }

skill="$here/skill/a11y-i18n-pack/SKILL.md"
head -n 1 "$skill" | grep -qx -- '---' || { echo "FAIL frontmatter start"; fail=1; }
grep -q '^name: a11y-i18n-pack$' "$skill" || { echo "FAIL frontmatter name"; fail=1; }
grep -q '^description: ' "$skill" || { echo "FAIL frontmatter description"; fail=1; }
lines=$(wc -l < "$here/README.md")
[ "$lines" -le 80 ] || { echo "FAIL README has $lines lines"; fail=1; }

if [ "$fail" -eq 0 ]; then echo "check: all passed"; exit 0; fi
exit 1
