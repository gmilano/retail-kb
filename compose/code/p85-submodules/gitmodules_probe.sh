#!/usr/bin/env bash
# p85 — nomination (1) of pass 85, 🥇🥇: does the PUBLISHED tier carry submodules?
# A submodule is a directory with NOTHING IN IT (84-G2 / Pattern P84-4). No path count reveals one.
# Channel: raw.githubusercontent.com/{slug}/HEAD/.gitmodules  — measured HTTP 200 for 15 fetches in
# pass 84. NOT `gh api repos/{slug}`, which is HTTP 403 on this session (187-D3 / 82-D3, three industries).
# Status is read from the LAST HTTP/ line (181-R1): `curl -sI` is 403 for everything, 15 passes running.
set -u
IN="${1:-published_slugs.txt}"
OUT="${2:-gitmodules.tsv}"
printf 'slug\tstatus\tbytes\tsubmodules\tfirst_path\n' > "$OUT"
while read -r slug; do
  [ -z "${slug:-}" ] && continue
  curl -s -L -D "h.$$" -o "b.$$" --max-time 25 "https://raw.githubusercontent.com/${slug}/HEAD/.gitmodules" 2>/dev/null
  st=$(grep -E '^HTTP/' "h.$$" 2>/dev/null | tail -1 | tr -d '\r' | awk '{print $2}')
  st="${st:-NO_STATUS}"
  if [ "$st" = "200" ]; then
    b=$(stat -c%s "b.$$")
    n=$(grep -cE '^[[:space:]]*\[submodule' "b.$$")
    p=$(grep -E '^[[:space:]]*path[[:space:]]*=' "b.$$" | head -1 | sed 's/.*=[[:space:]]*//' | tr -d '\r' | cut -c1-60)
    printf '%s\t200\t%s\t%s\t%s\n' "$slug" "$b" "$n" "${p:--}" >> "$OUT"
  else
    printf '%s\t%s\t-\t-\t-\n' "$slug" "$st" >> "$OUT"
  fi
done < "$IN"
rm -f "h.$$" "b.$$"
