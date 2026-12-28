#!/usr/bin/env bash
# p84 — resolve a repository's MOST RECENT RELEASE TAG, with the fallback chain DECLARED AT SEAL TIME.
#
# Channel order, and why (84-P1's probe set, 67-R4 — declared before the bytes were fetched):
#   1. `gh api repos/{slug}/releases`  — EXPECTED 403 in this session (187-D3 / 82-D3 measured it
#      twice on two industries). Tried first anyway, so the expectation is itself measured.
#   2. `git ls-remote --tags <clone-url>` — the session's git proxy DOES serve reads. This is the
#      channel 84-P1 expects to answer.
#   3. If neither names a tag, 84-P1 scores NOT RUN and the reason is published. It is NOT
#      re-specified into some other ref (P83-5: a mis-specified bar is worse than a missing one).
#
# "Most recent" is defined as the LAST tag in version sort (`sort -V`) over the tag list, with
# `^{}` peel-suffixes stripped and duplicates removed. Version sort, not commit date: ls-remote
# reports no dates, and inventing an ordering the channel cannot support is 83-D4.
set -u
slug="$1"
echo "== channel 1: gh api repos/${slug}/releases"
if gh api "repos/${slug}/releases?per_page=1" --jq '.[0].tag_name' 2>err1.txt; then
  echo "channel1=OK"
else
  echo "channel1=REFUSED: $(head -c 200 err1.txt | tr '\n' ' ')"
fi
echo "== channel 2: git ls-remote --tags https://github.com/${slug}"
if timeout 180 git ls-remote --tags "https://github.com/${slug}" > tags.raw 2>err2.txt; then
  sed 's/.*refs\/tags\///' tags.raw | sed 's/\^{}$//' | sort -u | sort -V > tags.sorted
  echo "channel2=OK tags=$(wc -l < tags.sorted)"
  tail -5 tags.sorted | sed 's/^/  tag: /'
  tail -1 tags.sorted > latest_tag.txt
  echo "latest_tag=$(cat latest_tag.txt)"
else
  echo "channel2=FAILED: $(head -c 200 err2.txt | tr '\n' ' ')"
  : > latest_tag.txt
fi
