#!/usr/bin/env bash
# p87 -- THE WINDOW WAS NEVER THE RIGHT KNOB.
#   pass 85: first 24 non-empty lines  -> TOO WIDE. GPL-2.0's preamble recommends the LGPL by name
#            at non-empty line 15 ("use the GNU Lesser General Public License instead"), so every
#            GPL-2.0 body read as LGPL. (85-D2, reproduced as 86-D8.)
#   pass 86: first 3 non-empty lines   -> TOO NARROW. 6 bodies in this KB's own committed corpus
#            carry their title at non-empty line 4, 4, 4, 5, 7 and 11, behind a project name, a
#            copyright line, a product blurb, a C comment banner or an open-core CARVE-OUT preamble
#            -- the very carve-out population p82-census-carveout was built to study.
# CORRECT RULE: anchor on the LINE, not the window. A title line is a line whose whole content is
# the licence name (plus decoration: #, *, /, spaces, a version tail). GPL-2.0's LGPL mention is
# mid-sentence and can never satisfy that, at ANY window width. Window widened to 24 for reach.
set -u
TITLE_RE='^[[:space:]#*/<>|=_-]*(THE[[:space:]]+)?(GNU[[:space:]]+)?([A-Za-z0-9.,&()+-]+[[:space:]]+){0,6}(LICEN[CS]E|LICEN[CS]E[[:space:]]+AGREEMENT|PUBLIC[[:space:]]+LICEN[CS]E)[[:space:]#*/<>|=_,.-]*$'
classify4() {
  grep -v '^[[:space:]]*$' "$1" | head -24 > "t4.$$"
  grep -iE "$TITLE_RE" "t4.$$" | head -4 > "ttl.$$"
  if   grep -qiE 'GNU AFFERO GENERAL PUBLIC LICEN[CS]E' "ttl.$$"; then echo AGPL
  elif grep -qiE 'GNU LESSER GENERAL PUBLIC LICEN[CS]E' "ttl.$$"; then echo LGPL
  elif grep -qiE 'GNU GENERAL PUBLIC LICEN[CS]E'        "ttl.$$"; then echo GPL
  elif grep -qiE 'Mozilla Public Licen[cs]e'            "ttl.$$"; then echo MPL
  elif grep -qiE 'Apache Licen[cs]e'                    "ttl.$$"; then echo Apache-2.0
  elif grep -qiE 'Elastic Licen[cs]e'                   "ttl.$$"; then echo ELASTIC
  elif grep -qiE 'Server Side Public Licen[cs]e'        "ttl.$$"; then echo SSPL
  elif grep -qiE 'Business Source Licen[cs]e'           "ttl.$$"; then echo BUSL
  elif grep -qiE 'Open Software Licen[cs]e'             "ttl.$$"; then echo OSL
  elif grep -qiE 'Open Database Licen[cs]e|ODbL'        "ttl.$$"; then echo ODbL
  elif grep -qiE 'Snowplow Personal & Academic'         "ttl.$$"; then echo SNOWPLOW_NONCOMMERCIAL
  elif grep -qiE 'Snowplow (Limited Use|Community)'     "ttl.$$"; then echo SNOWPLOW_LUL
  elif grep -qiE 'Creative Commons|CC BY'               "ttl.$$"; then echo CC
  elif grep -qiE 'ISC Licen[cs]e|Internet Systems'      "ttl.$$"; then echo ISC
  elif grep -qiE 'MIT Licen[cs]e'                       "ttl.$$"; then echo MIT
  elif grep -qiE 'public domain'                        "ttl.$$"; then echo PUBLIC_DOMAIN
  elif grep -qiE 'Permission is hereby granted, free of charge' "$1"; then echo MIT
  elif grep -qiE 'Redistribution and use in source and binary'  "$1"; then echo BSD
  elif grep -qiE 'For license information see'          "t4.$$"; then echo POINTER
  else echo UNKNOWN; fi
  rm -f "ttl.$$" "t4.$$"
}
