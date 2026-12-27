#!/usr/bin/env bash
# p72 species_axis.sh — 71-R1: report BOTH farm axes, because each is blind to the
# species the other catches. A single number from either is a verdict about the wrong
# species.  Axis 1 = cross-account synchrony (modal pushed_at share across OWNERS).
#                    Axis 2 = intra-account volume (repos per owner, naming-grammar share).
set -uo pipefail
S="${1:-series.tsv}"
n=$(wc -l < "$S")
owners=$(cut -f1 "$S" | cut -d/ -f1 | sort -u | wc -l)
modal=$(cut -f3 "$S" | sort | uniq -c | sort -rn | head -1)
modaln=$(echo "$modal" | awk '{print $1}'); modald=$(echo "$modal" | awk '{print $2}')
dates=$(cut -f3 "$S" | sort -u | wc -l)
echo "=== AXIS 1: cross-account synchrony (catches a FLEET that ran once) ==="
echo "  distinct owners in the set            : $owners   [unit: accounts]"
echo "  distinct pushed_at calendar dates     : $dates    [unit: dates]"
echo "  modal date                            : $modald ($modaln of $n)"
awk -v a="$modaln" -v b="$n" 'BEGIN{printf "  modal-date share                      : %.1f %%\n", 100*a/b}'
echo "  -> a fleet signature requires >= 90 % ACROSS DISTINCT OWNERS; this set has $owners owner(s)."
echo "=== AXIS 2: intra-account volume (catches a FACTORY that runs continuously) ==="
tot=$(gh api -X GET search/repositories -f q='user:Alpha-Park' -f per_page=1 --jq '.total_count' 2>/dev/null)
gram=$(gh api -X GET search/repositories -f q='user:Alpha-Park genpark in:name' -f per_page=1 --jq '.total_count' 2>/dev/null)
echo "  repositories in the account           : $tot      [unit: repositories]"
echo "  on the 'genpark-' naming grammar      : $gram"
awk -v a="$gram" -v b="$tot" 'BEGIN{printf "  naming-grammar share                  : %.1f %%\n", 100*a/b}'
echo "  commerce sub-series                   : $n"
