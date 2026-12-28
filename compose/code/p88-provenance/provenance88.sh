#!/usr/bin/env bash
# p88 / 88-P3 -- WHO ASSERTED THE VALUE?  Classify each of the 20 source TSVs behind the 137
# disagreements as THIRD_PARTY (the value is a record of what the GitHub API answered) or KB_OWN
# (the value is this KB's own classifier output).  GENERATED, never typed: 87-D5 typed nine rows
# from memory and got four wrong, against 0 % on the generated rows of the same pass.
#
# DISCRIMINATOR, and why it is sound: `NOASSERTION` is a token in the GitHub API's licence
# vocabulary and in NO classifier this KB has ever written (classify4/5/6/7 emit MIT, BSD, GPL,
# AGPL, LGPL, UNKNOWN, POINTER, ... and never NOASSERTION).  A TSV whose licence column carries
# NOASSERTION therefore records a third-party assertion.  Second, independent signal: an
# ISO-8601 pushed_at timestamp or a bare star count in the same row is `search/repositories`
# output, which no local classifier produces.
set -u
cd "$(git rev-parse --show-toplevel)/compose/code" || exit 1
D=p87-tsv-repair/family_diff2.tsv
printf 'source_tsv\trows\thas_NOASSERTION\thas_pushed_ts\tverdict\n'
tail -n +2 "$D" | cut -f3 | sed 's|^code/||' | sort | uniq -c | sort -rn | while read -r n f; do
  na=no; ts=no
  [ -f "$f" ] && grep -q 'NOASSERTION' "$f" && na=yes
  [ -f "$f" ] && head -40 "$f" | grep -qE '[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z|,[0-9]+,[0-9]{4}-[0-9]{2}-[0-9]{2},' && ts=yes
  if [ "$na" = yes ] || [ "$ts" = yes ]; then v=THIRD_PARTY; else v=KB_OWN; fi
  printf '%s\t%s\t%s\t%s\t%s\n' "$f" "$n" "$na" "$ts" "$v"
done
