#!/bin/bash
# pass 68 — THE BODY PROBE. Implements Pattern P68-5 and rule 68-R1.
#
# WHY THIS EXISTS
# ---------------
# Pass 67 caught pass 66 certifying a worked plane as virgin, published the rule
# ("probe the CONCEPT -- stems and synonyms -- not a phrase list") and wrote
# p67-extended-warranty/concept_probe.sh to enforce it.
#
# Then pass 67 nominated the returns plane as never censused, on the strength of
# `reverse logistics` = 0 of 3,164 HEADINGS. The figure was exactly right. The plane
# had been censused 34 days earlier across all eight content files and all four
# regions, in six steps.
#
# concept_probe.sh greps `^#{1,6} .*stem`. A knowledge base writes its headings as
# narrative and its findings as PROSE. Pass 68 measured ten of fifteen plane terms
# returning 0 headings and non-zero body -- structurally unreachable by a heading
# probe AT ANY VOCABULARY.
#
#   67-R1 fixed the probe's VOCABULARY. 68-R1 fixes its SCOPE.
#
# On its first run this instrument stopped 12 already-published repositories and one
# already-published EU regulation from being republished as discoveries.
#
# 68-D8 -- READ THIS BEFORE CHOOSING A CONTROL TOKEN
# ---------------------------------------------------
# Pass 68 asserted `zzznosuchtermzzz` at 0/0, published that measurement, and broke its
# own control inside the same pass: the token now has 3 body hits in this repository and
# the probe reports it as a finding. A KB that documents its probes poisons every control
# string it writes down. GENERATE THE CONTROL FRESH PER RUN AND DO NOT PRINT IT:
#     ctl="qq$(head -c6 /dev/urandom | od -An -tx1 | tr -d ' \n')zz"
# Assert it at 0/0, record THAT IT WAS ASSERTED, and keep the token out of the commit.
#
# Usage:  ./body_probe.sh <kb-root> <term> [term ...]
#         ./body_probe.sh --spine <kb-root> <owner/repo> [owner/repo ...]
#
# Exit status is NOT the result -- read the output (66-D2).
set -u
mode=terms
if [ "${1:-}" = "--spine" ]; then mode=spine; shift; fi
root="${1:-.}"; shift || { echo "usage: $0 [--spine] <kb-root> <term|slug> ..."; exit 2; }
[ "$#" -eq 0 ] && { echo "usage: $0 [--spine] <kb-root> <term|slug> ..."; exit 2; }

if [ "$mode" = spine ]; then
  echo "=== SPINE CHECK -- is the candidate ALREADY in this KB? (68-R1 section 2)"
  echo "    Run this BEFORE writing a row, not after nominating."
  already=0; new=0
  for s in "$@"; do
    f=$(grep -rlF --include=*.md -- "$s" "$root" 2>/dev/null | tr '\n' ' ')
    if [ -n "$f" ]; then printf '    ALREADY PUBLISHED  %-56s -> %s\n' "$s" "$f"; already=$((already+1))
    else printf '    new to this KB     %s\n' "$s"; new=$((new+1)); fi
  done
  echo "    --- already=$already  new=$new   (pass 68 measured 12 already / 19 new on 31 candidates)"
  exit 0
fi

tot=$(grep -rhE --include=*.md '^#{1,6} ' "$root" | wc -l)
lines=$(cat $(find "$root" -name '*.md' -not -path '*/.git/*') 2>/dev/null | wc -l)
echo "=== DENOMINATORS, constructed in code (66-D1)"
printf '    ATX heading lines: %s      Markdown lines: %s\n' "$tot" "$lines"
echo
printf '    %-36s %7s %7s  %s\n' TERM HEAD BODY VERDICT
inv=0; held=0
for t in "$@"; do
  h=$(grep -rhiE --include=*.md "^#{1,6} .*$t" "$root" | wc -l)
  b=$(grep -rhiF --include=*.md "$t" "$root" | wc -l)
  if   [ "$b" -eq 0 ]; then v='true zero (term ABSENT, not invisible)'
  elif [ "$h" -eq 0 ]; then v='*** INVISIBLE to a heading probe ***'; inv=$((inv+1)); held=$((held+1))
  else v=$(python3 -I -c "print(f'visible, body undercounted {$b/$h:.1f}x')"); held=$((held+1)); fi
  printf '    %-36s %7s %7s  %s\n' "$t" "$h" "$b" "$v"
done
echo
echo "=== PREVALENCE -- scoped to terms the KB ACTUALLY HOLDS (68-D7)"
echo "    68-D7: a term the KB does not hold CANNOT be invisible, it is ABSENT."
echo "    Pass 68 sealed this prevalence over ALL terms and lost the slot at 4/12=33.3%;"
echo "    scoped to the 6 terms the KB held it was 4/6=66.7%. Scope the denominator."
if [ "$held" -gt 0 ]; then
  python3 -I -c "print(f'    invisible: $inv of $held held terms = {100*$inv/$held:.1f}%')"
else
  echo "    invisible: 0 of 0 held terms = NOT MEASURABLE (no term is held; refuse a verdict)"
fi
echo
echo "=== READ THE NON-ZEROS (127-R4). A count is not a finding."
for t in "$@"; do
  b=$(grep -rhiF --include=*.md "$t" "$root" | wc -l)
  [ "$b" -eq 0 ] && continue
  echo "    --- $t"
  grep -rniF --include=*.md "$t" "$root" | head -3 | cut -c1-150 | sed 's/^/      /'
done
