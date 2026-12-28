#!/usr/bin/env bash
# p81 seal-time channel probe. NEUTRAL targets only: nothing in D81.
# 181-R1: use `curl -D -` and read the LAST status line (curl -sI is 403 for everything).
last_status() { grep -E '^HTTP/' | tail -1 | tr -d '\r'; }
echo "--- codeload.github.com (neutral: spruceid/isomdl) ---"
curl -s -D - -o /dev/null -r 0-1023 https://codeload.github.com/spruceid/isomdl/tar.gz/refs/heads/main | last_status
echo "--- raw.githubusercontent.com (neutral: apache/ofbiz-framework NOTICE) ---"
curl -s -D - -o /dev/null https://raw.githubusercontent.com/apache/ofbiz-framework/trunk/NOTICE | last_status
echo "--- gh api search/repositories ---"
gh api -X GET search/repositories -f q='repo:spruceid/isomdl' --jq '.total_count' 2>&1 | head -2
echo "--- gh api repos/{slug} (expected 403, 5th pass) ---"
gh api repos/spruceid/isomdl --jq '.default_branch' 2>&1 | head -2
echo "--- curl www.apache.org ---"
curl -s -D - -o /dev/null https://www.apache.org/licenses/LICENSE-2.0.txt | last_status
echo "--- curl eur-lex.europa.eu (pass 80 n7: 403) ---"
curl -s -D - -o /dev/null https://eur-lex.europa.eu/eli/reg/2024/1689/oj 2>&1 | last_status
echo "--- curl registry.npmjs.org (NEW channel probe for p81) ---"
curl -s -D - -o /dev/null https://registry.npmjs.org/left-pad | last_status
