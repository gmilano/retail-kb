#!/usr/bin/env bash
# p85 — THE CORRECTED SWEEP. 85-D1: the 15-spelling list sealed in 85-P2 does NOT contain
# `license.txt` (lowercase), which is the WordPress/GPL ecosystem's single most common spelling.
# raw.githubusercontent.com is CASE-SENSITIVE: `LICENSE.txt` 404s on a repo that serves
# `license.txt` with HTTP 200 and 19,288 B of GNU GPL. 26 spellings, case variants included.
set -u
SPELLINGS="LICENSE LICENSE.md LICENSE.txt LICENCE LICENCE.md LICENCE.txt license license.md license.txt licence licence.md licence.txt License License.md License.txt Licence.txt LICENSE-MIT LICENSE.MIT MIT-LICENSE MIT-LICENSE.txt LICENSE-APACHE COPYING COPYING.txt COPYING.md NOTICE LICENSE-GPL"
printf 'slug\tspelling\tstatus\tbytes\tfamily\n'
while read -r slug; do
  [ -z "${slug:-}" ] && continue
  found=0
  for sp in $SPELLINGS; do
    curl -s -L -D "h.$$" -o "b.$$" --max-time 20 "https://raw.githubusercontent.com/${slug}/HEAD/${sp}" 2>/dev/null
    st=$(grep -E '^HTTP/' "h.$$" 2>/dev/null | tail -1 | tr -d '\r' | awk '{print $2}')
    [ "${st:-}" = "200" ] || continue
    b=$(stat -c%s "b.$$")
    # 85-D2 guard: a 200 with a ZERO-BYTE body is not a grant file. The .gitmodules probe found
    # six tracked, committed, EMPTY files behind HTTP 200 (git empty blob e69de29b...).
    [ "$b" -gt 0 ] || { printf '%s\t%s\t200_EMPTY_BODY\t0\t-\n' "$slug" "$sp"; continue; }
    fam=UNKNOWN
    grep -qiE 'Permission is hereby granted, free of charge' "b.$$" && fam=MIT
    grep -qiE 'Apache License' "b.$$" && fam=Apache-2.0
    grep -qiE 'GNU AFFERO' "b.$$" && fam=AGPL-3.0
    grep -qiE 'GNU GENERAL PUBLIC LICENSE' "b.$$" && [ "$fam" = UNKNOWN ] && fam=GPL
    grep -qiE 'GNU LESSER GENERAL PUBLIC' "b.$$" && fam=LGPL
    grep -qiE 'Redistribution and use in source and binary' "b.$$" && fam=BSD
    grep -qiE 'Mozilla Public License' "b.$$" && fam=MPL-2.0
    printf '%s\t%s\t200\t%s\t%s\n' "$slug" "$sp" "$b" "$fam"
    found=1; break
  done
  [ "$found" = 1 ] || printf '%s\t-\tNONE_AT_26_SPELLINGS\t-\t-\n' "$slug"
done
rm -f "h.$$" "b.$$"
