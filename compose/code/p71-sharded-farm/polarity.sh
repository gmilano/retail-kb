#!/bin/bash
# pass 71 -- ROW POLARITY. 71-D1, found by this pass while scoring 71-P1.
#
# WHY THIS EXISTS
# ---------------
# 71-P1 asked whether the 88-account factory's naming grammar had ever been PUBLISHED by
# this KB and predicted zero. It measured TWO -- and both are the specimens pass 70 itself
# published in order to WARN about them:
#
#   | [MoonWeaponsmith/r19-...-ecommerce](...) | - NO GRANT FILE | 51* | ... | Re-publication ... NOT retained |
#
# That is a table ROW, in agents/top.md, and every slug-extracting instrument this KB owns
# -- sample_published.sh, the spine check, the decay audit, the self-audit sample -- counts
# it as part of "this KB's published corpus" and therefore as something this KB OFFERS.
#
#   THE EXTRACTION UNIT CANNOT TELL AN ENDORSEMENT FROM A CONDEMNATION.
#
# The consequences are not cosmetic:
#   * the DECAY audit spends a probe asking whether a licence-laundering shard is still alive
#     and counts its death as this KB's loss;
#   * the GRANT axis counts a deliberately-published "NO GRANT FILE" specimen as evidence
#     that this KB's own corpus is unlicensed;
#   * any sentence of the form "N % of this KB's rows ..." is computed over a population
#     that includes the rows written to warn against.
#
# 70-D3 is the same family one layer back: that slot measured a SHAPE and framed it as a
# FAULT. This one measures a POPULATION and frames it as an OFFER.
#
# POLARITY is read from the markers this KB actually uses in its own tables, listed here
# rather than inferred, and the match is on the ROW, not the file.
#
# Usage: ./polarity.sh <ref> <file>
set -u
ref="${1:?need a ref}"; f="${2:-agents/top.md}"
NEG='⛔|🔴|NO GRANT FILE|licence-laundering|license-laundering|DO NOT|do not vendor|HAZARD|laundering|STRIPPED|not retained|NOT retained'
tmp=$(mktemp); trap 'rm -f "$tmp"' EXIT
git show "$ref:$f" > "$tmp"

rows=$(grep -cE '^\|.*github\.com/' "$tmp")
negrows=$(grep -E '^\|.*github\.com/' "$tmp" | grep -cE "$NEG")
echo "# ref=$ref file=$f"
echo "# table rows carrying a github.com slug : $rows   [unit: table rows]"
echo "# of those, rows carrying a NEGATIVE marker: $negrows   [unit: table rows]"
awk -v r="$rows" -v n="$negrows" 'BEGIN{ if(r>0) printf "# negative share: %.1f %%\n", 100*n/r }'
echo
echo "## Slugs appearing ONLY in negatively-marked rows (candidate mis-counted as endorsed)"
grep -E '^\|.*github\.com/' "$tmp" | grep -E "$NEG" \
  | grep -ohE 'github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' \
  | sed 's|github\.com/||; s|\.git$||; s|[.,)]*$||' | sort -u > "$tmp.neg"
grep -E '^\|.*github\.com/' "$tmp" | grep -vE "$NEG" \
  | grep -ohE 'github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' \
  | sed 's|github\.com/||; s|\.git$||; s|[.,)]*$||' | sort -u > "$tmp.pos"
comm -23 "$tmp.neg" "$tmp.pos" > "$tmp.only"
echo "   count = $(wc -l < "$tmp.only")   [unit: repository slugs]"
head -25 "$tmp.only" | sed 's/^/   /'
