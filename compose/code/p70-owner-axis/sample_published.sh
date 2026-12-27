#!/bin/bash
# pass 70 — DRAW THE SELF-AUDIT SAMPLE IN CODE (67-D5: extract slugs in code, never by eye).
#
# 70-P2 and 70-P7 are measured over "already-published repository slugs". If the sample is
# hand-picked the slots are unfalsifiable, so the sample is drawn here, deterministically,
# and the command is committed beside the result.
#
# METHOD: every distinct github.com/<owner>/<repo> in agents/top.md -- this KB's flagship
# table and the file 69-D3 names -- sorted, then every Nth taken to span the whole file
# rather than clustering in the newest passes. N is computed from the population so the
# sample size is ~<want>, and both numbers are printed.
#
# Trailing punctuation and markdown syntax are stripped; `.git` suffixes are dropped;
# owner-only links (no repo) are excluded because they are not slugs.
#
# Usage: ./sample_published.sh <file> <want>
set -u
f="${1:-agents/top.md}"; want="${2:-30}"
grep -ohE 'github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' "$f" \
  | sed 's|github\.com/||; s|\.git$||; s|[.,)]*$||' \
  | grep -E '^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$' \
  | sort -u > /tmp/.p70pop.$$
pop=$(wc -l < /tmp/.p70pop.$$)
step=$(( pop / want )); [ "$step" -lt 1 ] && step=1
awk -v s="$step" 'NR % s == 1' /tmp/.p70pop.$$ > /tmp/.p70smp.$$
got=$(wc -l < /tmp/.p70smp.$$)
echo "# population=$pop distinct slugs in $f   step=$step   sample=$got   [unit: repository slugs]" >&2
cat /tmp/.p70smp.$$
rm -f /tmp/.p70pop.$$ /tmp/.p70smp.$$
