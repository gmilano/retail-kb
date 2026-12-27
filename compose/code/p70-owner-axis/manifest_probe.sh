#!/bin/bash
# pass 70 — THE MANIFEST PROBE. Generalises 69-R3 from one repository to a sample.
#
# WHY THIS EXISTS
# ---------------
# 69-D3 recorded that this KB has carried `kgeyyas/landed-cost-calculator` (zero source
# files) and `Alpha-Park`'s hs-code skill (truncated MIT) as live rows in agents/top.md
# since pass 15 -- 25 days -- and that both defects are invisible to the instruments that
# existed then and obvious to the ones that exist now. Nomination 2 of pass 69 asks for
# the KB's own published rows to be re-checked. This is that instrument.
#
# CHANNEL: `gh api repos/{slug}` is 403 on this session, so the file list cannot be read
# from the API. It is read from a blobless, checkout-less, depth-1 clone:
#     git clone --filter=blob:none --no-checkout --depth 1 <url> && git ls-tree -r HEAD
# Measured at 0.42 s on a 5-file repository, so this is cheap at sample scale. No blob is
# fetched, so this does NOT read licence bytes -- that is grant_fingerprint.py's job.
#
# 66-D3 APPLIES TO EVERY ABSENCE: a clone that fails is "unreachable", not "deleted".
# Absent, private, renamed and mistyped are indistinguishable on this channel.
#
# SOURCE-FILE DEFINITION, declared before the run (70-P2's floor requires the set printed):
SRC_EXT='py|js|ts|tsx|jsx|java|go|rs|rb|php|c|h|cc|cpp|cs|swift|kt|scala|sh|bash|sql|r|m|mm|pl|lua|dart|ex|exs|clj|vue|svelte|ipynb|ps1|zig|hs|jl|f90|vb|asm|sol|tf|proto'
# A README, a LICENSE, an image, a .json manifest and a .md skill body are NOT source.
# NOTE the deliberate exclusion of .md: an "agent skill" whose entire payload is SKILL.md
# is counted as zero-source, and the row below says so rather than hiding it.
#
# Usage: ./manifest_probe.sh <owner/repo> [owner/repo ...]
set -u
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
printf '%-52s %7s %7s %7s  %s\n' 'SLUG' 'FILES' 'SRC' 'MD' 'VERDICT  [unit: files in HEAD tree]'
z=0; n=0; unreach=0
for s in "$@"; do
  n=$((n+1)); d="$work/r$n"
  if ! git clone -q --filter=blob:none --no-checkout --depth 1 "https://github.com/$s" "$d" 2>/dev/null; then
    printf '%-52s %7s %7s %7s  %s\n' "$s" '-' '-' '-' 'UNREACHABLE (66-D3: absent/private/renamed/typo are the same here)'
    unreach=$((unreach+1)); continue
  fi
  files=$(git -C "$d" ls-tree -r HEAD --name-only 2>/dev/null)
  tot=$(printf '%s\n' "$files" | grep -c . )
  src=$(printf '%s\n' "$files" | grep -ciE "\.($SRC_EXT)$")
  md=$(printf '%s\n' "$files" | grep -ciE '\.(md|mdx)$')
  if [ "$src" -eq 0 ]; then v='*** ZERO SOURCE FILES -- BROCHURE ***'; z=$((z+1)); else v='has source'; fi
  printf '%-52s %7s %7s %7s  %s\n' "$s" "$tot" "$src" "$md" "$v"
done
echo "--- sampled=$n  zero-source=$z  unreachable=$unreach   [unit: repositories]"
