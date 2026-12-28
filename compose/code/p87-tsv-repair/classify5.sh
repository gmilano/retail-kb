#!/usr/bin/env bash
# p87 FINAL -- THE WINDOW WAS NEVER THE KNOB, AND NEITHER IS THE TITLE ALONE.
# Three passes argued about how many lines a "title block" is:
#   p85: 24 non-empty lines -> TOO WIDE  (GPL-2.0's preamble RECOMMENDS the LGPL at line 15)
#   p86: 3  non-empty lines -> TOO NARROW (6 bodies carry their title at lines 4-11, behind a
#        project name, a copyright line, a C banner or an open-core CARVE-OUT preamble)
#   p87 first cut: a line-anchored TITLE rule -> fixed those 6 and BROKE 37, because a licence
#        body comes in TWO SHAPES and only one of them has a title at all:
#          shape 1 FULL TEXT  -- "                 Apache License"  (a title line)
#          shape 2 NOTICE     -- "Licensed under the Apache License, Version 2.0 (the "License");"
#        A title rule is right to refuse shape 2 a title, and wrong to return UNKNOWN for it.
# CORRECT RULE: match a TITLE LINE first (immune to the preamble trap at any width), then fall
# through to an explicit GRANT STATEMENT ("licensed under" / "under the terms of"), which the
# GPL-2.0 preamble's "use the GNU Lesser GPL instead" can never satisfy because it grants nothing.
set -u
TITLE_RE='^[[:space:]#*/<>|=_-]*(THE[[:space:]]+)?([A-Za-z0-9.,&()+-]+[[:space:]]+){0,6}(LICEN[CS]E|LICEN[CS]E[[:space:]]+AGREEMENT|LICEN[CS]E[[:space:]]+[0-9.]+)[[:space:]#*/<>|=_,.()0-9-]*$'
GRANT_RE='(licen[cs]ed under|under the terms of|is licen[cs]ed under|released under|distributed under)'
classify5() {
  grep -v '^[[:space:]]*$' "$1" | head -24 > "w5.$$"
  grep -iE "$TITLE_RE" "w5.$$" | head -4 > "t5.$$"
  grep -iE "$GRANT_RE"  "w5.$$" | head -6 > "g5.$$"
  cat "t5.$$" "g5.$$" > "c5.$$"          # title lines rank first inside each grep below
  _m() { grep -qiE "$1" "$2"; }
  if   _m 'GNU AFFERO GENERAL PUBLIC LICEN[CS]E' "t5.$$"; then echo AGPL
  elif _m 'GNU LESSER GENERAL PUBLIC LICEN[CS]E' "t5.$$"; then echo LGPL
  elif _m 'GNU GENERAL PUBLIC LICEN[CS]E'        "t5.$$"; then echo GPL
  elif _m 'Mozilla Public Licen[cs]e'            "t5.$$"; then echo MPL
  elif _m 'Apache Licen[cs]e'                    "t5.$$"; then echo Apache-2.0
  elif _m 'Elastic Licen[cs]e'                   "t5.$$"; then echo ELASTIC
  elif _m 'Server Side Public Licen[cs]e'        "t5.$$"; then echo SSPL
  elif _m 'Business Source Licen[cs]e'           "t5.$$"; then echo BUSL
  elif _m 'Open Software Licen[cs]e'             "t5.$$"; then echo OSL
  elif _m 'Open Database Licen[cs]e|ODbL'        "t5.$$"; then echo ODbL
  elif _m 'Snowplow Personal & Academic'         "t5.$$"; then echo SNOWPLOW_NONCOMMERCIAL
  elif _m 'Snowplow (Limited Use|Community)'     "t5.$$"; then echo SNOWPLOW_LUL
  elif _m 'Creative Commons|CC[ -]BY'            "t5.$$"; then echo CC
  elif _m 'ISC Licen[cs]e|Internet Systems'      "t5.$$"; then echo ISC
  elif _m 'MIT Licen[cs]e'                       "t5.$$"; then echo MIT
  # --- shape 2: an explicit GRANT STATEMENT, no title line present ---
  elif _m 'GNU AFFERO GENERAL PUBLIC LICEN[CS]E' "g5.$$"; then echo AGPL
  elif _m 'GNU LESSER GENERAL PUBLIC LICEN[CS]E' "g5.$$"; then echo LGPL
  elif _m 'GNU GENERAL PUBLIC LICEN[CS]E'        "g5.$$"; then echo GPL
  elif _m 'Mozilla Public Licen[cs]e'            "g5.$$"; then echo MPL
  elif _m 'Apache Licen[cs]e'                    "g5.$$"; then echo Apache-2.0
  elif _m 'Elastic Licen[cs]e'                   "g5.$$"; then echo ELASTIC
  elif _m 'Server Side Public Licen[cs]e'        "g5.$$"; then echo SSPL
  elif _m 'Business Source Licen[cs]e'           "g5.$$"; then echo BUSL
  elif _m 'Open Software Licen[cs]e'             "g5.$$"; then echo OSL
  elif _m 'Open Database Licen[cs]e|ODbL'        "g5.$$"; then echo ODbL
  elif _m 'Creative Commons|CC[ -]BY'            "g5.$$"; then echo CC
  elif _m 'ISC Licen[cs]e'                       "g5.$$"; then echo ISC
  elif _m 'MIT Licen[cs]e'                       "g5.$$"; then echo MIT
  elif _m 'public domain'                        "c5.$$"; then echo PUBLIC_DOMAIN
  elif _m 'Permission is hereby granted, free of charge' "$1"; then echo MIT
  elif _m 'Redistribution and use in source and binary'  "$1"; then echo BSD
  elif _m 'For license information see'          "w5.$$"; then echo POINTER
  else echo UNKNOWN; fi
  rm -f "t5.$$" "g5.$$" "c5.$$" "w5.$$"
}
