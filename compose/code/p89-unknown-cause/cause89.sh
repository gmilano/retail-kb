#!/usr/bin/env bash
# p89 -- WHY DOES classify7 RETURN `UNKNOWN`?  A STRUCTURAL CAUSE, NOT A GUESS.
#
# 🔴 METHOD DECLARATION, and it is the point of this instrument:
# The cause taxonomy below was derived ENTIRELY from reading `compose/code/p88-multi-family/
# classify7.sh`'s control flow.  **NOT ONE of the UNKNOWN bodies was opened before this file was
# written and sealed.**  Pass 88's own scorecard records four bars "inherited verbatim and
# sealed verbatim" losing because "a bar inherited verbatim inherits its errors verbatim"; the
# matching failure for an instrument is a taxonomy fitted to the answers it will be scored on.
# Every cause here is a branch classify7 MUST fail for `UNKNOWN` to be its output, enumerated
# from the code.  The residue cannot have taught it anything, because it was never read.
#
# classify7 returns UNKNOWN iff ALL of these hold:
#   (a) families_in() over (title-channel ∪ grant-channel ∪ composition-channel) names 0 families
#   (b) the body does not contain "Permission is hereby granted, free of charge"   (MIT fallback)
#   (c) the body does not contain "Redistribution and use in source and binary"    (BSD fallback)
#   (d) the window does not contain "For license information see"                  (POINTER)
# The channels are built from the first 24 NON-EMPTY lines only; the title channel additionally
# requires length <= 80, a NOTTITLE miss, and a hit on /licen[cs]e|attribution|public domain|
# unencumbered/.  Each of those four filters is a distinct way for a family name that IS present
# in the file to be invisible, and each is a separate cause here.
set -u

NOTTITLE='(use the|instead|licen[cs]ed under|under the terms of|you may|permit|consider|except in compliance|copy of the)'
GRANT_RE='(licen[cs]ed under|under the terms of|is licen[cs]ed under|released under|distributed under|released into)'
COMPOSITION_RE='(made up of (two|three|multiple)|dual[ -]licen[cs]|tri(ple)?[ -]licen[cs]|multi[ -]licen[cs]|licen[cs]ed under either|at your option|two base licen[cs]es|three base licen[cs]es|both .{0,24}licen[cs]es|either .{0,40}or the)'
TITLEWORD='licen[cs]e|attribution|public domain|unencumbered'

# The family vocabulary classify7 KNOWS, as one alternation.  Copied from families_in() so that
# "names a family" here means exactly what it means there.
KNOWN='AFFERO GENERAL PUBLIC LICEN[CS]E|LESSER GENERAL PUBLIC LICEN[CS]E|GENERAL PUBLIC LICEN[CS]E|Mozilla Public Licen[cs]e|Apache Licen[cs]e|Elastic Licen[cs]e|Server Side Public Licen[cs]e|Business Source Licen[cs]e|Open Software Licen[cs]e|Open Database Licen[cs]e|ODbL|Snowplow Personal & Academic|Snowplow (Limited Use|Community)|Creative Commons|CC[ -]BY|ISC Licen[cs]e|Internet Systems|MIT Licen[cs]e|unencumbered|public domain'

# Families classify7 has NO pattern for at all.  A body granting one of these can never be
# anything but UNKNOWN, however it is formatted -- a different defect from a formatting miss,
# and the repair is a new pattern rather than a wider window.
UNLISTED='The Unlicen[cs]e|zlib Licen[cs]e|zlib/libpng|Eclipse Public Licen[cs]e|European Union Public Licen[cs]e|EUPL|Artistic Licen[cs]e|WTFPL|DO WHAT THE|Boost Software Licen[cs]e|PostgreSQL Licen[cs]e|THE BEER-?WARE|Python Software Foundation|SIL Open Font|OFL-1\.1|Mulan|Academic Free Licen[cs]e|CeCILL|Microsoft Public Licen[cs]e|Ms-PL|NCSA|University of Illinois|Universal Permissive|UPL-1\.0|Vim Licen[cs]e|Ruby Licen[cs]e|X11 Licen[cs]e|Unicode|Do No Harm|Hippocratic|Anti-?Capitalist|Fair Source|Prosperity Public|Polyform|Commons Clause'

cause89() {
  local src="$1" w="cw.$$" fam="cf.$$"
  # 89-D1: `grep -c` PRINTS 0 and EXITS 1 on no match, so `$(grep -c ... || echo 0)` yields
  # the two-line string "0\n0" -> "00", which is not an integer and is not zero.  Caught by the
  # C1 fixture, which came back C7_NO_LICENCE_LANGUAGE: the empty-file branch never fired and the
  # error was a WRONG CAUSE, not a crash.  `grep -c` always prints a count; no fallback is needed.
  local ne; ne=$(grep -cv '^[[:space:]]*$' "$src" 2>/dev/null); ne=${ne:-0}

  # C1 -- nothing to classify at all.
  if [ "$ne" -eq 0 ]; then echo "C1_EMPTY"; return; fi

  grep -v '^[[:space:]]*$' "$src" | head -24 > "$w"

  # Does the file name a family classify7 knows, ANYWHERE?
  local known_file known_win
  known_file=$(grep -icE "$KNOWN" "$src" 2>/dev/null); known_file=${known_file:-0}
  known_win=$(grep -icE "$KNOWN" "$w" 2>/dev/null);   known_win=${known_win:-0}

  if [ "$known_file" -gt 0 ] && [ "$known_win" -eq 0 ]; then
    # The family name exists, but only past the 24-non-empty-line window.
    rm -f "$w"; echo "C2_BEYOND_WINDOW"; return
  fi

  if [ "$known_win" -gt 0 ]; then
    # A known family IS named inside the window and classify7 still saw nothing, so one of the
    # title channel's three filters rejected every line that names it.  Which one?
    grep -iE "$KNOWN" "$w" > "$fam"
    local n_long n_nottitle n_noword
    n_long=$(awk 'length($0)>80' "$fam" | grep -cvE "$GRANT_RE|$COMPOSITION_RE" || true)
    n_nottitle=$(awk 'length($0)<=80' "$fam" | grep -icE "$NOTTITLE" || true)
    n_noword=$(awk 'length($0)<=80' "$fam" | grep -ivE "$NOTTITLE" | grep -civE "$TITLEWORD" || true)
    rm -f "$w" "$fam"
    # Reported in the order the filters are APPLIED in classify7, so the cause named is the
    # first gate the line actually failed.
    if [ "${n_long:-0}"     -gt 0 ]; then echo "C3_TITLE_OVER_80"; return; fi
    if [ "${n_nottitle:-0}" -gt 0 ]; then echo "C4_NOTTITLE_EXCLUDED"; return; fi
    if [ "${n_noword:-0}"   -gt 0 ]; then echo "C5_NO_TITLEWORD"; return; fi
    echo "C8_OTHER"; return
  fi
  rm -f "$w"

  # No family classify7 knows is named anywhere in the file.
  if grep -qiE "$UNLISTED" "$src"; then echo "C6_UNLISTED_FAMILY"; return; fi
  if ! grep -qiE 'licen[cs]e|copyright|public domain|unencumbered|permission' "$src"; then
    echo "C7_NO_LICENCE_LANGUAGE"; return
  fi
  echo "C8_OTHER"
}

if [ "${1:-}" = "--one" ]; then cause89 "$2"; fi
