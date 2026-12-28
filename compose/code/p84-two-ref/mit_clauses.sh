#!/usr/bin/env bash
# p84 — read an MIT/Apache body and report WHICH CANONICAL CLAUSES ARE PRESENT.
# NOT a length test: pass 83 retired byte length as a licence identity for the THIRD time and said
# stop testing it. This tests CLAUSE PRESENCE, which is a different property and the one that
# decides whether a studio can ship the output (pass 69 found an MIT with the warranty disclaimer
# DELETED; pass 79 found one with the word "software" removed; pass 76 found a "MIT" that forbids
# selling the software).
set -u
printf 'slug\tbytes\tpermission_grant\tsublicense\tsell\tnotice_clause\tAS_IS\tno_liability\tappended_tail\n'
while read -r slug; do
  [ -z "${slug:-}" ] && continue
  curl -s -L -D h.tmp -o b.tmp --max-time 60 "https://raw.githubusercontent.com/${slug}/HEAD/LICENSE"
  st=$(grep -E '^HTTP/' h.tmp | tail -1 | tr -d '\r' | awk '{print $2}')
  [ "${st:-}" = "200" ] || { printf '%s\tNO_200\t-\t-\t-\t-\t-\t-\t-\n' "$slug"; continue; }
  b=$(stat -c%s b.tmp)
  g=$(grep -ciE 'Permission is hereby granted, free of charge' b.tmp)
  s=$(grep -ciE 'sublicense' b.tmp)
  l=$(grep -ciE 'and/or sell|to sell copies' b.tmp)
  n=$(grep -ciE 'above copyright notice and this permission notice' b.tmp)
  a=$(grep -ciE 'AS IS., WITHOUT WARRANTY|AS IS" BASIS' b.tmp)
  q=$(grep -ciE 'IN NO EVENT SHALL|LIMITATION OF LIABILITY' b.tmp)
  # the tail: the LAST non-blank line. A canonical MIT ends in the liability sentence; a canonical
  # Apache-2.0 ends in "limitations under the License." Anything else is an APPENDED TERM.
  tail_line=$(grep -vE '^[[:space:]]*$' b.tmp | tail -1 | tr -d '\r' | cut -c1-58)
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$slug" "$b" "$g" "$s" "$l" "$n" "$a" "$q" "$tail_line"
done
