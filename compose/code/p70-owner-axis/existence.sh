#!/bin/bash
# pass 70 — THE THREE-STATE EXISTENCE PROBE.  Fixes 70-D1, found by this pass.
#
# WHY THIS EXISTS
# ---------------
# Pass 69 established `git ls-remote --symref` as this KB's existence channel, with 66-D3
# attached to every absence. Pass 70 ran it over 31 published slugs and got 1 "unreachable",
# then ran the manifest probe over the same 31 and got the SAME slug back as
# "ZERO SOURCE FILES -- BROCHURE". Two instruments, two different wrong answers, one repo.
#
# The repository is `asalomon-cpsc/saferproducts`. It is NOT absent and it is NOT a
# brochure. It EXISTS and has ZERO COMMITS:
#     $ git clone --filter=blob:none --no-checkout --depth 1 .../saferproducts
#     warning: You appear to have cloned an empty repository.    exit=0
#     $ git ls-remote .../saferproducts HEAD      -> no output, exit 0
#
# `ls-remote` prints nothing for an empty repository because an empty repository has no
# refs, and a check that reads "no output" as "no repository" converts an EMPTY repo into
# an ABSENT one. The manifest probe, conversely, reads an unborn HEAD as an empty tree and
# calls it a brochure. Neither instrument had a state for `exists AND has no commits`.
#
#   THE DECAY AUDIT COUNTS THIS AS DEATH. IT IS NOT DEATH. IT WAS NEVER ALIVE.
#
# THREE STATES, and the exit code of ls-remote is what separates the first two:
#   EXISTS        ls-remote exit 0, refs printed
#   EXISTS-EMPTY  ls-remote exit 0, NO refs printed      <- the state that was missing
#   UNREACHABLE   ls-remote non-zero exit                <- 66-D3 still applies here only
#
# 66-D3 IS NARROWED BY THIS: it applies to UNREACHABLE, not to EXISTS-EMPTY. An empty
# repository is a positive, citable fact; an unreachable one is still four things at once.
#
# Usage: ./existence.sh <owner/repo> [owner/repo ...]
set -u
printf '%-84s %-14s %s\n' 'SLUG' 'STATE' 'default_branch / note'
e=0; m=0; u=0
for s in "$@"; do
  out=$(git ls-remote --symref "https://github.com/$s" HEAD 2>/dev/null); rc=$?
  if [ "$rc" -ne 0 ]; then
    printf '%-84s %-14s %s\n' "$s" 'UNREACHABLE' '66-D3: absent/private/renamed/typo indistinguishable'; u=$((u+1))
  elif [ -z "$out" ]; then
    printf '%-84s %-14s %s\n' "$s" 'EXISTS-EMPTY' 'ls-remote exit 0 with NO refs -- repository has zero commits'; m=$((m+1))
  else
    br=$(printf '%s' "$out" | awk '/^ref:/{print $2}' | sed 's|refs/heads/||')
    printf '%-84s %-14s %s\n' "$s" 'EXISTS' "${br:-?}"; e=$((e+1))
  fi
done
echo "--- exists=$e  exists-empty=$m  unreachable=$u   [unit: repository slugs]"
