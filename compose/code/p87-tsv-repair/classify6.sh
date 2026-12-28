#!/usr/bin/env bash
# p87 FINAL -- four iterations, and the knob was never the window.
#   p85  24 non-empty lines        -> TOO WIDE   (GPL-2.0's preamble RECOMMENDS the LGPL at line 15)
#   p86  3  non-empty lines        -> TOO NARROW (6 bodies title at non-empty lines 4-11)
#   p87a line-anchored TITLE regex -> fixed 6, BROKE 37: a NOTICE body has no title line at all
#   p87b title + grant statement   -> fixed the notices, still lost 12: an end-of-line anchor
#        rejects "MIT License - Copyright 2019 ...", "GNU GENERAL PUBLIC LICENSE Version 2, June
#        1991", "GNU Affero General Public License version 3" and "## ODC Open Database License
#        (ODbL)" -- titles that share their line with a version tail or a copyright.
# CORRECT RULE: a TITLE LINE is a SHORT line (<= 80 chars) that names a licence and contains no
# RECOMMENDATION or GRANT verb. GPL-2.0's "...use the GNU Lesser General Public License instead.)"
# fails on BOTH counts at any window width, which is why the window was always the wrong knob.
# A NOTICE body has no such line and falls through to an explicit grant statement.
set -u
NOTTITLE='(use the|instead|licen[cs]ed under|under the terms of|you may|permit|consider|except in compliance|copy of the)'
GRANT_RE='(licen[cs]ed under|under the terms of|is licen[cs]ed under|released under|distributed under|released into)'
classify6() {
  grep -v '^[[:space:]]*$' "$1" | head -24 > "w6.$$"
  awk 'length($0)<=80' "w6.$$" | grep -ivE "$NOTTITLE" | grep -iE 'licen[cs]e|attribution|public domain|unencumbered' | head -6 > "t6.$$"
  grep -iE "$GRANT_RE" "w6.$$" | head -6 > "g6.$$"
  _t() { grep -qiE "$1" "t6.$$"; }
  _g() { grep -qiE "$1" "g6.$$"; }
  if   _t 'AFFERO GENERAL PUBLIC LICEN[CS]E'; then echo AGPL
  elif _t 'LESSER GENERAL PUBLIC LICEN[CS]E'; then echo LGPL
  elif _t 'GENERAL PUBLIC LICEN[CS]E';        then echo GPL
  elif _t 'Mozilla Public Licen[cs]e';        then echo MPL
  elif _t 'Apache Licen[cs]e';                then echo Apache-2.0
  elif _t 'Elastic Licen[cs]e';               then echo ELASTIC
  elif _t 'Server Side Public Licen[cs]e';    then echo SSPL
  elif _t 'Business Source Licen[cs]e';       then echo BUSL
  elif _t 'Open Software Licen[cs]e';         then echo OSL
  elif _t 'Open Database Licen[cs]e|ODbL';    then echo ODbL
  elif _t 'Snowplow Personal & Academic';     then echo SNOWPLOW_NONCOMMERCIAL
  elif _t 'Snowplow (Limited Use|Community)'; then echo SNOWPLOW_LUL
  elif _t 'Creative Commons|CC[ -]BY|^[[:space:]#*-]*Attribution([ -]|$)'; then echo CC
  elif _t 'ISC Licen[cs]e|Internet Systems';  then echo ISC
  elif _t 'MIT Licen[cs]e';                   then echo MIT
  elif _t 'unencumbered|public domain';       then echo PUBLIC_DOMAIN
  elif _g 'AFFERO GENERAL PUBLIC LICEN[CS]E'; then echo AGPL
  elif _g 'LESSER GENERAL PUBLIC LICEN[CS]E'; then echo LGPL
  elif _g 'GENERAL PUBLIC LICEN[CS]E';        then echo GPL
  elif _g 'Mozilla Public Licen[cs]e';        then echo MPL
  elif _g 'Apache Licen[cs]e';                then echo Apache-2.0
  elif _g 'Elastic Licen[cs]e';               then echo ELASTIC
  elif _g 'Server Side Public Licen[cs]e';    then echo SSPL
  elif _g 'Business Source Licen[cs]e';       then echo BUSL
  elif _g 'Open Software Licen[cs]e';         then echo OSL
  elif _g 'Open Database Licen[cs]e|ODbL';    then echo ODbL
  elif _g 'Creative Commons|CC[ -]BY';        then echo CC
  elif _g 'ISC Licen[cs]e';                   then echo ISC
  elif _g 'MIT Licen[cs]e';                   then echo MIT
  elif _g 'public domain|unencumbered';       then echo PUBLIC_DOMAIN
  elif grep -qiE 'Permission is hereby granted, free of charge' "$1"; then echo MIT
  elif grep -qiE 'Redistribution and use in source and binary'  "$1"; then echo BSD
  elif grep -qiE 'For license information see' "w6.$$"; then echo POINTER
  else echo UNKNOWN; fi
  rm -f "t6.$$" "g6.$$" "w6.$$"
}
