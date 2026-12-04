#!/bin/sh
# Run detect.sh on every fixture, compare with expected output, check frontmatter and README size.
# Usage: sh scripts/check.sh   Exit 0 only when every check passes.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
detect="$root/skill/cloud-finops-iac-pack/scripts/detect.sh"
skill="$root/skill/cloud-finops-iac-pack/SKILL.md"
fails=0
fail() { echo "FAIL: $1"; fails=$((fails + 1)); }
sh -n "$detect" || fail "detect.sh syntax"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
count=0
for fx in "$root"/tests/fixtures/*/; do
  name=$(basename "$fx")
  sh "$detect" "$fx" > "$tmp/$name.out" || fail "$name: detect.sh exit"
  if diff "$root/tests/expected/$name.txt" "$tmp/$name.out" >/dev/null; then
    echo "PASS: $name"
  else
    fail "$name: output differs from tests/expected/$name.txt"
    diff "$root/tests/expected/$name.txt" "$tmp/$name.out" || true
  fi
  count=$((count + 1))
done
[ "$count" -ge 3 ] || fail "fewer than 3 fixtures"
if sh "$detect" "$tmp/does-not-exist" >/dev/null 2>&1; then fail "missing dir should exit 2"; else echo "PASS: bad-input"; fi
head -1 "$skill" | grep -x -- '---' >/dev/null || fail "frontmatter start"
grep -x 'name: cloud-finops-iac-pack' "$skill" >/dev/null || fail "frontmatter name"
grep '^description: ' "$skill" >/dev/null || fail "frontmatter description"
lines=$(wc -l < "$root/README.md")
[ "$lines" -le 80 ] || fail "README has $lines lines"
if [ "$fails" -eq 0 ]; then echo "ALL CHECKS PASSED"; exit 0; fi
echo "$fails check(s) failed"
exit 1
