#!/usr/bin/env bash
# C3: every figure below is computed from files on disk, AFTER the fetch loop ended.
set -u
P=compose/code/p78-suffixed-family/probes.tsv
S=compose/code/p73-ellipsis-class/norm_final.tsv
echo "### Channel health"
awk -F'\t' '{c[$5]++} END{for(k in c) printf "  HTTP %s: %d\n", k, c[k]}' "$P" | sort
echo
echo "### C1 positive control, verified INSIDE the real output (not a side call)"
grep -P '^spruceid/isomdl\t' "$P" | awk -F'\t' '{printf "  %-24s %-20s -> %s\n", $1, $4, $5}'
echo
echo "### 78-P1 numerator: rows with a 200 on a suffixed path that is NOT the row's own published path"
awk -F'\t' '$5==200 && $4!=$3 {print $1"\t"$2"\t"$3"\t"$4}' "$P" | sort -u \
  > compose/code/p78-suffixed-family/newly_found.tsv
echo "  distinct rows (repositories): $(cut -f1 compose/code/p78-suffixed-family/newly_found.tsv | sort -u | wc -l)"
echo "  distinct (row,newpath) hits : $(wc -l < compose/code/p78-suffixed-family/newly_found.tsv)"
echo "  BAR = 12 repositories. FALSIFIER = 11 or fewer."
echo
echo "### 78-P4: owner spread of that numerator"
cut -f1 compose/code/p78-suffixed-family/newly_found.tsv | cut -d/ -f1 | sort -u \
  > compose/code/p78-suffixed-family/owners.txt
echo "  distinct owners: $(wc -l < compose/code/p78-suffixed-family/owners.txt)"
echo "  BAR = 3 owners. FALSIFIER = 2 or fewer."
echo
echo "### Which suffixed spelling carried the hits"
cut -f4 compose/code/p78-suffixed-family/newly_found.tsv | sort | uniq -c | sort -rn
echo
echo "### The rows themselves (generated, never typed -- C4)"
cut -f1 compose/code/p78-suffixed-family/newly_found.tsv | sort -u | while read -r slug; do
  own=$(grep -P "^${slug}\t" "$S" | head -1 | cut -f3)
  got=$(awk -F'\t' -v s="$slug" '$1==s{printf "%s ", $4}' compose/code/p78-suffixed-family/newly_found.tsv)
  printf "  %-46s published:%-14s newly-found: %s\n" "$slug" "$own" "$got"
done
