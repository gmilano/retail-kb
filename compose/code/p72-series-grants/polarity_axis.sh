#!/usr/bin/env bash
# p72 polarity_axis.sh — THE POLARITY AXIS pass 71 nominated (nomination 3, 71-D1).
#
# Pass 71's polarity.sh counted any row carrying ⛔|🔴|… as a "published warning" and got
# 163 of 844 (19.5 %). The defensible count was 2. The fault: in this KB 🔴 and ⛔ are
# licence-cell FIELD VALUES ("🔴 none", "🔴 **NONE**") as often as they are verdicts on an
# artefact. A marker is not a polarity.
#
# THE AXIS: classify each row ENDORSED / WARNED / DESCRIBED, where WARNED requires an
# IMPERATIVE addressed to the reader about the artefact ("DO NOT IMPORT", "do not vendor",
# "NOT retained", "laundering"), not merely a red field value. Field-value-only rows are
# DESCRIBED — the KB is reporting a property, not condemning the artefact.
#
# Usage: ./polarity_axis.sh <ref> <file>
set -uo pipefail
ref="${1:-09ce785}"; f="${2:-agents/top.md}"
cd /tmp/retail-kb
tmp=$(mktemp); trap 'rm -f "$tmp"' EXIT
git show "$ref:$f" > "$tmp"
# the IMPERATIVE set: an instruction to the reader, never a field value
WARN='DO NOT IMPORT|DO NOT VENDOR|do not vendor|do not import|licence-laundering|license-laundering|laundering|NOT retained|not retained|HAZARD|STRIPPED'
# the FIELD-VALUE set: the markers pass 71 wrongly counted
FIELD='🔴|⛔'
rows=$(grep -cE '^\|.*github\.com/' "$tmp")
marker=$(grep -E '^\|.*github\.com/' "$tmp" | grep -cE "$FIELD|NO GRANT FILE")
warned=$(grep -E '^\|.*github\.com/' "$tmp" | grep -cE "$WARN")
fieldonly=$(grep -E '^\|.*github\.com/' "$tmp" | grep -E "$FIELD|NO GRANT FILE" | grep -vcE "$WARN")
echo "# ref=$ref file=$f   [unit: table rows carrying a github.com slug]"
echo "# rows total                      : $rows"
echo "# rows matching pass 71's MARKERS : $marker"
echo "# rows WARNED (imperative to the reader) : $warned"
echo "# rows FIELD-VALUE ONLY (described, not condemned): $fieldonly"
awk -v m="$marker" -v w="$warned" 'BEGIN{ if(w>0) printf "# marker-to-warned ratio: %.1fx\n", m/w; else print "# marker-to-warned ratio: undefined (warned=0)" }'
echo "--- the WARNED rows, named (69-R4: a finding names its artefacts):"
grep -E '^\|.*github\.com/' "$tmp" | grep -E "$WARN" \
  | grep -ohE 'github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' | sed 's|github.com/|  |' | sort -u
