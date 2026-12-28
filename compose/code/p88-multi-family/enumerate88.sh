#!/usr/bin/env bash
# p88 -- ENUMERATE THE CORPUS BEFORE ANY RATE IS PRINTED (Pattern P84-6).
# Pass 87's nomination said "the 376 bodies committed under compose/code/*/bodies*".
# Two traps in that sentence, both measured here:
#   1. `-path '*bodies*'` also matches two files NAMED fetch_bodies.sh. They are instruments,
#      not bodies. A glob over a path is not a glob over a directory.
#   2. 376 was true at pass 87's PARENT commit. Pass 87's own ingest commit added the 377th
#      body (p87-spelling45/bodies/woocommerce_woocommerce__license.txt), so the nomination
#      was published by the commit that invalidated it.
# This script prints the denominator it will actually use, from the tree, every run.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
find compose/code -type f -regex '.*/\(bodies\|gnu_bodies\|bodies_ctl\)/.*' | sort
