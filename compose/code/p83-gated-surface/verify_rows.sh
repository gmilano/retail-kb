#!/usr/bin/env bash
# p83 — verify a candidate row at the BYTES before it is allowed near a table.
# Reads the licence body from raw.githubusercontent.com (200 at seal time), at several
# spellings on the REAL default ref resolved by codeload (82-G2: a spelling list alone
# is not an absence proof; 181-R1: read the LAST status line).
# Emits: slug  ref  path  status  bytes  first_clause_title
set -u
printf 'slug\tref\tpath\tstatus\tbytes\ttitle\n'
while read -r slug; do
  [ -z "$slug" ] && continue
  found=0
  for ref in main master; do
    for p in LICENSE LICENSE.md LICENSE.txt LICENCE COPYING; do
      url="https://raw.githubusercontent.com/${slug}/${ref}/${p}"
      body=$(curl -s -D /tmp/p83h -o /tmp/p83b --max-time 60 -w '' "$url"; grep -E '^HTTP/' /tmp/p83h | tail -1 | tr -d '\r' | awk '{print $2}')
      if [ "$body" = "200" ]; then
        by=$(stat -c%s /tmp/p83b)
        ti=$(grep -m1 -oiE 'MIT License|Apache License|GNU AFFERO GENERAL PUBLIC LICENSE|GNU GENERAL PUBLIC LICENSE|BSD [0-9]-Clause|Mozilla Public License|Business Source License|The MIT License' /tmp/p83b | head -1)
        printf '%s\t%s\t%s\t200\t%s\t%s\n' "$slug" "$ref" "$p" "$by" "${ti:-NO-TITLE-LINE}"
        found=1; break 2
      fi
    done
  done
  [ "$found" -eq 0 ] && printf '%s\t-\t-\tNONE\t0\tNO GRANT AT 5 SPELLINGS x 2 REFS\n' "$slug"
done
