#!/usr/bin/env bash
# p86 — 86-D8. THE TITLE-BLOCK FIX OF 85-D2 IS ITSELF TOO WIDE.
# Pass 85 diagnosed its LGPL misread as "classify from the title block only" and this pass's
# instrument implemented exactly that, over the first 24 non-empty lines — and REPRODUCED the
# same wrong answer on the same body. Cause: GPL-2.0's PREAMBLE recommends the LGPL by name
# ("use the GNU Lesser General Public License instead") at non-empty line 15, inside any window
# wide enough to catch another licence's title.
# CORRECT RULE: classify from the TITLE LINES — the first 3 non-empty lines — never a block.
# Verified on woocommerce/woocommerce: lines 1-3 are "GNU GENERAL PUBLIC LICENSE / Version 2,
# June 1991 / Copyright (C) 1989, 1991 Free Software Foundation" with no occurrence of LESSER.
set -u
classify3() {
  grep -v '^[[:space:]]*$' "$1" | head -3 > "ttl.$$"
  if   grep -qiE 'GNU AFFERO GENERAL PUBLIC LICENSE'  "ttl.$$"; then echo AGPL
  elif grep -qiE 'GNU LESSER GENERAL PUBLIC LICENSE'  "ttl.$$"; then echo LGPL
  elif grep -qiE 'GNU GENERAL PUBLIC LICENSE'         "ttl.$$"; then echo GPL
  elif grep -qiE 'Mozilla Public License'             "ttl.$$"; then echo MPL
  elif grep -qiE 'Apache License'                     "ttl.$$"; then echo Apache-2.0
  elif grep -qiE 'Elastic License'                    "ttl.$$"; then echo ELASTIC
  elif grep -qiE 'Server Side Public License'         "ttl.$$"; then echo SSPL
  elif grep -qiE 'Business Source License'            "ttl.$$"; then echo BUSL
  elif grep -qiE 'Open Software License'              "ttl.$$"; then echo OSL
  elif grep -qiE 'Open Database License|ODbL'         "ttl.$$"; then echo ODbL
  elif grep -qiE 'Snowplow Personal & Academic'       "ttl.$$"; then echo SNOWPLOW_NONCOMMERCIAL
  elif grep -qiE 'Snowplow (Limited Use|Community)'   "ttl.$$"; then echo SNOWPLOW_LUL
  elif grep -qiE 'Creative Commons|CC BY'             "ttl.$$"; then echo CC
  elif grep -qiE 'ISC License|Internet Systems'       "ttl.$$"; then echo ISC
  elif grep -qiE 'MIT License'                        "ttl.$$"; then echo MIT
  elif grep -qiE 'public domain'                      "ttl.$$"; then echo PUBLIC_DOMAIN
  elif grep -qiE 'Permission is hereby granted, free of charge' "$1"; then echo MIT
  elif grep -qiE 'Redistribution and use in source and binary'  "$1"; then echo BSD
  elif grep -qiE 'For license information see'        "ttl.$$"; then echo POINTER
  else echo UNKNOWN; fi
  rm -f "ttl.$$"
}
