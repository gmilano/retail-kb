#!/usr/bin/env bash
# p73 sixspell_compare.sh — run pass 72's SEALED 6-spelling CASE-SENSITIVE set over the SAME
# population as the repaired 12-spelling set, and print BOTH counts. The sealed instrument is
# NOT patched; this measures the repair instead of hiding the defect (`72-D1`).
# Both spelling sets are PRINTED, which is 72-D1's own prescription.
set -uo pipefail
IN="${1:?probe_all.tsv}"; OUT="${2:?}"
SIX="LICENSE LICENSE.md LICENSE.txt LICENCE COPYING LICENSE-MIT"
echo "SEALED SET (pass 72, case-sensitive, 6): $SIX" >&2
probe6() {
  local slug="$1" branch="$2" sp code tmp
  tmp=$(mktemp)
  for sp in $SIX; do
    code=$(curl -s -o "$tmp" -w '%{http_code}' "https://raw.githubusercontent.com/${slug}/${branch}/${sp}")
    if [ "$code" = "200" ]; then printf '%s\t%s\t200\n' "$slug" "$sp"; rm -f "$tmp"; return 0; fi
  done
  printf '%s\tNONE-AT-6\t404\n' "$slug"; rm -f "$tmp"
}
export -f probe6; export SIX
cut -f1,2 "$IN" | xargs -P 12 -L 1 bash -c 'probe6 "$0" "$1"' > "$OUT"
echo "probed=$(wc -l < "$OUT")" >&2
