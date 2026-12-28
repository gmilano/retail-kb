#!/usr/bin/env bash
# p89 -- SECOND-GENERATION TAXONOMY, DERIVED FROM THE RESIDUE AFTER THE SEAL CLOSED.
# 🔴 DECLARED: this one IS fitted to the bodies it describes.  It is therefore DESCRIPTIVE and
# must never be sealed as a predictive bar in a later pass without being re-derived from code.
# cause89.sh's eight causes were derived from classify7.sh and put 38 of 44 in C8_OTHER -- the
# catch-all.  Reading those 38 says why: most of them ARE NOT LICENCE GRANTS.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
D=compose/code/p89-unknown-cause
printf 'body\tclass\n' > "$D/residue89.tsv"
awk -F'\t' '$2=="C8_OTHER"{print $1}' "$D/cause89.tsv" | while read -r b; do
  f1=$(grep -v '^[[:space:]]*$' "$b" | head -1)
  nb=$(grep -cv '^[[:space:]]*$' "$b")
  cls=R9_UNSORTED
  if   grep -qE '^[[:space:]]*(YEAR|COPYRIGHT HOLDER|PROJECT|FULLNAME|EMAIL)[[:space:]]*:' "$b" \
       && [ "$nb" -le 6 ]; then cls=R1_TEMPLATE_PARAMETERS
  elif grep -qiE 'Open Government Licen[cs]e|OpenLDAP Public Licen[cs]e|Open Data Commons|Community Data License|Open Publication' "$b"; then cls=R3_FAMILY_NOT_IN_VOCABULARY
  # 89-D3: the first cut of this branch sat ABOVE R3 and treated "All rights reserved" as decisive.
  # It called `meilisearch/LICENSE-OPENLDAP` PROPRIETARY -- the OpenLDAP Public License 2.8 is a
  # PERMISSIVE licence whose copyright notice, like every BSD-style notice, says "All rights
  # reserved."  Calling a permissive licence proprietary is the single worst error this taxonomy
  # can make, and it is the opposite of the error the class exists to catch.  Fixed two ways:
  # R3 (a NAMED family) now resolves first, and "all rights reserved" is decisive only where the
  # body grants nothing -- no permission verb anywhere in it.
  elif printf '%s' "$f1" | grep -qiE '^#?[[:space:]]*(Enterprise Module Licen[cs]e|Specifications Licensing)' \
       || grep -qiE 'PROPIETARIO|TODOS LOS DERECHOS' "$b" \
       || ( grep -qiE 'ALL RIGHTS RESERVED' "$b" \
            && ! grep -qiE 'permission is (hereby )?granted|redistribution and use|is granted to|hereby grants|you may (use|copy|redistribute)' "$b" ); then cls=R2_PROPRIETARY_OR_SOURCE_AVAILABLE
  elif printf '%s' "$b" | grep -qiE 'NOTICE$'; then cls=R4_NOTICE_NOT_A_LICENCE
  elif printf '%s' "$f1" | grep -qiE '^(Licen[cs]e:[[:space:]]*[A-Z0-9.-]+|LICEN[CS]ES?/)' ; then cls=R5_POINTER_IN_OTHER_WORDS
  elif printf '%s' "$f1" | grep -qiE '^Copyright' && [ "$nb" -le 4 ]; then cls=R6_BARE_COPYRIGHT_NO_GRANT
  fi
  printf '%s\t%s\n' "$b" "$cls" >> "$D/residue89.tsv"
done
echo "=== SECOND-GENERATION CLASSES over the 38 C8_OTHER bodies ==="
tail -n +2 "$D/residue89.tsv" | awk -F'\t' '{print $2}' | sort | uniq -c | sort -rn
echo
echo -n "NOT A LICENCE GRANT AT ALL (R1+R4+R6): "
tail -n +2 "$D/residue89.tsv" | awk -F'\t' '$2 ~ /^(R1_TEMPLATE_PARAMETERS|R4_NOTICE_NOT_A_LICENCE|R6_BARE_COPYRIGHT_NO_GRANT)$/' | wc -l
echo -n "A REAL GRANT classify7 simply cannot name (R2+R3+R5): "
tail -n +2 "$D/residue89.tsv" | awk -F'\t' '$2 ~ /^(R2_PROPRIETARY_OR_SOURCE_AVAILABLE|R3_FAMILY_NOT_IN_VOCABULARY|R5_POINTER_IN_OTHER_WORDS)$/' | wc -l
