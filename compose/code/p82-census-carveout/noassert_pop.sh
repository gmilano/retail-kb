#!/usr/bin/env bash
# p82 instrument 2 -- NAME the NOASSERTION work queue (Pattern P79-3's queue, never counted).
# The denominator is fixed BEFORE the probe (68-D7). Rows pass 81 already resolved are EXCLUDED:
# they are the resolved cases, not evidence for 82-P2.
set -uo pipefail
M=../../../intel/market.md
grep 'NOASSERTION' "$M" \
 | grep -oE '[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' \
 | grep -vE '^(github\.com|https?|www)' \
 | grep -vE '^[0-9]+/[0-9]+$' \
 | sort -u \
 | grep -vxE 'Treevu-ai/RWA_EUDR_PERU|USEPA/USEEIO_API' > noassert_population.tsv
printf 'noassertion_lines\t%s\n' "$(grep -c 'NOASSERTION' "$M")"
printf 'unresolved_slugs\t%s\n'  "$(wc -l < noassert_population.tsv)"
