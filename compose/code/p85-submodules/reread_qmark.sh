#!/usr/bin/env bash
# p85 — nomination (2) of pass 81, UNPAID FOR FOUR PASSES, paid here at the scope this KB actually has:
# RE-READ EVERY ROW THIS KB PUBLISHES WITH A BARE `?` IN ITS LICENCE CELL.
# The population is 5 distinct slugs, enumerated by grep over the 8 content files at seal time
# (qmark_rows.txt). `?` is this KB telling a reader "unknown", which is a different claim from
# "unlicensed" — and the rows have never been re-read.
# 15 grant-file spellings, because pass 74 lost 31 licences to a one-spelling sweep and pass 80's
# "14-spelling absence" was a wrong branch.
set -u
SPELLINGS="LICENSE LICENSE.md LICENSE.txt LICENCE LICENCE.md license LICENSE-MIT LICENSE.MIT COPYING COPYING.txt MIT-LICENSE MIT-LICENSE.txt LICENSE-APACHE NOTICE license.md"
printf 'slug\tspelling\tstatus\tbytes\tfamily\n'
while read -r slug; do
  [ -z "${slug:-}" ] && continue
  found=0
  for sp in $SPELLINGS; do
    curl -s -L -D "h.$$" -o "b.$$" --max-time 25 "https://raw.githubusercontent.com/${slug}/HEAD/${sp}" 2>/dev/null
    st=$(grep -E '^HTTP/' "h.$$" 2>/dev/null | tail -1 | tr -d '\r' | awk '{print $2}')
    [ "${st:-}" = "200" ] || continue
    b=$(stat -c%s "b.$$")
    fam=UNKNOWN
    grep -qiE 'Permission is hereby granted, free of charge' "b.$$" && fam=MIT
    grep -qiE 'Apache License' "b.$$" && fam=Apache-2.0
    grep -qiE 'GNU GENERAL PUBLIC LICENSE' "b.$$" && fam=GPL
    grep -qiE 'GNU AFFERO' "b.$$" && fam=AGPL-3.0
    grep -qiE 'Redistribution and use in source and binary' "b.$$" && fam=BSD
    grep -qiE 'Mozilla Public License' "b.$$" && fam=MPL-2.0
    printf '%s\t%s\t200\t%s\t%s\n' "$slug" "$sp" "$b" "$fam"
    found=1; break
  done
  [ "$found" = 1 ] || printf '%s\t-\tNONE_AT_15_SPELLINGS\t-\t-\n' "$slug"
done
rm -f "h.$$" "b.$$"
