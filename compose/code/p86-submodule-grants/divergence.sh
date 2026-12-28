#!/usr/bin/env bash
# p86 — 86-P6. Pair each bearer's OWN grant against the grants of the submodules it vendors.
# Denominator reported BEFORE any rate (Pattern P84-6).
set -u
awk -F'\t' 'NR>1{g[$1]=($3=="NONE_AT_26_SPELLINGS")?"NONE":$5} END{for(k in g) print k"\t"g[k]}' bearer_grants.tsv | sort > b.fam
awk -F'\t' 'NR>1{g[$1]=($3=="NONE_AT_26_SPELLINGS")?"NONE":$5} END{for(k in g) print k"\t"g[k]}' submodule_grants.tsv | sort > s.fam
awk -F'\t' 'NR>1 && $4!="NONGITHUB"{print $1"\t"$4}' stanzas2.tsv | sort -u > edge.tsv
perm="MIT Apache-2.0 BSD ISC Unlicense PERMISSIVE_OTHER"
isperm(){ case " $perm " in *" $1 "*) return 0;; *) return 1;; esac; }
printf 'bearer\tbearer_family\tsubmodule\tsub_family\tverdict\n'
while IFS=$'\t' read -r bearer sub; do
  bf=$(awk -F'\t' -v k="$bearer" '$1==k{print $2}' b.fam); bf=${bf:-UNRESOLVED}
  sf=$(awk -F'\t' -v k="$sub" '$1==k{print $2}' s.fam);    sf=${sf:-UNRESOLVED}
  v=other
  if isperm "$bf"; then
    case "$sf" in
      GPL|AGPL|LGPL|MPL|CC) v=DIVERGENT_COPYLEFT ;;
      NONE)                 v=DIVERGENT_NOGRANT ;;
      UNKNOWN|UNRESOLVED)   v=unclassified_sub ;;
      *)                    v=aligned_permissive ;;
    esac
  else
    v="bearer_${bf}"
  fi
  printf '%s\t%s\t%s\t%s\t%s\n' "$bearer" "$bf" "$sub" "$sf" "$v"
done < edge.tsv
