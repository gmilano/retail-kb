#!/usr/bin/env bash
# p88 / nomination 2 -- WRITE BACK, at last, and only where write-back is the right operation.
#
# 88-P3 measured the 137 disagreements: 81 rows in 12 TSVs are THIS KB'S OWN classifier output
# and are simply wrong -> write them back.  56 rows in 8 TSVs record what the GitHub API
# answered (`NOASSERTION` et al) -> overwriting them would destroy a TRUE provenance record, so
# those get an ADDITIVE sidecar instead.
#
# COLUMN DETECTION IS BY VALUE, NEVER BY HEADER (Pattern P87-3).  tsv_inventory.tsv's own
# `family_col` is header-derived and says `2` for agpl_scan.tsv, whose family actually sits at
# field 7 -- that is 87-D1 still live in the repair instrument.  Here: locate the row by slug,
# then find the field whose value IS the recorded family.  Exactly one match is required; zero
# or several are reported and skipped, never guessed.
set -u
cd "$(git rev-parse --show-toplevel)/compose/code" || exit 1
D=p87-tsv-repair/family_diff2.tsv
P=p88-provenance/provenance88.tsv
# 88-D2: $(dirname "$0") is resolved AFTER the cd above, so a relative $0 put the log in
# compose/code/compose/code/... .  Anchor it to the repo root, which is already known.
LOGDIR="$(git rev-parse --show-toplevel)/compose/code/p88-repair/log"; mkdir -p "$LOGDIR"
LOG="$LOGDIR/repair88.log"
: > "$LOG"
changed=0; ambiguous=0; notfound=0; skipped_tp=0

while IFS=$'\t' read -r slug recorded src reclass; do
  f="${src#code/}"
  v=$(awk -F'\t' -v k="$f" '$1==k{print $5}' "$P")
  if [ "$v" = THIRD_PARTY ]; then
    printf 'SIDECAR\t%s\t%s\t%s\t%s\n' "$f" "$slug" "$recorded" "$reclass" >> "$LOG"
    skipped_tp=$((skipped_tp+1)); continue
  fi
  [ -f "$f" ] || { notfound=$((notfound+1)); continue; }
  # value-based column detection, on the row that carries this slug
  col=$(awk -F'\t' -v s="$slug" -v r="$recorded" '
    index($0,s){ for(i=1;i<=NF;i++) if($i==r){print i; exit} }' "$f")
  if [ -z "$col" ]; then
    printf 'NO_CELL\t%s\t%s\t%s\n' "$f" "$slug" "$recorded" >> "$LOG"
    notfound=$((notfound+1)); continue
  fi
  # 88-D3 GUARD -- added after a post-write audit caught this instrument corrupting 5 cells.
  # In the 5-field edge files (bearer, bearer_family, submodule, sub_family, verdict) the family
  # at field 4 belongs to the SUBMODULE, not to the bearer.  family_diff2.tsv lists
  # "frappe/hrms MIT -> GPL" in divergence.tsv, but frappe/hrms's own family there is GPL
  # already; the MIT on its row is frappe/frappe-ui's.  Writing GPL into field 4 replaced a
  # DIFFERENT repository's correct licence.  Rule: in a 5-field edge file, a family column may
  # be written only when the slug sits in the role column immediately to its left.
  nf=$(awk -F'\t' 'NR==1{print NF; exit}' "$f")
  if [ "$nf" = 5 ] && { [ "$col" = 2 ] || [ "$col" = 4 ]; }; then
    role=$((col-1))
    owns=$(awk -F'\t' -v s="$slug" -v k="$role" '$k==s{n++} END{print n+0}' "$f")
    if [ "$owns" -eq 0 ]; then
      printf 'ROLE_MISMATCH\t%s\tcol=%s\t%s\t%s\tthe recorded family is another repo'"'"'s\n' \
        "$f" "$col" "$slug" "$recorded" >> "$LOG"
      ambiguous=$((ambiguous+1)); continue
    fi
  fi
  n=$(awk -F'\t' -v s="$slug" -v r="$recorded" -v c="$col" '
    index($0,s) && $c==r {n++} END{print n+0}' "$f")
  if [ "$n" -ne 1 ]; then
    printf 'AMBIGUOUS\t%s\t%s\t%s\tmatches=%s\n' "$f" "$slug" "$recorded" "$n" >> "$LOG"
    ambiguous=$((ambiguous+1)); continue
  fi
  awk -F'\t' -v OFS='\t' -v s="$slug" -v r="$recorded" -v c="$col" -v x="$reclass" '
    index($0,s) && $c==r { $c=x } {print}' "$f" > "$f.p88" && mv "$f.p88" "$f"
  printf 'WROTE\t%s\tcol=%s\t%s\t%s -> %s\n' "$f" "$col" "$slug" "$recorded" "$reclass" >> "$LOG"
  changed=$((changed+1))
done < <(tail -n +2 "$D")

echo "WROTE_BACK=$changed  SIDECAR_THIRD_PARTY=$skipped_tp  REFUSED=$ambiguous  NO_CELL=$notfound"
