#!/usr/bin/env bash
# p72 grant_census.sh — fetch LICENSE at 6 spellings for every repo in a TSV, on the
# MEASURED default_branch (field 2), md5 the RAW bytes, print one row per repository.
#
# Rules enforced:
#   - never a hardcoded /main/ : the branch comes from the census TSV (field 2), measured
#   - 6 spellings, in order; first 200 wins and the spelling that won is PRINTED
#   - 71-D2: status is read from curl's %{http_code}, never from body emptiness
#   - 66-D3: a repo with no grant at 6 spellings is re-checked with ls-remote before the
#            absence is published, so an unreachable repo is never called an unlicensed one
# Output TSV: slug  branch  spelling  http  bytes  md5
set -uo pipefail
IN="${1:?usage: grant_census.sh <series.tsv> <out.tsv>}"
OUT="${2:?}"
SPELLINGS="LICENSE LICENSE.md LICENSE.txt LICENCE COPYING LICENSE-MIT"

probe_one() {
  local slug="$1" branch="$2" sp code body tmp
  tmp=$(mktemp)
  for sp in $SPELLINGS; do
    code=$(curl -s -o "$tmp" -w '%{http_code}' \
      "https://raw.githubusercontent.com/${slug}/${branch}/${sp}")
    if [ "$code" = "200" ]; then
      printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$slug" "$branch" "$sp" "$code" \
        "$(wc -c < "$tmp")" "$(md5sum < "$tmp" | cut -d' ' -f1)"
      rm -f "$tmp"; return 0
    fi
  done
  # 66-D3: confirm existence on a SECOND channel before publishing an absence
  if git ls-remote "https://github.com/${slug}" HEAD >/dev/null 2>&1; then
    printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$slug" "$branch" "NONE-AT-6" "404" "0" "-"
  else
    printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$slug" "$branch" "UNREACHABLE" "000" "0" "-"
  fi
  rm -f "$tmp"
}
export -f probe_one; export SPELLINGS
cut -f1,2 "$IN" | xargs -P 8 -L 1 bash -c 'probe_one "$0" "$1"' > "$OUT"
echo "probed=$(wc -l < "$OUT") of in=$(wc -l < "$IN")" >&2
