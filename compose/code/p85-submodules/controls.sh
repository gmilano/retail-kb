#!/usr/bin/env bash
# p85 — POSITIVE AND NEGATIVE CONTROLS, declared at seal time.
# 84-D1 and 84-D3 are both what a probe without a positive control costs: a zero that only a control
# can tell apart from a failure. Pattern P84-6: a probe must assert its denominator exists before it
# reports a zero. These run in the SAME command as the real probe.
set -u
echo "== control 1: POSITIVE — a slug known to return .gitmodules HTTP 200 (read in pass 84) =="
printf 'A28-2001/larkhaven-agent-go-live-gate\n' > ctl_pos.in
./gitmodules_probe.sh ctl_pos.in ctl_pos.tsv; cat ctl_pos.tsv
echo "== control 2: NEGATIVE — a slug that cannot exist; must NOT report 200 =="
printf 'gmilano/this-slug-does-not-exist-p85\n' > ctl_neg.in
./gitmodules_probe.sh ctl_neg.in ctl_neg.tsv; cat ctl_neg.tsv
echo "== control 3: DENOMINATOR EXISTS — the input file is non-empty and well-formed =="
wc -l < published_slugs.txt
grep -cE '^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$' published_slugs.txt
echo "== control 4: the channel answers at all (a 200 on a file every repo has) =="
curl -s -L -D - -o /dev/null --max-time 25 "https://raw.githubusercontent.com/crbnos/carbon/HEAD/README.md" | grep -E '^HTTP/' | tail -1
