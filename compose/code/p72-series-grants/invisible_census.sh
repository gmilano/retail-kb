#!/usr/bin/env bash
# p72 invisible_census.sh — NAME the search-invisible population.
#
# WHY THIS EXISTS
# ---------------
# Pass 71 published `71-G4`: "12 search-invisible but live repositories". It recorded the
# COUNT and named NOT ONE MEMBER. Pass 69 had already learned this exact lesson ("a defect
# that could not be reproduced because nobody wrote down where it was", 69-D5) and pass 71
# reproduced it in a GAP rather than a defect. A gap whose population is unnamed cannot be
# closed by any later pass, so this instrument re-derives the population and PRINTS IT.
#
# Method: a slug is SEARCH-INVISIBLE if `search/repositories?q=repo:<slug>` does not return
# it while `ls-remote` proves it live.
#   - 71-D2: the API result is tested by PARSED FIELD (.items[].full_name), never by body
#            emptiness — an HTTP 422 body is non-empty.
#   - 71-D3: no sort=.
#   - 66-D3 / 70-D1: absence is resolved on the ls-remote channel into the three states.
# Usage: ./invisible_census.sh <ref> <batch> <out.tsv>
set -uo pipefail
REF="${1:-09ce785}"; BATCH="${2:-40}"; OUT="${3:-invisible.tsv}"
cd /tmp/retail-kb
mapfile -t SLUGS < <(./compose/code/p71-sharded-farm/slugs_at_ref.sh "$REF" agents/top.md)
echo "population at $REF = ${#SLUGS[@]} distinct slugs" >&2
SEEN=$(mktemp)
for ((i=0; i<${#SLUGS[@]}; i+=BATCH)); do
  q=""; for s in "${SLUGS[@]:i:BATCH}"; do q+="repo:$s "; done
  got=$(gh api -X GET search/repositories -f q="$q" -f per_page=100 \
        --jq '.items[].full_name' 2>/dev/null)
  # 71-D2: count the PARSED lines, not the string
  printf '%s\n' "$got" | grep -E '^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$' >> "$SEEN"
  echo "batch $((i/BATCH+1)): asked ${BATCH}, parsed $(printf '%s\n' "$got" | grep -cE '^[^ ]+/[^ ]+$')" >&2
done
sort -u "$SEEN" -o "$SEEN"
echo "search-visible (parsed, deduped) = $(wc -l < "$SEEN")" >&2
: > "$OUT"
for s in "${SLUGS[@]}"; do
  grep -qxiF "$s" "$SEEN" && continue
  if out=$(git ls-remote --symref "https://github.com/$s" HEAD 2>/dev/null); then
    if [ -n "$out" ]; then st=EXISTS; else st=EXISTS-EMPTY; fi
  else st=UNREACHABLE; fi
  printf '%s\t%s\n' "$s" "$st" >> "$OUT"
done
echo "--- not returned by search: $(wc -l < "$OUT")" >&2
echo "--- of those, LIVE (search-invisible): $(awk -F'\t' '$2=="EXISTS"' "$OUT" | wc -l)" >&2
