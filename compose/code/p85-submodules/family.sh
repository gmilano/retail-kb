#!/usr/bin/env bash
# p85 — 85-D2 FIXED. A licence body that NAMES another licence is a homograph trap, exactly as
# `NOTICE` was in 84-D2. GPL-2.0's preamble (line 18) and its "How to Apply These Terms" closing
# (line 338) BOTH name the Lesser GPL, so a classifier that greps for 'LESSER' anywhere relicenses
# every GPL-2.0 body as LGPL. THE TEST MUST BE ANCHORED TO THE TITLE BLOCK, not to the whole file.
# Rule: read the licence NAME from the first 5 non-blank lines only; the body decides nothing.
set -u
f="$1"
t=$(grep -vE '^[[:space:]]*$' "$f" | head -5 | tr '\n' ' ' | tr -s ' ')
case "$t" in
  *"GNU AFFERO GENERAL PUBLIC LICENSE"*) echo "AGPL-3.0" ;;
  *"GNU LESSER GENERAL PUBLIC LICENSE"*) echo "LGPL" ;;
  *"GNU GENERAL PUBLIC LICENSE"*)
      v=$(grep -oE 'Version [0-9]' "$f" | head -1 | awk '{print $2}')
      echo "GPL-${v:-?}.0" ;;
  *"Apache License"*) echo "Apache-2.0" ;;
  *"Mozilla Public License"*) echo "MPL-2.0" ;;
  *"MIT License"*|*"Permission is hereby granted, free of charge"*) echo "MIT" ;;
  *"Redistribution and use in source and binary"*) echo "BSD" ;;
  *) echo "UNKNOWN_TITLE:${t:0:48}" ;;
esac
