#!/usr/bin/env bash
# p86 — THE EXPANDED SWEEP. 86-D4: the CORRECTED 26-spelling list of pass 85 (itself the patch for
# 85-D1) STILL misses `LICENSE-2.0.txt`, the Apache-2.0 distribution convention, which returns
# HTTP 200 on snowplow repositories the 26-list filed as NONE_AT_26_SPELLINGS. 85-D1 reproduces
# in the very instrument written to fix it. 41 spellings; the 15 new ones are marked NEW below.
set -u
SPELLINGS="LICENSE LICENSE.md LICENSE.txt LICENCE LICENCE.md LICENCE.txt license license.md license.txt licence licence.md licence.txt License License.md License.txt Licence.txt LICENSE-MIT LICENSE.MIT MIT-LICENSE MIT-LICENSE.txt LICENSE-APACHE COPYING COPYING.txt COPYING.md NOTICE LICENSE-GPL LICENSE-2.0.txt LICENSE-2.0 LICENSE.rst LICENSE.html COPYRIGHT COPYRIGHT.txt UNLICENSE UNLICENSE.txt LICENSE-BSD LICENSE-APACHE-2.0 Apache-2.0.txt license-2.0.txt COPYING.LESSER COPYING.GPL LICENSE.code"
classify() {
  head -40 "$1" | grep -v '^[[:space:]]*$' | head -24 > "t.$$"
  grep -qiE 'GNU AFFERO GENERAL PUBLIC LICENSE' "t.$$" && { echo AGPL; return; }
  grep -qiE 'GNU LESSER GENERAL PUBLIC LICENSE' "t.$$" && { echo LGPL; return; }
  grep -qiE 'GNU GENERAL PUBLIC LICENSE' "t.$$" && { echo GPL; return; }
  grep -qiE 'Mozilla Public License' "t.$$" && { echo MPL; return; }
  grep -qiE 'Apache License' "t.$$" && { echo Apache-2.0; return; }
  grep -qiE 'Permission is hereby granted, free of charge' "t.$$" && { echo MIT; return; }
  grep -qiE 'Redistribution and use in source and binary' "t.$$" && { echo BSD; return; }
  grep -qiE 'Creative Commons|CC BY' "t.$$" && { echo CC; return; }
  grep -qiE 'This is free and unencumbered software' "t.$$" && { echo Unlicense; return; }
  grep -qiE 'ISC License|Internet Systems Consortium' "t.$$" && { echo ISC; return; }
  grep -qiE 'Server Side Public License' "t.$$" && { echo SSPL; return; }
  grep -qiE 'Business Source License' "t.$$" && { echo BUSL; return; }
  grep -qiE 'Snowplow (Limited Use|Community)' "t.$$" && { echo SNOWPLOW_LUL; return; }
  echo UNKNOWN
}
printf 'slug\tspelling\tstatus\tbytes\tfamily\n'
while read -r slug; do
  [ -z "${slug:-}" ] && continue
  found=0
  for sp in $SPELLINGS; do
    curl -s -L -D "h.$$" -o "b.$$" --max-time 20 "https://raw.githubusercontent.com/${slug}/HEAD/${sp}" 2>/dev/null
    st=$(grep -E '^HTTP/' "h.$$" 2>/dev/null | tail -1 | tr -d '\r' | awk '{print $2}')
    [ "${st:-}" = "200" ] || continue
    b=$(stat -c%s "b.$$"); [ "$b" -gt 0 ] || { printf '%s\t%s\t200_EMPTY_BODY\t0\t-\n' "$slug" "$sp"; continue; }
    printf '%s\t%s\t200\t%s\t%s\n' "$slug" "$sp" "$b" "$(classify "b.$$")"; found=1; break
  done
  [ "$found" = 1 ] || printf '%s\t-\tNONE_AT_41_SPELLINGS\t-\t-\n' "$slug"
done
rm -f "h.$$" "b.$$" "t.$$"
