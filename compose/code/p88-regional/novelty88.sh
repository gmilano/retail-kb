#!/usr/bin/env bash
# p88 / 88-P5 -- the four mandated regional queries, run ONCE as a currency control
# (nomination 4).  A token counts only if this KB has never held it.  POSITIVE CONTROL first:
# a token the KB demonstrably DOES hold must print HELD, or the probe is not reading the corpus
# (85-D: a probe returned "NEW" for all 32 tokens because its denominator did not exist).
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
probe() { # probe REGION TOKEN
  # 88-D4: `--` BEFORE `--include` makes grep treat the option as a FILENAME, so the probe
  # searched every file in the tree instead of the .md corpus and over-reported HELD -- the
  # direction that manufactures a saturation.  Option first, then `--`, then the pattern.
  n=$(grep -ril --include='*.md' -- "$2" . 2>/dev/null | grep -v '^./.git' | wc -l)
  if [ "$n" -eq 0 ]; then printf '%s\t%s\tNEW\t0\n' "$1" "$2"; else printf '%s\t%s\tHELD\t%s\n' "$1" "$2" "$n"; fi
}
printf 'region\ttoken\tverdict\tfiles\n'
probe CONTROL 'Rewiring retail in Europe'
probe CONTROL 'Agentic Commerce Protocol'
probe 'North America' 'Business Research Group'
probe 'North America' "America's AI Action Plan"
probe 'North America' 'Walmart Connect'
probe 'North America' 'Mordor Intelligence'
probe EMEA 'Kaspi.kz'
probe EMEA 'transition-pathways.europa.eu'
probe EMEA 'RetailDetail'
probe APAC 'Agentic shopping in Asia Pacific'
probe APAC 'Advanced Digital Solutions'
probe APAC 'Lazada'
probe APAC 'Grab'
probe LATAM 'Retail Garage'
probe LATAM 'Rene Salazar'
probe LATAM 'NielsenIQ'
probe LATAM 'FEMSA'
probe Global 'Retail-Agentic-Commerce'
