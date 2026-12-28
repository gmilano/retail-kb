#!/usr/bin/env bash
# C4: rows are GENERATED here, never typed. Licence is read at the BYTES, not from the badge.
set -u
SL=compose/code/p78-suffixed-family/rows_to_verify.txt
OUT=compose/code/p78-suffixed-family/verified_rows.tsv
: > "$OUT"
while read -r slug; do
  [ -z "$slug" ] && continue
  meta=$(gh api -X GET search/repositories -f q="repo:${slug}" -f per_page=1 \
     --jq '.items[0] | [(.stargazers_count|tostring),(.license.spdx_id // "NONE"),.pushed_at[0:10],.default_branch,(.description//""|gsub("\t";" ")|.[0:120])] | @tsv' 2>/dev/null)
  [ -z "$meta" ] && { printf '%s\tNOTFOUND\n' "$slug" >> "$OUT"; continue; }
  stars=$(echo "$meta"|cut -f1); badge=$(echo "$meta"|cut -f2); pushed=$(echo "$meta"|cut -f3)
  br=$(echo "$meta"|cut -f4);    desc=$(echo "$meta"|cut -f5)
  # find the licence file by probing spellings at the repo's OWN default branch
  found=""; bytes=""; firstline=""
  for p in LICENSE LICENSE.md LICENSE.txt LICENCE COPYING LICENSE-MIT LICENSE-APACHE license; do
    body=$(curl -s --max-time 20 "https://raw.githubusercontent.com/${slug}/${br}/${p}")
    code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 20 "https://raw.githubusercontent.com/${slug}/${br}/${p}")
    if [ "$code" = "200" ]; then
      found="$p"; bytes=$(printf '%s' "$body" | wc -c)
      firstline=$(printf '%s' "$body" | tr -d '\r' | grep -m1 -v '^[[:space:]]*$' | sed 's/^[[:space:]]*//' | cut -c1-58)
      break
    fi
  done
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' \
    "$slug" "$stars" "$badge" "$pushed" "${found:-NO-GRANT-FILE}" "${bytes:-0}" "${firstline:-—}" "$desc" >> "$OUT"
  sleep 1
done < "$SL"
# C3: figures computed after the loop, from the file.
echo "rows verified: $(wc -l < "$OUT")"
echo "no grant file: $(awk -F'\t' '$5=="NO-GRANT-FILE"' "$OUT" | wc -l)"
echo "badge vs bytes disagreements to inspect: $(awk -F'\t' '$3=="NONE" || $3=="NOASSERTION"' "$OUT" | wc -l)"
