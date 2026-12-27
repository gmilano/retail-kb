#!/bin/bash
# pass 71 -- THE FACTORY'S NAMING GRAMMAR, TESTED AGAINST THIS KB'S OWN PUBLISHED SLUGS.
#
# WHY THIS EXISTS
# ---------------
# Pass 70 found an 88-account factory whose repository names are a matrix:
#     r<NN>-<upstream-owner>-<upstream-repo>-<vertical>
# e.g. MoonWeaponsmith/r19-iannuttall-claude-agents-ecommerce
#      BanSailmakerDitch/r16-voltagent-awesome-agent-skills-ecommerce
# ~18 upstreams x 5 verticals (security, seo, datascience, devops, ecommerce).
#
# 71-P1 asks whether any of that grammar has ever been PUBLISHED AS A ROW BY THIS KB.
#
# 69-D2 IS THE WHOLE POINT OF THE CONTROL BLOCK BELOW: on a probe expected to return zero,
# a negative control proves nothing. Only a POSITIVE control -- a string known to match --
# proves the matcher is alive. A zero from an untested regex is indistinguishable from a
# zero from a broken one, and pass 70's 69-D2 and pass 69's 70-D4-family defects are both
# this shape.
#
# 70-D4 also applies in reverse here: the grammar is NARROW on purpose. It is not a
# "slop detector". It matches ONE factory's output and says nothing about any other.
#
# Usage: ./naming_grammar.sh <ref> [file ...]
set -u
GRAMMAR='^[A-Za-z0-9_.-]+/r[0-9]{1,3}-[A-Za-z0-9_.-]+-(ecommerce|security|seo|datascience|devops)$'
LOOSE='^[A-Za-z0-9_.-]+/r[0-9]{1,3}-[A-Za-z0-9_.-]{6,}$'

echo "# GRAMMAR (strict, vertical-anchored): $GRAMMAR"
echo "# GRAMMAR (loose, r<NN>- prefix only):  $LOOSE"
echo

echo "## POSITIVE CONTROLS -- asserted BEFORE any zero below is believed (69-D2)"
pc=0; pf=0
for t in 'MoonWeaponsmith/r19-iannuttall-claude-agents-ecommerce' \
         'BanSailmakerDitch/r16-voltagent-awesome-agent-skills-ecommerce' \
         'SomeAccount/r7-upstream-thing-security'; do
  if printf '%s\n' "$t" | grep -qE "$GRAMMAR"; then echo "  MATCH   $t"; pc=$((pc+1));
  else echo "  ** FAIL ** $t  <- matcher is broken, every zero below is void"; pf=$((pf+1)); fi
done
echo "## NEGATIVE CONTROLS -- real published slugs that must NOT match"
nc=0; nf=0
for t in 'woocommerce/woocommerce' 'medusajs/medusa' 'r2d2/retail-agent-ecommerce'; do
  if printf '%s\n' "$t" | grep -qE "$GRAMMAR"; then echo "  ** FAIL ** $t  <- false positive"; nf=$((nf+1));
  else echo "  no-match $t"; nc=$((nc+1)); fi
done
echo "--- controls: positive $pc/3 negative $nc/3   (failures: pos=$pf neg=$nf)"
[ "$pf" -gt 0 ] && { echo "!! ABORT: positive control failed, result is NOT MEASURABLE"; exit 2; }
echo

ref="${1:?need a ref}"; shift
here="$(cd "$(dirname "$0")" && pwd)"
pop=$("$here/slugs_at_ref.sh" "$ref" "${@:-agents/top.md}")
n=$(printf '%s\n' "$pop" | grep -c .)
echo "## POPULATION: $n distinct published slugs at ref $ref   [unit: repository slugs]"
echo
echo "## STRICT MATCHES"
sm=$(printf '%s\n' "$pop" | grep -E "$GRAMMAR" || true)
printf '%s\n' "${sm:-  (none)}"
echo "   strict matches = $(printf '%s\n' "$sm" | grep -c . )"
echo
echo "## LOOSE MATCHES (r<NN>- prefix, any tail -- a WIDER net, reported separately)"
lm=$(printf '%s\n' "$pop" | grep -E "$LOOSE" || true)
printf '%s\n' "${lm:-  (none)}"
echo "   loose matches = $(printf '%s\n' "$lm" | grep -c . )"
