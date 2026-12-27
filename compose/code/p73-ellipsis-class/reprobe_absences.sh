#!/usr/bin/env bash
# p73 reprobe_absences.sh — RE-PROBE every reported absence with RETRIES before publishing it.
#
# `73-D4`, the defect this instrument exists for, and the largest methodological finding of
# pass 73: a parallel licence census records a DROPPED REQUEST as a LICENCE ABSENCE.
# Measured: the repaired 12-spelling set (run at -P 12) reported 446 NONE-AT-12 while pass
# 72's sealed SIX-spelling set -- a strict SUBSET of those twelve -- reported only 432, which
# is logically impossible. All 31 slugs in the difference returned HTTP 200 on a serial
# re-probe, 29 of them at the FIRST spelling, and they include `apache/superset`,
# `qdrant/qdrant`, `run-llama/llama_index`, `matomo-org/matomo` and `ckan/ckan`.
#
# A subset finding MORE than its superset is the cheapest contradiction in this whole method:
# it costs one extra run and it caught 31 false absences that four passes of this KB would
# have published. Pass 72 ran the same instrument at -P 8 over 136 repositories.
#
# RULE, now standing: an absence is published only after it survives a retrying re-probe.
set -uo pipefail
IN="${1:?slugs-with-branch.tsv}"; OUT="${2:?}"; BODY="${3:?}"
mkdir -p "$BODY"
SPELLINGS="LICENSE LICENSE.md LICENSE.txt license license.md license.txt LICENCE licence COPYING copying LICENSE-MIT LICENSE-APACHE"
reprobe() {
  local slug="$1" branch="$2" sp code tmp md5 try
  tmp=$(mktemp)
  for sp in $SPELLINGS; do
    for try in 1 2 3; do
      code=$(curl -s --max-time 20 -o "$tmp" -w '%{http_code}' \
        "https://raw.githubusercontent.com/${slug}/${branch}/${sp}")
      [ "$code" = "200" ] && break
      [ "$code" = "404" ] && break          # a real 404 is not retried
      sleep 1
    done
    if [ "$code" = "200" ]; then
      md5=$(md5sum < "$tmp" | cut -d' ' -f1)
      [ -s "$BODYDIR/$md5" ] || cp "$tmp" "$BODYDIR/$md5"
      printf '%s\t%s\t%s\t200\t%s\t%s\n' "$slug" "$branch" "$sp" "$(wc -c < "$tmp")" "$md5"
      rm -f "$tmp"; return 0
    fi
  done
  if git ls-remote "https://github.com/${slug}" HEAD >/dev/null 2>&1; then
    printf '%s\t%s\tNONE-AT-12-CONFIRMED\t404\t0\t-\n' "$slug" "$branch"
  else
    printf '%s\t%s\tUNREACHABLE\t000\t0\t-\n' "$slug" "$branch"
  fi
  rm -f "$tmp"
}
export -f reprobe; export SPELLINGS; export BODYDIR="$BODY"
cut -f1,2 "$IN" | xargs -P 4 -L 1 bash -c 'reprobe "$0" "$1"' > "$OUT"
echo "reprobed=$(wc -l < "$OUT") recovered=$(awk -F'\t' '$4==200' "$OUT" | wc -l) still_absent=$(grep -c CONFIRMED "$OUT")" >&2
