#!/bin/bash
# pass 71 -- EXTRACT THE PUBLISHED POPULATION AT A PINNED REF.
#
# 70-R0, reproduced by pass 70's own nomination: a measurement whose denominator is THIS
# repository must be addressed BY REF, not by working tree, because the publishing pass is
# inside its own population. Pass 70's sample_published.sh reads a PATH; this reads a REF.
#
# The extraction rule is byte-identical to sample_published.sh so the two are comparable:
# distinct github.com/<owner>/<repo>, trailing punctuation and `.git` stripped, owner-only
# links excluded. Verified against the old instrument: both print 814 at 99787c6.
#
# Usage: ./slugs_at_ref.sh <ref> [file ...]
set -u
ref="${1:?need a ref}"; shift
files=("${@:-agents/top.md}")
for f in "${files[@]}"; do git show "$ref:$f" 2>/dev/null; done \
  | grep -ohE 'github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' \
  | sed 's|github\.com/||; s|\.git$||; s|[.,)]*$||' \
  | grep -E '^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$' \
  | sort -u
