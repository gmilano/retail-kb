#!/usr/bin/env bash
# p85 — 85-P6: when THIS KB writes `MIT` or `Apache-2.0` in a licence cell, is the body behind it a
# complete grant? Walks mit_apache_slugs.txt in sort -u order and takes the FIRST 25 that answer 200
# on a grant file, exactly as the seal declared. Spellings per 85-D1 (case-sensitive channel).
set -u
SPELLINGS="LICENSE LICENSE.md LICENSE.txt license.txt LICENSE-MIT COPYING LICENSE-APACHE"
printf 'slug\tspelling\tbytes\tfamily\tgrant\tsublicense\tsell\tnotice\tas_is\tliability\tclauses6\n'
n=0
while read -r slug; do
  [ "$n" -ge 25 ] && break
  [ -z "${slug:-}" ] && continue
  for sp in $SPELLINGS; do
    curl -s -L -D "h.$$" -o "b.$$" --max-time 20 "https://raw.githubusercontent.com/${slug}/HEAD/${sp}" 2>/dev/null
    st=$(grep -E '^HTTP/' "h.$$" 2>/dev/null | tail -1 | tr -d '\r' | awk '{print $2}')
    [ "${st:-}" = "200" ] || continue
    b=$(stat -c%s "b.$$"); [ "$b" -gt 0 ] || continue
    fam=$(./family.sh "b.$$")
    case "$fam" in
      MIT)
        g=$(grep -ciE 'Permission is hereby granted, free of charge' "b.$$")
        s=$(grep -ciE 'sublicense' "b.$$")
        l=$(grep -ciE 'and/or sell|to sell copies' "b.$$")
        o=$(grep -ciE 'above copyright notice and this permission notice' "b.$$")
        a=$(grep -ciE 'AS IS., WITHOUT WARRANTY' "b.$$")
        q=$(grep -ciE 'IN NO EVENT SHALL' "b.$$") ;;
      Apache-2.0)
        g=$(grep -ciE 'Grant of Copyright License' "b.$$")
        s=$(grep -ciE 'Grant of Patent License' "b.$$")
        l=$(grep -ciE 'prepare Derivative Works|reproduce, prepare' "b.$$")
        o=$(grep -ciE 'You must give any other recipients|Redistribution' "b.$$")
        a=$(grep -ciE 'AS IS. BASIS|AS IS" BASIS' "b.$$")
        q=$(grep -ciE 'Limitation of Liability' "b.$$") ;;
      *) g=0; s=0; l=0; o=0; a=0; q=0 ;;
    esac
    c=0; for v in $g $s $l $o $a $q; do [ "$v" -gt 0 ] && c=$((c+1)); done
    printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$slug" "$sp" "$b" "$fam" "$g" "$s" "$l" "$o" "$a" "$q" "$c"
    n=$((n+1)); break
  done
done
rm -f "h.$$" "b.$$"
