#!/usr/bin/env bash
# p88 / nomination 2, PHASE 2 -- the 10 rows phase 1 REFUSED.
#
# All ten sit in p86's divergence files, whose schema is
#   bearer <TAB> bearer_family <TAB> submodule <TAB> sub_family <TAB> verdict
# i.e. ONE ROW PER EDGE, not per repository.  `valhalla/valhalla` as MIT matches ELEVEN rows in
# divergence.tsv -- so (slug, recorded, source_tsv) IS NOT A ROW KEY in these files, and
# pass 87's "137 disagreements" counts (slug, family) PAIRS, not cells.
#
# The ambiguity is about WHICH ROLE, not which repository: a slug can appear as `bearer` in some
# rows and as `submodule` in others, and the two carry different family columns.  Resolve it by
# requiring the slug to sit in the column IMMEDIATELY LEFT of the family column, then correct
# EVERY row in that role -- all of them are the same wrong assertion about the same repository.
set -u
cd "$(git rev-parse --show-toplevel)/compose/code" || exit 1
LOGDIR="$(git rev-parse --show-toplevel)/compose/code/p88-repair/log"; mkdir -p "$LOGDIR"
LOG="$LOGDIR/repair88b.log"; : > "$LOG"
cells=0; pairs=0
while IFS=$'\t' read -r f slug recorded; do
  pairs=$((pairs+1))
  for c in 2 4; do
    s=$((c-1))
    n=$(awk -F'\t' -v s="$slug" -v r="$recorded" -v c="$c" -v k="$s" '$k==s && $c==r{n++} END{print n+0}' "$f")
    [ "$n" -eq 0 ] && continue
    x=$(awk -F'\t' -v s="$slug" -v r="$recorded" '$1==s||$3==s{print}' /dev/null; \
        grep -P "^\Q$slug\E\t" "$(git rev-parse --show-toplevel)/compose/code/p87-tsv-repair/family_diff2.tsv" \
        | awk -F'\t' -v r="$recorded" '$2==r{print $4; exit}')
    [ -z "$x" ] && { printf 'NO_TARGET\t%s\t%s\t%s\n' "$f" "$slug" "$recorded" >> "$LOG"; continue; }
    awk -F'\t' -v OFS='\t' -v s="$slug" -v r="$recorded" -v c="$c" -v k="$s" -v x="$x" \
      '$k==s && $c==r {$c=x} {print}' "$f" > "$f.p88b" && mv "$f.p88b" "$f"
    printf 'WROTE\t%s\trole_col=%s\t%s\t%s -> %s\trows=%s\n' "$f" "$c" "$slug" "$recorded" "$x" "$n" >> "$LOG"
    cells=$((cells+n))
  done
done < <(grep '^AMBIGUOUS' "$LOGDIR/repair88.log" | awk -F'\t' '{print $2"\t"$3"\t"$4}')
echo "PAIRS_RESOLVED=$pairs  CELLS_CORRECTED=$cells"
