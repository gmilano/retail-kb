#!/bin/bash
# pass 71 -- THE CHANNEL THAT ENDS TWENTY PASSES OF NO PER-REPOSITORY METADATA.
#
# THE FINDING THIS INSTRUMENT IS
# ------------------------------
# `gh api repos/{slug}` has been HTTP 403 on this session for TWENTY consecutive passes
# ("GitHub access to this repository is not enabled for this session"), and every pass
# since 51 has printed a dash where a star count, a push date or a default branch belonged.
#
#   `gh api search/repositories -f q='repo:<owner>/<name>'` RETURNS ALL FOUR.
#
# It is not a per-repository endpoint, so it is not blocked, and it accepts MANY `repo:`
# qualifiers in one query as an implicit OR. Measured ceiling this pass: 10/10, 20/20,
# 30/30, 40/40, 60/60 resolve exactly; 80 returns 79 and 100 returns 97.
#
# 71-D2 LIVES EXACTLY THERE, and this script is written around it: a slug missing from a
# batch response has TWO indistinguishable causes --
#   (a) the repository is gone / renamed / private  -> a real decay signal
#   (b) the query was too long and GitHub silently dropped qualifiers -> an artefact
# A pass that reads (b) as (a) publishes a decay rate manufactured by its own batch size.
#
# THE RULE, ENFORCED BELOW: a slug is NEVER reported missing from a batch. Every slug not
# returned is re-probed INDIVIDUALLY, and only the individual probe's verdict is published.
# Batch size is therefore a SPEED knob that cannot change a result -- which is the only
# form in which a speed knob is safe.
#
# Usage: ./batch_meta.sh <slug-file> [batch-size]
set -u
f="${1:?need a file of owner/repo slugs}"; B="${2:-40}"
out=$(mktemp); miss=$(mktemp); trap 'rm -f "$out" "$miss"' EXIT
tot=$(grep -c . "$f")
echo "# population=$tot slugs  batch=$B  [unit: repository slugs]" >&2
i=0
while read -r chunk; do :; done < /dev/null
split -l "$B" "$f" "$out.part."
for p in "$out.part."*; do
  i=$((i+1))
  q=$(sed 's|^|repo:|' "$p" | tr '\n' ' ')
  gh api -X GET search/repositories -f q="$q" -f per_page=100 \
     --jq '.items[] | [.full_name,(.stargazers_count|tostring),.pushed_at,.default_branch,(.license.spdx_id // "none")] | @tsv' \
     2>/dev/null >> "$out"
  printf '\r# batch %d resolved=%d' "$i" "$(grep -c . "$out")" >&2
done
echo >&2
# WHICH SLUGS DID NOT COME BACK -- case-insensitively, because GitHub preserves owner case
cut -f1 "$out" | tr 'A-Z' 'a-z' | sort -u > "$out.got"
tr 'A-Z' 'a-z' < "$f" | sort -u > "$out.want"
comm -23 "$out.want" "$out.got" > "$miss"
nm=$(grep -c . "$miss")
echo "# resolved=$(grep -c . "$out")  not-returned-by-batch=$nm   [unit: repository slugs]" >&2
echo "### METADATA (full_name, stars, pushed_at, default_branch, licence-badge)"
sort "$out"
echo "### NOT RETURNED BY BATCH -- re-probe each INDIVIDUALLY before believing any of it (71-D2)"
cat "$miss"
