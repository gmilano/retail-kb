#!/usr/bin/env bash
# p80 fetch.sh — read every candidate grant AT THE BYTES. Paths come from the tarball
# ENUMERATION (filtered.tsv), never from a spelling guess list.
set -uo pipefail
: > fetched.tsv
while IFS=$'\t' read -r slug branch path; do
  out="bodies/$(echo "${slug}__${path}" | tr '/' '_')"
  code=$(curl -s -o "$out" -w '%{http_code}' --max-time 30 \
     "https://raw.githubusercontent.com/$slug/$branch/$path" </dev/null)
  if [ "$code" = "200" ]; then
    n=$(wc -c < "$out")
    title=$(head -5 "$out" | tr -d '\r' | grep -m1 -oiE '(MIT|Apache|BSD|GPL|Mozilla|ISC|Business Source|Commercial|Proprietary|Elastic)[^ ]*.{0,34}' | head -1)
    printf '%s\t%s\t%s\t%s\t%s\n' "$slug" "$path" "$n" "$code" "${title:-<no title line>}" >> fetched.tsv
  else
    rm -f "$out"
    printf '%s\t%s\t0\t%s\t-\n' "$slug" "$path" "$code" >> fetched.tsv
  fi
done < targets.tsv
echo "status tally:"; cut -f4 fetched.tsv | sort | uniq -c
