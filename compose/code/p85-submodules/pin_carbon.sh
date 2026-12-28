#!/usr/bin/env bash
# p85 — nomination (4): PIN CARBON BY COMMIT SHA, because pass 84 proved there is nothing else to pin
# (0 tags against a control of 14,949 / 748 / 364 / 299). Pattern P84-1.
# The fallback chain is declared BEFORE the bytes (67-R4):
#   1. gh api repos/crbnos/carbon  -> EXPECTED HTTP 403 on this session. Tried first so the
#      expectation is MEASURED, not assumed (third industry).
#   2. git ls-remote https://github.com/crbnos/carbon HEAD  -> the channel this slot expects to answer.
#   3. If neither names a sha, 85-P3 scores NOT RUN and the reason is published. It is NOT
#      re-specified onto another ref (Pattern P83-5).
set -u
echo "== channel 1 (expected 403) =="
gh api repos/crbnos/carbon --jq '.default_branch' 2>&1 | head -3
echo "== channel 2 =="
git ls-remote https://github.com/crbnos/carbon HEAD 2>&1 | tee carbon_head.raw
echo "== control: the same channel on a platform known to answer =="
git ls-remote https://github.com/medusajs/medusa HEAD 2>&1 | head -2
