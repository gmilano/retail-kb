#!/usr/bin/env bash
# p80 enumerate.sh — ENUMERATE licence-ish entries from the branch tarball listing.
# 79-D5 / 78-D1: an absence read off a spelling guess list is not an absence. The tar
# listing is a COMPLETE enumeration of the branch, so a 0 here is a real 0.
# The archive is STREAMED through tar and never written to disk.
set -uo pipefail
PAT='(^|/)(LICENSE|LICENCE|COPYING|NOTICE)[^/]*$|(^|/)[^/]*-(LICENSE|LICENCE)[^/]*$|(^|/)[^/]*LICENCE[^/]*$|(^|/)ENTERPRISE[^/]*$'
: > entries.tsv; : > enum_status.tsv
while IFS=$'\t' read -r slug branch stars arch lic pushed; do
  [ "$branch" = "NOT-REACHABLE" ] && { printf '%s\t-\tNOT-REACHABLE\t0\t0\n' "$slug" >> enum_status.tsv; continue; }
  url="https://codeload.github.com/$slug/tar.gz/refs/heads/$branch"
  lst=$(mktemp)
  curl -sL --max-time 900 "$url" 2>/dev/null | tar -tz 2>/dev/null > "$lst"
  total=$(wc -l < "$lst")
  if [ "$total" -lt 2 ]; then
    printf '%s\t%s\tENUM-FAILED\t0\t0\n' "$slug" "$branch" >> enum_status.tsv; rm -f "$lst"; continue
  fi
  n=0
  while read -r e; do
    rel=${e#*/}
    [ -z "$rel" ] && continue
    printf '%s\t%s\t%s\n' "$slug" "$branch" "$rel" >> entries.tsv
    n=$((n+1))
  done < <(grep -iE "$PAT" "$lst" | grep -v '/$')
  printf '%s\t%s\tOK\t%s\t%s\n' "$slug" "$branch" "$total" "$n" >> enum_status.tsv
  echo "[done] $slug ($branch): $total entries, $n licence-ish" >&2
  rm -f "$lst"
done < meta.tsv
