#!/usr/bin/env bash
# p80 extract_pop.sh — NAME the population by its extraction rule (72-D4), never by a cardinality.
# D80 = the commerce-infrastructure tier this KB currently publishes:
#   (i)  every github slug in verticals/solutions.md from the pass-74 platform-tier anchor to EOF
#   (ii) every github slug in the "Layer summary after this pass" table of repos/foundations.md (pass 79)
# Run from the repo root's compose/code/p80-second-grant.
set -uo pipefail
R=../../..
A=$(grep -n '^## Added 2026-12-27 (pass 74) — the platform tier' "$R/verticals/solutions.md" | cut -d: -f1)
sed -n "${A},\$p" "$R/verticals/solutions.md" \
  | grep -oE 'github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' | sed 's|github.com/||;s/[.)]*$//' > /tmp/p80_a
B=$(grep -n '^| Layer | Repo |' "$R/repos/foundations.md" | tail -1 | cut -d: -f1)
sed -n "${B},\$p" "$R/repos/foundations.md" \
  | grep -oE 'github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' | sed 's|github.com/||;s/[.)]*$//' > /tmp/p80_b
cat /tmp/p80_a /tmp/p80_b | sort -u
