#!/usr/bin/env bash
# p81: the ordered reader's STATED BOUND. agpl_test_v3.sh works on a 60-line head window.
# GPL-3.0 itself NAMES the GNU Affero General Public License in its section 13 (near line 540).
# So the reader is correct only while the window is SHORTER than the distance to that reference.
# This measures where it breaks, instead of asserting that it does not.
set -uo pipefail
for w in 20 60 200 400 600 2000; do
  a=0; g=0
  for f in gnu_bodies/*; do
    h=$(head -$w "$f")
    if   echo "$h" | grep -qi 'Mozilla Public License'; then :
    elif echo "$h" | grep -qiE 'GNU AFFERO GENERAL PUBLIC LICENSE'; then a=$((a+1)); continue
    fi
    echo "$h" | grep -qiE 'GNU GENERAL PUBLIC LICENSE' && g=$((g+1))
  done
  printf 'window=%-5s AGPL=%-4s GPL=%s\n' "$w" "$a" "$g"
done
