#!/usr/bin/env bash
# p80 verify.sh — existence by ls-remote, grant by reading the body. 14 spellings,
# including license.txt (lower-case .txt, the spelling 78-D1 omitted and which
# frappe/erpnext actually uses) and license.md.
set -uo pipefail
SPELL=(LICENSE LICENSE.md LICENSE.txt license license.md license.txt LICENCE LICENCE.md
       COPYING COPYING.md LICENSE-MIT LICENSE-APACHE LICENSE.rst NOTICE)
: > verified.tsv; : > probes.tsv
while IFS=$'\t' read -r slug branch; do
  if git ls-remote --exit-code "https://github.com/$slug" HEAD >/dev/null 2>&1; then ex=EXISTS; else ex=NO-REMOTE; fi
  hit=""; hn=0
  for sp in "${SPELL[@]}"; do
    out="bodies/$(echo "${slug}__${sp}" | tr '/' '_')"
    code=$(curl -s -o "$out" -w '%{http_code}' --max-time 25 "https://raw.githubusercontent.com/$slug/$branch/$sp" </dev/null)
    printf '%s\t%s\t%s\n' "$slug" "$sp" "$code" >> probes.tsv
    if [ "$code" = "200" ]; then
      n=$(wc -c < "$out")
      t=$(head -4 "$out" | tr -d '\r' | grep -m1 -oiE '(MIT|Apache|BSD|GPL|Mozilla|ISC|Business Source|Commercial|Proprietary)[^ ]*.{0,26}' | head -1)
      hit="$hit${hit:+; }$sp=${n}B:${t:-<no-title>}"; hn=$((hn+1))
    else rm -f "$out"; fi
  done
  printf '%s\t%s\t%s\t%s\n' "$slug" "$ex" "$hn" "${hit:-NO-GRANT-AT-14-SPELLINGS}" >> verified.tsv
done < verify.tsv
echo "probes: $(wc -l < probes.tsv)"; echo "status tally:"; cut -f3 probes.tsv | sort | uniq -c
