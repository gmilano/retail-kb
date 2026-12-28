#!/usr/bin/env bash
# p81 instrument 3 -- the AGPL discriminator, PATCHED and UNPATCHED, run as a PAIR.
# Pass 79 published: "the phrase that distinguishes AGPL-3.0 is 'remote network interaction'".
# 80-D4: run as published it is CASE-SENSITIVE and returns a FALSE ZERO -- the phrase occurs in
# AGPL-3.0 only at line 540, as the Title-Case heading
#   "13. Remote Network Interaction; Use with the GNU General Public License."
# Running both and printing BOTH columns is the control: the pair is the measurement, not the fix.
#
# Usage: agpl_test.sh <bodyfile>  -> TSV: sensitive insensitive title_class
set -uo pipefail
f="$1"
s=$(grep -c 'remote network interaction' "$f" 2>/dev/null || true)
i=$(grep -ic 'remote network interaction' "$f" 2>/dev/null || true)
# 81-D1 (caught by control C7 BEFORE any measurement, and it is this KB's OWN documented trap
# reproduced in new code): MPL-2.0 NAMES the GNU Affero GPL in its section 1.12, so a search for
# "GNU AFFERO GENERAL PUBLIC LICENSE" ANYWHERE in the head of a file calls every MPL-2.0 body AGPL.
# A licence names ITSELF on its FIRST non-empty line. Read exactly that, anchored at line start.
t=$(grep -m1 -v '^[[:space:]]*$' "$f" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')
echo "$t" | grep -qiE '^GNU (AFFERO |LESSER )?GENERAL PUBLIC LICENSE' || t="__NOT_SELF_NAMED__ $t"
case "${t^^}" in
  *AFFERO*) c="AGPL" ;;
  *LESSER*) c="LGPL" ;;
  *GENERAL\ PUBLIC*) c="GPL" ;;
  *) c="NOT-GNU" ;;
esac
printf '%s\t%s\t%s\t%s\n' "$s" "$i" "$c" "$t"
