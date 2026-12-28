#!/usr/bin/env bash
# p86 — 86-P2. Derive the grant-file spelling vocabulary from THIS KB's own corpus (85-G3)
# instead of by hand, and diff it against the 26-spelling probe list. NO NETWORK.
set -u
cd "$(dirname "$0")/../../.." || exit 1
FILES="agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md intel/market.md intel/trends.md compose/patterns.md"
grep -rhoiE '\b(licen[sc]e|copying|notice|unlicense)([-._][a-z0-9]+)*(\.(md|txt|rst|html))?\b' $FILES \
  | tr -d '`' | sort | uniq -c | sort -rn
