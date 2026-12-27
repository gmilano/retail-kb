#!/usr/bin/env python3
r"""p75 year_patch.py -- a COPY of grant_fingerprint.normalise() with the
`YEAR:` residue stripped.  THE COMMITTED GATE IS NOT TOUCHED (67-R4).

WHY THIS EXISTS
---------------
Pass 74 (`74-P8`) found that `compose/code/p65-right-to-repair/grant_fingerprint.py`
leaks a copyright YEAR into what it calls the GRANT, for one named and
reproducible file shape -- the R-package convention, whose entire LICENSE is:

    YEAR: 2024
    COPYRIGHT HOLDER: Some Person

`_COPYRIGHT` matches `COPYRIGHT HOLDER:` and does NOT match `YEAR:`, so the
surviving "grant" is the ten characters `year: 2024`.  The gate's own docstring
promises "what survives is the GRANT and the warranty disclaimer".  For this
shape that promise is FALSE, and the file is published by this KB as carrying a
grant of 10 bytes rather than as carrying NONE.

This module adds exactly one alternative to `_COPYRIGHT` -- `^\s*year\s*:` --
and nothing else, so that the difference measured downstream is attributable to
that one edit and to no other.

Usage:
    python3 -I year_patch.py --self-test
    python3 -I year_patch.py --compare BODY_DIR TSV    # see renorm.py instead
"""
import hashlib
import re
import sys

# --- verbatim from the committed gate -------------------------------------
_COPYRIGHT_ORIG = re.compile(
    r'^\s*(?:#+\s*)?(?:>\s*)?'
    r'(?:copyright\b|\(c\)|\u00a9|all rights reserved\b).*$',
    re.I,
)
# --- THE ONE EDIT: `year:` is a PARTY line, not a GRANT line ---------------
_COPYRIGHT_PATCHED = re.compile(
    r'^\s*(?:#+\s*)?(?:>\s*)?'
    r'(?:copyright\b|\(c\)|\u00a9|all rights reserved\b|year\s*:).*$',
    re.I,
)
_PUNCT = str.maketrans({
    '\u201c': '"', '\u201d': '"', '\u201e': '"', '\u201f': '"',
    '\u2018': "'", '\u2019': "'", '\u201a': "'", '\u201b': "'",
    '\u2013': '-', '\u2014': '-', '\u2010': '-', '\u2011': '-',
    '\u00a0': ' ',
})
_TITLE = re.compile(r'^\s*(?:#+\s*)?(?:>\s*)?(?:the\s+)?[a-z0-9 .\-]*licen[cs]e\b.*$', re.I)


def _normalise(raw: bytes, party) -> tuple[str, int, str]:
    text = raw.decode('utf-8', errors='replace')
    kept = []
    for line in text.splitlines():
        stripped = line.strip().lstrip('>').strip()
        if not stripped:
            continue
        if party.match(stripped) or _TITLE.match(stripped):
            continue
        kept.append(stripped)
    folded = re.sub(r'\s+', ' ', ' '.join(kept)).strip().lower()
    folded = folded.translate(_PUNCT)
    return hashlib.sha256(folded.encode()).hexdigest()[:12], len(folded), folded


def normalise_orig(raw: bytes):
    return _normalise(raw, _COPYRIGHT_ORIG)


def normalise_patched(raw: bytes):
    return _normalise(raw, _COPYRIGHT_PATCHED)


# ---------------------------------------------------------------- controls
# The R convention, verbatim in shape.  This is the body the patch exists for.
_R_LICENSE = b"YEAR: 2024\nCOPYRIGHT HOLDER: Some Person\n"
# Canonical MIT with a year in the copyright line -- MUST BE UNCHANGED.
_MIT = b"""MIT License

Copyright (c) 2021 Alice Ashford

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software, to deal in the Software without restriction.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND.
"""
# A GRANT SENTENCE that merely CONTAINS the word "year" must NOT be dropped:
# the patch anchors on a line that STARTS with `year:`, not on the word.
_YEAR_IN_GRANT = b"""Some License

Copyright (c) 2021 Alice Ashford

Permission is granted for a period of one year: after that it expires.
"""
# A real licence that happens to carry an R-style YEAR: line ALONGSIDE a grant:
# the grant must survive, only the YEAR: line goes.
_MIXED = b"""MIT License

YEAR: 2024
COPYRIGHT HOLDER: Some Person

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software, to deal in the Software without restriction.
"""


def _controls() -> int:
    ok = 0
    rows = []

    # 1. POSITIVE: the shape the patch exists for collapses to 0 under the patch
    #    and does NOT under the committed gate.
    fo, lo, _ = normalise_orig(_R_LICENSE)
    fp, lp, _ = normalise_patched(_R_LICENSE)
    good = lo == 10 and lp == 0
    rows.append(('R convention: 10 B unpatched -> 0 B patched', f'{lo} -> {lp}', good))
    ok += good

    # 2. NEGATIVE: canonical MIT must be BYTE-FOR-BYTE unchanged by the patch.
    mo = normalise_orig(_MIT)
    mp = normalise_patched(_MIT)
    good = mo == mp and mo[1] > 0
    rows.append(('canonical MIT unchanged by the patch', f'{mo[1]} -> {mp[1]}', good))
    ok += good

    # 3. BLAST-RADIUS: the word "year" inside a GRANT SENTENCE survives.
    go = normalise_orig(_YEAR_IN_GRANT)
    gp = normalise_patched(_YEAR_IN_GRANT)
    good = go == gp and 'one year:' in gp[2]
    rows.append(('"a period of one year:" is NOT a party line', f'{go[1]} -> {gp[1]}', good))
    ok += good

    # 4. MIXED: a YEAR: line beside a real grant -- grant survives, line goes.
    xo = normalise_orig(_MIXED)
    xp = normalise_patched(_MIXED)
    good = xo != xp and xp[1] > 0 and 'year: 2024' in xo[2] and 'year: 2024' not in xp[2]
    rows.append(('YEAR: beside a real grant: line goes, grant stays', f'{xo[1]} -> {xp[1]}', good))
    ok += good

    # 5. EMPTINESS: the empty fingerprint is the sha256 of the empty string.
    good = normalise_patched(b'')[0] == hashlib.sha256(b'').hexdigest()[:12]
    rows.append(('empty body -> the canonical EMPTY fingerprint', '0 -> 0', good))
    ok += good

    for label, delta, good in rows:
        print(f'{label:<52} {delta:>14}  {"OK" if good else "FAILED"}')
    print(f'\ncontrols: {ok}/{len(rows)} passed')
    return 0 if ok == len(rows) else 1


if __name__ == '__main__':
    if '--self-test' in sys.argv:
        sys.exit(_controls())
    print(__doc__)
    sys.exit(2)
