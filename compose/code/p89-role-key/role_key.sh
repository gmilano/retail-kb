#!/usr/bin/env bash
# p89 -- NOMINATION 2 (RED): REBUILD THE (slug, family) PAIRS WITH A ROLE-AWARE KEY.
#
# 88-G2, still asserted in the tree: `diff_families2.sh` finds the FIRST slug-shaped column in a
# TSV and attributes EVERY family column in that file to it.  In an EDGE table --
# `divergence.tsv` is `bearer, bearer_family, submodule, sub_family, verdict`, one row per EDGE
# -- that binds the SUBMODULE's family to the BEARER.  `family_diff2.tsv` says "frappe/hrms
# MIT -> GPL" when frappe/hrms is already GPL there and the MIT belongs to frappe/frappe-ui.
# 11 of 137 (8.0 %) are this mis-attribution, and pass 88's repair wrote 5 of OTHER
# repositories' licence cells before an audit caught it (=> Pattern P88-4).
#
# THE RULE, and it is a rule about TABLES and not about this one file: a family column describes
# the nearest slug-shaped column to its LEFT.  A table with one slug column is unchanged by this
# (the nearest-left slug IS the only slug), so the repair is a strict generalisation and the
# single-slug majority cannot move.  Only multi-slug tables are re-bound.
set -u
VOCAB='^(AGPL|GPL|LGPL|MPL|MIT|BSD|ISC|Apache-2\.0|APACHE|CC|ODbL|OSL|BUSL|SSPL|ELASTIC|PUBLIC_DOMAIN|POINTER|UNKNOWN|SNOWPLOW_LUL|SNOWPLOW_NONCOMMERCIAL|NO_GRANT_FILE|NONE)'
SLUGRE='^[A-Za-z0-9._-]+/[A-Za-z0-9._-]+$'
# `--one FILE` runs the SAME binding rule over a single table and prints its pairs, so the
# fixture controls the real instrument rather than a re-typed copy of it (87-D5: nine rows typed
# from memory were 4/9 wrong against 0/100 on generated rows).
if [ "${1:-}" = "--one" ]; then
  # 89-D2: this handler used to run AFTER `cd $(git rev-parse --show-toplevel)`, so a relative
  # fixture path resolved against the repo root and awk opened nothing.  The instructive part is
  # not the broken path -- it is that THREE NEGATIVE ASSERTIONS PASSED while the instrument was
  # reading no file at all.  "pair X must not appear" is satisfied by an instrument that emits
  # nothing.  A negative control is only a control if something positive passes beside it.
  f="$2"
  nf=$(awk -F'\t' 'NR==1{print NF}' "$f")
  slugcols=$(awk -F'\t' -v nf="$nf" -v re="$SLUGRE" '
    NR>1{for(i=1;i<=nf;i++){if($i!=""&&$i!="-"){tot[i]++; if($i~re) hit[i]++}}}
    END{for(i=1;i<=nf;i++) if(tot[i]>=3 && hit[i]*100/tot[i]>=80) printf "%d ", i}' "$f")
  [ -z "${slugcols:-}" ] && exit 0
  first=$(echo $slugcols | awk '{print $1}')
  for ((c=1;c<=nf;c++)); do
    case " $slugcols " in *" $c "*) continue;; esac
    tot=$(awk -F'\t' -v c="$c" 'NR>1 && $c!="" && $c!="-"{n++} END{print n+0}' "$f")
    [ "$tot" -lt 3 ] && continue
    hit=$(awk -F'\t' -v c="$c" -v v="$VOCAB" 'NR>1 && $c!="" && $c!="-" && toupper($c) ~ toupper(v){n++} END{print n+0}' "$f")
    [ $(( hit * 100 / tot )) -lt 80 ] && continue
    bind="$first"; for s in $slugcols; do [ "$s" -lt "$c" ] && bind="$s"; done
    awk -F'\t' -v sc="$bind" -v c="$c" 'NR>1 && $sc ~ /\// && $c!="" && $c!="-"{print $sc"\t"$c}' "$f"
  done
  exit 0
