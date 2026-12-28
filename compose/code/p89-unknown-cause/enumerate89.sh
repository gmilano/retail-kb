#!/usr/bin/env bash
# p89 -- RE-ENUMERATE THE DENOMINATOR FROM THE TREE, EVERY RUN (Pattern P84-6).
# Nomination 1 for pass 89 says, in its own words: "Re-enumerate the denominator from the
# tree at seal time: pass 88 inherited a 376 that was already 377."  This script is that
# re-enumeration.  It is p88's enumerate88.sh re-derived, not copied on trust: the directory
# regex is spelled out again so that the `-path '*bodies*'` trap (which also matches two files
# NAMED fetch_bodies.sh, in p74-covering-noun and p81-extension-census) cannot creep back in.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
find compose/code -type f -regex '.*/\(bodies\|gnu_bodies\|bodies_ctl\)/.*' | sort
