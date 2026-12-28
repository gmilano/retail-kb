#!/usr/bin/env bash
# p88 -- classify6 (p87 FINAL) EXTENDED WITH A MULTI BRANCH.  87-G1:
# "a single-valued family column cannot hold a multi-licensed body."
#
# classify6's structure is kept EXACTLY: same window (24 non-empty lines), same NOTTITLE
# exclusion, same <=80-char title rule, same GRANT_RE.  The ONLY change is that instead of
# returning at the FIRST matching family, we collect EVERY family named across the title
# lines and the grant lines, dedupe, and emit MULTI:a+b when two or more distinct families
# are named.  One family -> classify6's answer, unchanged.  Zero families -> classify6's
# body-text fallbacks (MIT/BSD/POINTER/UNKNOWN), unchanged.
#
# HIERARCHY TRAP, handled per line and not per corpus: "AFFERO GENERAL PUBLIC LICENSE" and
# "LESSER GENERAL PUBLIC LICENSE" both contain "GENERAL PUBLIC LICENSE".  GPL is therefore
# credited only for a line naming the GPL that does NOT name Affero or Lesser.  Without this,
# every AGPL body is MULTI:AGPL+GPL and the measurement is pure artefact.
set -u

NOTTITLE='(use the|instead|licen[cs]ed under|under the terms of|you may|permit|consider|except in compliance|copy of the)'
GRANT_RE='(licen[cs]ed under|under the terms of|is licen[cs]ed under|released under|distributed under|released into)'
# THIRD CHANNEL, added by p88 and found by the fixture, not by reading.  esphome declares its
# multi-licensing on a 92-character line -- "The ESPHome License is made up of two base
# licenses: MIT and the GNU GENERAL PUBLIC LICENSE." -- which is TOO LONG to be a title under
# the <=80 rule and carries NO grant verb, so classify6's two channels are both blind to it and
# the body comes back single-valued MIT.  A COMPOSITION statement is a third kind of line and it
# is the ONLY line in that body that says the work is multi-licensed.  NO length filter applies
# here: the statement is long BECAUSE it names two licences.
COMPOSITION_RE='(made up of (two|three|multiple)|dual[ -]licen[cs]|tri(ple)?[ -]licen[cs]|multi[ -]licen[cs]|licen[cs]ed under either|at your option|two base licen[cs]es|three base licen[cs]es|both .{0,24}licen[cs]es|either .{0,40}or the)'

# families_in FILE -> one family per line, for every family named anywhere in FILE
families_in() {
  local f="$1"
  grep -iE 'AFFERO GENERAL PUBLIC LICEN[CS]E'                  "$f" >/dev/null && echo AGPL
  grep -iE 'LESSER GENERAL PUBLIC LICEN[CS]E'                  "$f" >/dev/null && echo LGPL
  # GPL is credited only for a line naming the GPL SINGULAR and naming neither Affero nor
  # Lesser.  The plural "our General Public Licenses" is the FSF's phrase for its own FAMILY of
  # licences and appears three times in the AGPL-3.0 preamble (non-empty lines 12, 16, 21 of
  # AiSophical/FairCancel) -- it is a cross-reference, never a second grant.  Without the plural
  # exclusion every real AGPL body in the corpus comes back MULTI:AGPL+GPL, which the fixture
  # caught and no amount of reading had.
  grep -iE 'GENERAL PUBLIC LICEN[CS]E([^S]|$)' "$f" | grep -ivE 'AFFERO|LESSER' >/dev/null && echo GPL
  grep -iE 'Mozilla Public Licen[cs]e'                         "$f" >/dev/null && echo MPL
  grep -iE 'Apache Licen[cs]e'                                 "$f" >/dev/null && echo Apache-2.0
  grep -iE 'Elastic Licen[cs]e'                                "$f" >/dev/null && echo ELASTIC
  grep -iE 'Server Side Public Licen[cs]e'                     "$f" >/dev/null && echo SSPL
  grep -iE 'Business Source Licen[cs]e'                        "$f" >/dev/null && echo BUSL
  grep -iE 'Open Software Licen[cs]e'                          "$f" >/dev/null && echo OSL
  grep -iE 'Open Database Licen[cs]e|ODbL'                     "$f" >/dev/null && echo ODbL
  grep -iE 'Snowplow Personal & Academic'                      "$f" >/dev/null && echo SNOWPLOW_NONCOMMERCIAL
  grep -iE 'Snowplow (Limited Use|Community)'                  "$f" >/dev/null && echo SNOWPLOW_LUL
  grep -iE 'Creative Commons|CC[ -]BY'                         "$f" >/dev/null && echo CC
  grep -iE 'ISC Licen[cs]e|Internet Systems'                   "$f" >/dev/null && echo ISC
  grep -iE 'MIT Licen[cs]e'                                    "$f" >/dev/null && echo MIT
  grep -iE 'unencumbered|public domain'                        "$f" >/dev/null && echo PUBLIC_DOMAIN
}

classify7() {
  local src="$1" w="w7.$$" t="t7.$$" g="g7.$$" c="c7.$$" u="u7.$$"
  grep -v '^[[:space:]]*$' "$src" | head -24 > "$w"
  awk 'length($0)<=80' "$w" | grep -ivE "$NOTTITLE" \
    | grep -iE 'licen[cs]e|attribution|public domain|unencumbered' | head -6 > "$t"
  grep -iE "$GRANT_RE" "$w" | head -6 > "$g"
  grep -iE "$COMPOSITION_RE" "$w" | head -6 > "$c"
  cat "$t" "$g" "$c" > "$u"

  local fams n
  fams=$(families_in "$u" | sort -u)
  # Document-level hierarchy, belt and braces over the per-line rule: if the TITLE channel names
  # Affero or Lesser, a bare "General Public License" anywhere else in the window is that
  # document referring to its own family, not granting a second licence.  GPL-2.0's preamble
  # carries the same phrasing, so the per-line plural rule alone is not guaranteed to cover it.
  if grep -qiE 'AFFERO|LESSER' "$t" 2>/dev/null; then
    fams=$(printf '%s\n' "$fams" | grep -vx 'GPL')
  fi
  n=$(printf '%s\n' "$fams" | grep -c . )

  if [ "$n" -ge 2 ]; then
    echo "MULTI:$(printf '%s\n' "$fams" | paste -sd+ -)"
  elif [ "$n" -eq 1 ]; then
    printf '%s\n' "$fams"
  else
    # classify6's body-text fallbacks, byte-for-byte
    if   grep -qiE 'Permission is hereby granted, free of charge' "$src"; then echo MIT
    elif grep -qiE 'Redistribution and use in source and binary'  "$src"; then echo BSD
    elif grep -qiE 'For license information see' "$w";                 then echo POINTER
    else echo UNKNOWN; fi
  fi
  rm -f "$w" "$t" "$g" "$c" "$u"
}

if [ "${1:-}" = "--one" ]; then classify7 "$2"; fi
