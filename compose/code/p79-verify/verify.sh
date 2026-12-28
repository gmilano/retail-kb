#!/usr/bin/env bash
# p79 verify.sh — read every licence AT THE BYTES before publishing a row.
# Spelling list includes `license.md` (lower-case) — the spelling 78-D1 omitted, which
# made that pass report an absence that was a spelling gap, not a missing grant.
set -uo pipefail
SPELL=(LICENSE LICENSE.md LICENSE.txt license license.md license.txt LICENCE LICENCE.md
       COPYING COPYING.md LICENSE-MIT LICENSE-APACHE LICENSE.rst NOTICE)
: > probes.tsv; : > found.tsv
while IFS=$'\t' read -r slug branch; do
  hit=0
  for sp in "${SPELL[@]}"; do
    code=$(curl -s -o "bodies/${slug//\//__}__${sp}" -w '%{http_code}' --max-time 25 \
      "https://raw.githubusercontent.com/$slug/$branch/$sp")
    printf '%s\t%s\t%s\t%s\n' "$slug" "$branch" "$sp" "$code" >> probes.tsv
    if [ "$code" = "200" ]; then
      b="bodies/${slug//\//__}__${sp}"; n=$(wc -c < "$b")
      title=$(head -3 "$b" | tr -d '\r' | grep -m1 -oiE '(MIT|Apache|BSD|GPL|Mozilla|ISC|Business Source)[^ ]*.{0,28}' | head -1)
      printf '%s\t%s\t%s\t%s\t%s\n' "$slug" "$branch" "$sp" "$n" "${title:-<no title line>}" >> found.tsv
      hit=1
    else rm -f "bodies/${slug//\//__}__${sp}"; fi
  done
  [ "$hit" = 0 ] && printf '%s\t%s\tNO-GRANT-AT-%s-SPELLINGS\t0\t-\n' "$slug" "$branch" "${#SPELL[@]}" >> found.tsv
done
echo "probes: $(wc -l < probes.tsv)  |  status tally:"; cut -f4 probes.tsv | sort | uniq -c
