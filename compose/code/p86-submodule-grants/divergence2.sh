#!/usr/bin/env bash
# p86 — 86-P6 FINAL. Bearer grant vs submodule grant, both from census86.tsv (one rule, one table).
set -u
cd "$(dirname "$0")" || exit 1
awk -F'\t' 'NR>1{f=($3 ~ /NONE/)?"NO_GRANT_FILE":$5; g[$1]=f} END{for(k in g) print k"\t"g[k]}' census86.tsv | sort > fam.tsv
awk -F'\t' 'NR>1 && $4!="NONGITHUB"{print $1"\t"$4}' stanzas2.tsv | sort -u > edge.tsv
PERM="MIT Apache-2.0 BSD ISC Unlicense PUBLIC_DOMAIN MIT_via_COPYING PERMISSIVE_OTHER"
RESTRICTED="GPL AGPL LGPL MPL CC ODbL OSL ELASTIC SSPL BUSL SNOWPLOW_LUL SNOWPLOW_NONCOMMERCIAL NO_GRANT_FILE"
inset(){ case " $2 " in *" $1 "*) return 0;; *) return 1;; esac; }
printf 'bearer\tbearer_family\tsubmodule\tsub_family\tverdict\n'
while IFS=$'\t' read -r bearer sub; do
  bf=$(awk -F'\t' -v k="$bearer" '$1==k{print $2}' fam.tsv); bf=${bf:-UNRESOLVED}
  sf=$(awk -F'\t' -v k="$sub"    '$1==k{print $2}' fam.tsv); sf=${sf:-NOT_IN_CENSUS}
  if inset "$bf" "$PERM"; then
    if inset "$sf" "$RESTRICTED"; then v=DIVERGENT; else v=aligned_permissive; fi
  else v="bearer_not_permissive_${bf}"; fi
  printf '%s\t%s\t%s\t%s\t%s\n' "$bearer" "$bf" "$sub" "$sf" "$v"
done < edge.tsv
