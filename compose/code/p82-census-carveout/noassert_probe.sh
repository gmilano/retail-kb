#!/usr/bin/env bash
set -uo pipefail
printf 'slug\tfound_path\tstatus\tbytes\tverdict\n'
while read -r slug; do
  found=""; st=""; by=0
  for ref in main master; do
    for p in LICENSE LICENSE.md LICENSE.txt LICENCE LICENCE.md COPYING COPYING.txt license license.md LICENSE-MIT; do
      s=$(curl -s -D - -o body.tmp --max-time 20 "https://raw.githubusercontent.com/${slug}/${ref}/${p}" 2>/dev/null | grep -i '^HTTP/' | tail -1 | awk '{print $2}')
      if [ "$s" = "200" ]; then found="$ref/$p"; st=200; by=$(wc -c < body.tmp); cp body.tmp "na_${slug//\//__}"; break 2; fi
    done
  done
  if [ -z "$found" ]; then printf '%s\t-\tNONE\t0\tNO GRANT FILE AT ANY SPELLING\n' "$slug"
  else
    v=OPEN
    grep -qiE 'all rights reserved|proprietary|prohibid|queda estrictamente|no se permite' "na_${slug//\//__}" && v='REVIEW: restrictive terms present'
    grep -qiE 'commercial licen|enterprise edition|business source|dual licens' "na_${slug//\//__}" && v='CARVE-OUT/commercial clause'
    printf '%s\t%s\t%s\t%s\t%s\n' "$slug" "$found" "$st" "$by" "$v"
  fi
done < noassert_population.tsv
