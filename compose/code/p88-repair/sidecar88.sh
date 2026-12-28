#!/usr/bin/env bash
# p88 -- THE ADDITIVE HALF OF THE REPAIR.  88-P3 measured that 56 of the 137 disagreements sit
# in columns recording what the GitHub API answered.  `NOASSERTION` there is a TRUE record of a
# third-party assertion and overwriting it would destroy provenance, so those rows get a sidecar
# that carries BOTH values side by side and says who asserted each.
set -u
R="$(git rev-parse --show-toplevel)"
cd "$R/compose/code" || exit 1
{
  printf 'slug\tsource_tsv\tapi_asserted\tkb_read\tnote\n'
  grep '^SIDECAR' p88-repair/log/repair88.log | while IFS=$'\t' read -r _ f slug rec rcl; do
    printf '%s\t%s\t%s\t%s\tAPI field kept; KB reading recorded alongside\n' \
      "$slug" "$f" "$rec" "$rcl"
  done
} > p88-repair/api_vs_read.tsv
echo "sidecar rows: $(( $(wc -l < p88-repair/api_vs_read.tsv) - 1 ))"
