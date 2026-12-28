#!/usr/bin/env bash
# p81 instrument 3c -- the AGPL discriminator, THIRD attempt, and the first one that is right in
# BOTH directions. The two earlier attempts are kept in this directory, not deleted, because the
# pass's finding is the PAIR of errors:
#   81-D1  title matched ANYWHERE in the head  -> every MPL-2.0 body called AGPL (MPL 1.12 NAMES
#          the Affero GPL). FALSE POSITIVE. Caught by control C7 before any measurement.
#   81-D6  title anchored to the FIRST non-empty line -> 8 of 65 real AGPL bodies called NOT-GNU,
#          because a project name or copyright line precedes the licence title. FALSE NEGATIVE.
#          Caught by the case-insensitive network-clause test disagreeing with the title class.
# The rule that is right in both directions was ALREADY PUBLISHED IN THIS KB, in prose, in
# repos/foundations.md: "Any pattern order that tests `GNU Affero` before `Mozilla Public License`
# misreads every MPL-2.0 file in existence as AGPL." ORDER THE PATTERNS. Mozilla is tested FIRST.
set -uo pipefail
f="$1"
head -60 "$f" > /tmp/.p81head.$$
cls=UNKNOWN
if   grep -qi 'Mozilla Public License'                 /tmp/.p81head.$$; then cls=MPL
elif grep -qiE 'GNU AFFERO GENERAL PUBLIC LICENSE'     /tmp/.p81head.$$; then cls=AGPL
elif grep -qiE 'GNU LESSER GENERAL PUBLIC LICENSE'     /tmp/.p81head.$$; then cls=LGPL
elif grep -qiE 'GNU GENERAL PUBLIC LICENSE'            /tmp/.p81head.$$; then cls=GPL
elif grep -qiE 'Apache License'                        /tmp/.p81head.$$; then cls=APACHE
fi
rm -f /tmp/.p81head.$$
# second, INDEPENDENT axis: the operative network clause, case-insensitive (the 80-D4 patch)
net=$(grep -ic 'remote network interaction' "$f" 2>/dev/null || true)
agree=$([ "$cls" = "AGPL" ] && [ "$net" -gt 0 ] && echo AGREE || { [ "$cls" != "AGPL" ] && [ "$net" -eq 0 ] && echo AGREE || echo DISAGREE; })
printf '%s\t%s\t%s\n' "$cls" "$net" "$agree"