fi
cd "$(git rev-parse --show-toplevel)" || exit 1
OUT="${1:-compose/code/p89-role-key/recorded3.tsv}"
AUD="${2:-compose/code/p89-role-key/roles.tsv}"
: > "$OUT"; printf 'tsv\tn_slug_cols\tfamily_col\tbound_to_col\trebound\n' > "$AUD"

find compose/code -name '*.tsv' -type f | sort | while read -r f; do
  case "$f" in *p87-tsv-repair*|*p89-role-key*) continue;; esac
  nf=$(awk -F'\t' 'NR==1{print NF}' "$f"); [ -z "${nf:-}" ] && continue
  # EVERY slug-shaped column, not just the first.  A column is slug-shaped if a majority of its
  # non-empty data values match SLUGRE -- detected by VALUE, never by header (87-D1).
  # 89-D7: 87-D1 IN A NEW COSTUME.  `owner/repo` and `dir/file.tsv` have the SAME SHAPE, so
  # detecting a slug column by shape alone admitted `source_tsv` in p88-repair/api_vs_read.tsv
  # (values like `p73-ellipsis-class/branches.tsv`) and bound real family columns to a FILE PATH.
  # 26 of 6,625 pairs came out keyed by a path.  A column is a slug column only if fewer than a
  # fifth of its values end in a source/data extension.  🔑 This is a HEURISTIC, not a rule: a
  # repository may legitimately be named `shop.md`, and `EXTPATH` prints every value it rejects
  # so an honest reader can audit the ones it may have taken from a real repository.
  slugcols=$(awk -F'\t' -v nf="$nf" -v re="$SLUGRE" '
    NR>1{for(i=1;i<=nf;i++){if($i!=""&&$i!="-"){tot[i]++; if($i~re) hit[i]++;
         if($i ~ /\/[A-Za-z0-9._-]+\.(tsv|csv|md|txt|sh|py|json|ya?ml|log)$/) ext[i]++}}}
    END{for(i=1;i<=nf;i++) if(tot[i]>=3 && hit[i]*100/tot[i]>=80 && ext[i]*100/tot[i]<20) printf "%d ", i}' "$f")
  [ -z "${slugcols:-}" ] && continue
  nsl=$(echo $slugcols | wc -w)
  first=$(echo $slugcols | awk '{print $1}')
  for ((c=1;c<=nf;c++)); do
    case " $slugcols " in *" $c "*) continue;; esac
    tot=$(awk -F'\t' -v c="$c" 'NR>1 && $c!="" && $c!="-"{n++} END{print n+0}' "$f")
    [ "$tot" -lt 3 ] && continue
    hit=$(awk -F'\t' -v c="$c" -v v="$VOCAB" 'NR>1 && $c!="" && $c!="-" && toupper($c) ~ toupper(v){n++} END{print n+0}' "$f")
    [ $(( hit * 100 / tot )) -lt 80 ] && continue
    # ROLE BINDING: nearest slug column to the LEFT; if none, the first slug column.
    bind="$first"
    for s in $slugcols; do [ "$s" -lt "$c" ] && bind="$s"; done
    reb=no; [ "$bind" != "$first" ] && reb=yes
    printf '%s\t%s\t%s\t%s\t%s\n' "${f#compose/}" "$nsl" "$c" "$bind" "$reb" >> "$AUD"
    awk -F'\t' -v sc="$bind" -v c="$c" -v src="${f#compose/}" \
      'NR>1 && $sc ~ /\// && $c!="" && $c!="-"{print $sc"\t"$c"\t"src}' "$f" >> "$OUT"
  done
done
sort -u "$OUT" -o "$OUT"
echo "ROLE-AWARE (slug,family,src) pairs: $(wc -l < "$OUT")"
echo "family columns re-bound away from the first slug column: $(awk -F'\t' 'NR>1 && $5=="yes"' "$AUD" | wc -l)"
echo "TSVs with 2+ slug-shaped columns: $(awk -F'\t' 'NR>1 && $2>=2{print $1}' "$AUD" | sort -u | wc -l)"
