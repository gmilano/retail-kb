#!/bin/bash
# pass 67 — THE CONCEPT PROBE. Implements Pattern P67-8.
#
# WHY THIS EXISTS
# ---------------
# Pass 66 certified the extended-warranty plane as virgin ground on the strength of
# "0 of 3,105 headings match `extended warranty`, `service contract` or `warranty claim`".
# The zero was TRUE and the denominator was honest. The conclusion was false: pass 46
# had already censused this plane and published its flagship (`sassanix/Warracker`,
# ★1,588) twenty-one passes earlier, under the words "warranty-terms".
#
# A phrase-anchored shelf probe answers "have I used these words", never "have I worked
# this ground". This script asks the second question.
#
# Usage:  ./concept_probe.sh <kb-root> <stem> [spine-slug ...]
#   e.g.  ./concept_probe.sh . 'warrant' sassanix/Warracker mage-os/module-rma
#
# Exit status is NOT the result — read the output. (66-D2.)
root="${1:-.}"; stem="$2"; shift 2 2>/dev/null
[ -z "$stem" ] && { echo "usage: $0 <kb-root> <stem> [spine-slug ...]"; exit 2; }

echo "=== 1. DENOMINATOR, constructed in code (66-D1) ==="
tot=$(grep -rhE '^#{1,6} ' --include=*.md "$root" | wc -l)
echo "    ATX heading lines in Markdown: $tot"

echo
echo "=== 2. STEM probe over headings (not a phrase list) ==="
hits=$(grep -rhiE "^#{1,6} .*${stem}" --include=*.md "$root" | wc -l)
echo "    headings matching stem '${stem}': $hits of $tot"
if [ "$hits" -gt 0 ]; then
  echo "    --- READ THESE. A plane is not virgin because a phrase missed it. ---"
  grep -rhiE "^#{1,6} .*${stem}" --include=*.md "$root" | sed 's/^/      /' | cut -c1-150
fi

echo
echo "=== 3. SPINE check — is the candidate already published? ==="
if [ "$#" -eq 0 ]; then
  echo "    (no spine slugs given; pass the repos you are about to nominate)"
else
  for s in "$@"; do
    f=$(grep -rl -- "$s" --include=*.md "$root" 2>/dev/null | tr '\n' ' ')
    if [ -n "$f" ]; then printf '    ALREADY PUBLISHED  %-44s -> %s\n' "$s" "$f"
    else printf '    new to this KB     %s\n' "$s"; fi
  done
fi

echo
echo "=== 4. VERDICT TEMPLATE — name the passes you checked, or do not claim virginity ==="
echo "    headings matched: $hits / $tot   |   state which passes you read, by heading, in the nomination."
