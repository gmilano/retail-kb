#!/usr/bin/env bash
# p88 -- run classify6 (p87 FINAL) and classify7 (p88, +composition channel) over the SAME
# enumerated list and diff per body.  DENOMINATOR ASSERTION FIRST (Pattern P84-6).
set -u
cd "$(dirname "$0")" || exit 1
R="$(git rev-parse --show-toplevel)"
./enumerate88.sh > corpus88.tsv
N=$(wc -l < corpus88.tsv)
echo "DENOMINATOR ASSERTED: $N bodies enumerated from the tree" >&2
[ "$N" -eq 377 ] || { echo "DENOMINATOR CHANGED: $N != 377 -- stop and re-seal" >&2; exit 2; }
. ./classify7.sh
. "$R/compose/code/p87-tsv-repair/classify6.sh"
printf 'body\tclassify6\tclassify7\n' > multi88.tsv
while IFS= read -r rel; do
  f="$R/$rel"
  a=$(classify6 "$f" 2>/dev/null | tail -1)
  b=$(classify7 "$f" 2>/dev/null | tail -1)
  printf '%s\t%s\t%s\n' "$rel" "${a:-ERR}" "${b:-ERR}"
done < corpus88.tsv >> multi88.tsv
echo "rows written: $(( $(wc -l < multi88.tsv) - 1 ))" >&2
