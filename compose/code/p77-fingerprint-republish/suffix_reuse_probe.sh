#!/usr/bin/env bash
# Pass 77: 77-P2 (suffixed dual-licence family) and 77-P6 (REUSE spellings).
# Population NAMED in the seal: first 120 distinct slugs in byte order from norm_final.tsv. GENERATED.
set -u
NF=compose/code/p73-ellipsis-class/norm_final.tsv
OUT="${1:?usage: suffix_reuse_probe.sh OUTFILE}"
: > "$OUT"
# branch per slug, taken from the row itself (never guessed)
awk -F'\t' '{if(!seen[$1]++) print $1"\t"$2}' "$NF" | head -120 > /tmp/.p77pop.$$
echo "population size: $(wc -l < /tmp/.p77pop.$$) slugs" >&2
while IFS=$'\t' read -r slug branch; do
  for p in LICENSE-APACHE LICENSE-MIT LICENSE-BSD LICENSE-APACHE-2.0 LICENSE-MIT.md .reuse/dep5 REUSE.toml; do
    code=$(curl -s -D - -o /dev/null --max-time 20 \
      "https://raw.githubusercontent.com/$slug/$branch/$p" 2>/dev/null \
      | grep -E '^HTTP' | tail -1 | awk '{print $2}')
    printf '%s\t%s\t%s\t%s\n' "$slug" "$branch" "$p" "${code:-ERR}" >> "$OUT"
  done
done < /tmp/.p77pop.$$
rm -f /tmp/.p77pop.$$
echo "probes: $(wc -l < "$OUT")" >&2
