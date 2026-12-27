#!/bin/bash
# pass 70 — THE SPINE CHECK, WITH THE OWNER AXIS.  Pays nomination 1 of pass 69 section 9.
#
# WHY THIS EXISTS
# ---------------
# `p68-returns/body_probe.sh --spine` matches SLUGS. Pass 69 ran it on 19 candidates and
# got 1 already / 18 new -- then asked the same question of OWNERS and got 6 of 7 already
# present. A plane can be censused at the level of subject, fresh at the level of
# artefact, and stale at the level of owner; the slug axis sees one of the three.
#
#   69-P1's refutation IS this instrument's specification.
#
# p68-returns/body_probe.sh is deliberately NOT edited: it is the artefact pass 69's
# finding is about, and this KB re-measures rather than rewrites its own history.
#
# 70-R0 -- WHY THIS TAKES A COMMIT, NOT A WORKING TREE
# ----------------------------------------------------
# Pass 69 published seven owner figures. Re-measured at pass-70 start, FOUR had moved,
# and every new occurrence sat inside pass 69's OWN appended sections: `leogregianin`
# went 0 -> 3 because pass 69 published it. A measurement whose denominator is this
# repository is invalidated by the act of publishing it.
#
#   So the corpus is addressed by REF, with `git grep` at a pinned commit, and the ref is
#   printed in the output. A spine check run against a dirty working tree is unfalsifiable.
#
# Usage: ./spine_owner.sh <ref> <owner/repo> [owner/repo ...]
set -u
ref="${1:?usage: $0 <ref> <owner/repo>...}"; shift
echo "=== SPINE CHECK, TWO AXES, pinned at ref ${ref}  ($(git log -1 --format=%ad --date=short "$ref"))"
printf '%-50s %-26s %s\n' 'CANDIDATE' 'SLUG AXIS' 'OWNER AXIS  [unit: files at this ref]'
sa=0; sn=0; oa=0; on=0
for s in "$@"; do
  o="${s%%/*}"
  sf=$(git grep -l -F -- "$s" "$ref" -- '*.md' 2>/dev/null | wc -l)
  of=$(git grep -l -F -- "github.com/$o/" "$ref" -- '*.md' 2>/dev/null | wc -l)
  if [ "$sf" -gt 0 ]; then st="ALREADY ($sf files)"; sa=$((sa+1)); else st='new'; sn=$((sn+1)); fi
  if [ "$of" -gt 0 ]; then ot="ALREADY ($of files)"; oa=$((oa+1)); else ot='new'; on=$((on+1)); fi
  printf '%-50s %-26s %s\n' "$s" "$st" "$ot"
done
echo "--- slug axis:  already=$sa  new=$sn"
echo "--- owner axis: already=$oa  new=$on"
echo "--- 70-P1 is HIT iff owner-already ($oa) > slug-already ($sa)"
