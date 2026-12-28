#!/usr/bin/env bash
# p81 population extraction rule (72-D4: a population is NAMED, never recorded as a cardinality).
#
# D81 := every row of the pass-77 census spine `norm_final_v2.tsv` whose licence body is
#        MIT-LENGTH (950 <= raw_len <= 1400 bytes) and whose normalised fingerprint is
#        NOT canonical MIT (`56959050891f`).
#
# Rationale: a substituted covering noun (`software` -> `metadata`, pass 74) does not change a
# grant's LENGTH, only its CONTENT. So the near-MIT-length / not-canonical band is exactly the
# set of candidates for an altered MIT grant. `agentcentral-to/agent-central-mcp` -- the subject
# of the bar transcribed into 81-P1 -- is a MEMBER of this generated set, not its seed.
set -euo pipefail
SPINE="${1:-../p77-fingerprint-republish/norm_final_v2.tsv}"
CANON="56959050891f"
awk -F'\t' -v c="$CANON" '$4>=950 && $4<=1400 && $6!=c {print $1"\t"$2"\t"$3"\t"$4"\t"$5"\t"$6}' "$SPINE" | sort
