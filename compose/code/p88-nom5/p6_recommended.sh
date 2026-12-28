#!/usr/bin/env bash
# p88 / 88-P6 -- is the CLASS bigger than the row?  Find every table row in repos/foundations.md
# whose licence cell names a non-commercial or source-available family, then ask whether the row
# RECOMMENDS it or FLAGS it.  A row carrying a warning marker or an explicit
# "source-available / not permissive / see the correction" phrase is a FLAG, not a recommendation.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
FAM='BUSL|Business Source|Elastic Licen|SSPL|Server Side Public|Personal & Academic|Limited Use|CC-BY-NC|non-commercial|Non-Commercial'
printf 'line\tverdict\trow\n'
# TWO CORRECTIONS, both found by reading the rows the first version returned (87-D4: an
# artefact row is worse than no row).
#  (a) A ROW IS NOT A REPOSITORY ROW UNLESS IT NAMES ONE.  Line 7543 is the `| Mechanism |` row
#      of a four-column COMPARISON MATRIX whose columns are platforms; its first cell is a row
#      LABEL.  Requiring a github.com link drops it.
#  (b) A ROW CAN BE FLAGGED BY ITS COLUMN HEADER AND BY NOTHING INSIDE THE CELL.  Line 7374 sits
#      in a table headed `| Foundation | ★ | Permissive core | **Restricted part** | ... |` and
#      the BUSL token is IN the column headed "Restricted part".  The disclosure is in the header.
#      This is the CONVERSE of Pattern P87-3: there, a column had to be typed by its values and
#      not its header; here, a row's STANCE cannot be read without its header.
grep -nE '^\|' repos/foundations.md | grep -iE "$FAM" | while IFS= read -r L; do
  n=${L%%:*}; row=${L#*:}
  printf '%s' "$row" | grep -q 'github\.com/' || { printf '%s\tNOT_A_REPO_ROW\t%s\n' "$n" "$(printf '%s' "$row" | cut -c1-108)"; continue; }
  hdr=$(awk -v n="$n" 'NR<n && /^\|/ {h=$0} END{print h}' repos/foundations.md)
  if printf '%s' "$row" | grep -qE '⚠️|🔴|source-available|not permissive|safe default over|See the correction|already correctly recorded|paid until'; then
    v=FLAGGED
  elif printf '%s' "$hdr" | grep -qiE 'Restricted|Gated|Mechanism|Enterprise|Caveat'; then
    v=FLAGGED_BY_HEADER
  else
    v=RECOMMENDED
  fi
  printf '%s\t%s\t%s\n' "$n" "$v" "$(printf '%s' "$row" | cut -c1-108)"
done
