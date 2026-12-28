#!/usr/bin/env bash
# p86 — FOUR CONTROLS, run in the same command as the probe (Pattern P84-6, 85-D1, 85-D2).
set -u
echo "== C1 POSITIVE (snowplow/snowplow must bear .gitmodules, 39 stanzas measured p85) =="
curl -s -L -D - -o /tmp/c1.$$ --max-time 25 https://raw.githubusercontent.com/snowplow/snowplow/HEAD/.gitmodules 2>/dev/null | grep -E '^HTTP/' | tail -1
echo "   stanzas parsed: $(grep -c '^\[submodule' /tmp/c1.$$ 2>/dev/null)  bytes: $(stat -c%s /tmp/c1.$$ 2>/dev/null)"
echo "== C2 NEGATIVE (impossible slug must NOT return 200) =="
curl -s -L -D - -o /dev/null --max-time 20 https://raw.githubusercontent.com/zzz-no-such-owner-86/zzz-no-such-repo-86/HEAD/.gitmodules 2>/dev/null | grep -E '^HTTP/' | tail -1
echo "== C3 DENOMINATOR (bearers.tsv must hold 29 rows / 133 stanzas BEFORE any zero is reported) =="
awk -F'\t' 'END{print "   bearer rows: "NR}' bearers.tsv
awk -F'\t' '{s+=$2} END{print "   stanzas expected: "s}' bearers.tsv
echo "== C4 CLASSIFIER FIXTURE (85-D2: a GPL-2.0 body must NOT classify LGPL) =="
curl -s -L -o /tmp/c4.$$ --max-time 20 https://raw.githubusercontent.com/woocommerce/woocommerce/HEAD/license.txt 2>/dev/null
echo "   bytes: $(stat -c%s /tmp/c4.$$ 2>/dev/null)"
echo "   title-block says: $(head -40 /tmp/c4.$$ 2>/dev/null | grep -v '^[[:space:]]*$' | head -24 | grep -oiE 'GNU (LESSER )?GENERAL PUBLIC LICENSE' | head -1)"
echo "   LESSER anywhere in body: $(grep -ci 'LESSER' /tmp/c4.$$ 2>/dev/null)"
rm -f /tmp/c1.$$ /tmp/c4.$$
