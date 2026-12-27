#!/usr/bin/env python3
r"""Grant-fingerprint gate — pass 65, retail KB. INDUSTRY-AGNOSTIC.

WHY THIS EXISTS
---------------
Pass 64 of this KB used a RAW BYTE COUNT as a relicence detector and scored
**0 true positives against 10 alarms**: nine alarms were a trailing newline and
the tenth was a carve-out it could not characterise.  Pass 65 then sealed
`65-P1` to test the follow-on theory that every pre-pass-57 byte count in this
repository is one byte short.  **`65-P1` was REFUTED 0-of-8**: all eight files
matched their stored count exactly.

So the byte count is not off by one.  It is simply **not a licence identity** at
all.  Pass 65 measured why: across 12 MIT-family files on the right-to-repair
plane the RAW sizes span **1,065-1,237 B**, yet **9 of them normalise to one
identical grant** (1,020 B).  The entire raw spread is the COPYRIGHT LINE - the
holder's name and year - and nothing else.

    A licence's identity is its GRANT TEXT.  The byte count is the grant text
    plus somebody's name, and names are not law.

This gate therefore adjudicates by normalised grant, never by size.  It is the
companion to `compose/pass57_mitnorm.py`: that one answers "is this canonical
MIT?", this one answers "did the grant CHANGE between two observations?", which
is the question a relicence detector is actually asking.

CONTRACT
--------
Controls are asserted BEFORE any corpus is read, per this KB's standing rule
that the defect has been in the MEASURER four passes running.  The gate refuses
to publish a verdict unless a negative control (altered grant) is DETECTED and
a positive control (same grant, different copyright line) is SILENT.  A gate
that cannot discriminate must not be allowed to answer.

Usage:
    python3 -I grant_fingerprint.py --self-test
    python3 -I grant_fingerprint.py OLD_FILE NEW_FILE      # relicence check
    python3 -I grant_fingerprint.py --fingerprint FILE...  # print identities
Exit 1 on a detected grant change or a failed control; 0 otherwise.
"""
import hashlib
import re
import sys

# Lines that carry a PARTY, not a GRANT.  These are the whole raw-byte spread.
# PASS 76 PATCH 1, landing `74-P8` in the GATE rather than in a copy: `year:` is
# a PARTY line, not a GRANT line.  The R-package convention writes a whole LICENSE
# as two lines -- `YEAR: 2024` / `COPYRIGHT HOLDER: Some Person`.  `copyright\b`
# matched the second and NOTHING matched the first, so the surviving "grant" was
# the ten characters `year: 2024` and this KB published 9 such bodies as carrying
# a grant.  The gate's own docstring promises "what survives is the GRANT and the
# warranty disclaimer"; for that shape the promise was FALSE.  Anchored on a line
# that STARTS with `year:`, never on the word, so "a period of one year:" inside a
# grant sentence survives -- control 7 below.
_COPYRIGHT = re.compile(
    r'^\s*(?:#+\s*)?(?:>\s*)?'
    r'(?:copyright\b|\(c\)|\u00a9|all rights reserved\b|year\s*:).*$',
    re.I,
)
# PASS 65 DEFECT, found by this gate's OWN first adversarial corpus run and
# fixed here rather than worked around: `elliot-eriksson/...federated-system`
# writes canonical MIT with TYPOGRAPHIC quotation marks - (the \u201csoftware\u201d) -
# where every other MIT file on the plane uses ASCII ("software").  The grant is
# legally identical; only the typography differs.  Unfolded, this gate called it
# a DIFFERENT GRANT while `compose/pass57_mitnorm.py` correctly called it
# canonical MIT - a FALSE POSITIVE, the exact failure mode a relicence detector
# exists to avoid.  Fifth consecutive pass of this KB in which the defect was in
# the MEASURER and not the corpus.  The control below locks it shut.
_PUNCT = str.maketrans({
    '\u201c': '"', '\u201d': '"', '\u201e': '"', '\u201f': '"',
    '\u2018': "'", '\u2019': "'", '\u201a': "'", '\u201b': "'",
    '\u2013': '-', '\u2014': '-', '\u2010': '-', '\u2011': '-',
    '\u00a0': ' ',
})

# PASS 76 PATCH 2, landing `75-D2`.  THE UNBOUNDED FORM WAS:
#     r'^\s*(?:#+\s*)?(?:>\s*)?(?:the\s+)?[a-z0-9 .\-]*licen[cs]e\b.*$'
# `[a-z0-9 .\-]*` and `.*$` are BOTH unbounded, so a regex whose only job is to
# drop a TITLE LINE dropped any PROSE PARAGRAPH whose text up to the word
# licence/license used only letters, digits, spaces, dots and hyphens -- however
# long, and whatever it said afterwards.  Pass 75 measured 3 of 6 control cases
# deleted entirely, INCLUDING A REAL ONE-LINE GRANT BY REFERENCE
# ("This software is released under the MIT license.").  A title regex was
# deleting grants and the resulting 0 B verdict was right by accident.
#
# TWO BOUNDS, because one is not enough and they do DIFFERENT work:
#   * the PRE-run {0,30} separates a title from a sentence.  The longest real
#     licence-title prefix this KB has catalogued is "GNU AFFERO GENERAL PUBLIC "
#     (26 chars); the shortest prose prefix measured is "This software is
#     released under the MIT " (40).  30 sits in that gap.
#   * the TAIL bound {0,30} catches the referral shape whose PREFIX is short:
#     "See the LICENSE file in the root of this repository for the full license
#     text." has a prefix of 8 and must NOT be deleted -- it is a grant by
#     reference.  The prefix bound alone keeps that line DELETED.
# KNOWN AND MEASURED COST, recorded rather than hidden: a long-form Creative
# Commons title ("Creative Commons Attribution 4.0 International License",
# prefix 46) is now KEPT, and so is a merged title+copyright line
# ("MIT License Copyright (c) 2021 Alice Ashford", tail 32).  Both are
# UNDER-stripping.  Under-stripping splits one grant into two fingerprints; the
# unbounded form DELETED grants outright.  The failure directions are not
# symmetric and the bound deliberately chooses the recoverable one.
_TITLE = re.compile(
    r'^\s*(?:#+\s*)?(?:>\s*)?(?:the\s+)?[a-z0-9 .\-]{0,30}licen[cs]e\b.{0,30}$', re.I)


def normalise(raw: bytes) -> tuple[str, int, str]:
    """Return (fingerprint12, normalised_length, normalised_text).

    Drops the copyright/party lines and the title, folds whitespace, and
    lowercases.  What survives is the GRANT and the warranty disclaimer.
    """
    text = raw.decode('utf-8', errors='replace')
    kept = []
    for line in text.splitlines():
        stripped = line.strip().lstrip('>').strip()
        if not stripped:
            continue
        if _COPYRIGHT.match(stripped) or _TITLE.match(stripped):
            continue
        kept.append(stripped)
    folded = re.sub(r'\s+', ' ', ' '.join(kept)).strip().lower()
    folded = folded.translate(_PUNCT)
    fp = hashlib.sha256(folded.encode()).hexdigest()[:12]
    return fp, len(folded), folded


# ---------------------------------------------------------------- controls
_MIT_A = b"""MIT License

Copyright (c) 2021 Alice Ashford

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software, to deal in the Software without restriction.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND.
"""
# Same grant, a LONGER name and a different year: 25 raw bytes apart.
_MIT_B = b"""MIT License

Copyright (c) 2026 Bartholomew Winterbourne-Fitzgerald

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software, to deal in the Software without restriction.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND.
"""
# Grant genuinely narrowed - this MUST be caught.
_MIT_SCOPED = b"""MIT License

Copyright (c) 2021 Alice Ashford

Permission is hereby granted, free of charge, to any person obtaining a copy
of the documentation files only, to deal in the Software without restriction.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND.
"""
# REGRESSION CONTROL for the pass-65 defect: canonical MIT, curly quotes.
_MIT_CURLY = _MIT_A.replace(b'"AS IS"', '\u201cAS IS\u201d'.encode())

_EMPTY = b"MIT License\n\nCopyright (c) 2026 Nobody\n"

# PASS 69: THE REFLOW CONTROL, added to close `68-D3` -- WHICH IS A MISDIAGNOSIS.
# Pass 68 recorded: "grant_fingerprint.py reports a relicence between two identical
# licences because its normaliser does not collapse line-wrapping", and prescribed
# "one re.sub(r'\s+', ' ', ...)".  THAT SUBSTITUTION HAS BEEN AT LINE 85 SINCE PASS 65.
# Pass 69 tested the claim instead of applying the prescription: one grant body
# re-wrapped at 72 and 96 columns, re-wrapped with CRLF line endings, and collapsed
# onto a single line with three trailing newlines -- 3 distinct RAW sizes -- all four
# produce ONE fingerprint.  The property the defect says is missing already holds.
#
#   68-D3 did not name the two files it was observed on, so it cannot be reproduced
#   and cannot be retired.  A defect entry without its corpus is unfalsifiable.
#
# The repair for a misdiagnosis is a CONTROL, not a second copy of the fix: this locks
# the property shut so no later pass re-prescribes it.
_MIT_REFLOW = _MIT_A.replace(
    b"Permission is hereby granted, free of charge, to any person obtaining a copy\nof this software, to deal in the Software without restriction.",
    b"Permission is hereby granted, free of charge,\nto any person obtaining a copy of this software,\nto deal in the Software without restriction.")
_MIT_CRLF = _MIT_A.replace(b"\n", b"\r\n")

# PASS 76 CONTROLS for the two patches landed above.  Asserted BEFORE any corpus
# read, like every other control in this gate, because the defect has been in the
# MEASURER for six consecutive passes of this KB.
#
# The R-package convention, verbatim in shape.  This is the body PATCH 1 exists
# for: unpatched it normalises to the ten characters `year: 2024`.
_R_LICENSE = b"YEAR: 2024\nCOPYRIGHT HOLDER: Some Person\n"
# BLAST-RADIUS control for PATCH 1: the word "year" inside a GRANT SENTENCE, with
# a colon after it, must SURVIVE.  The patch anchors on a line START, not a word.
_YEAR_IN_GRANT = b"""Some License

Copyright (c) 2021 Alice Ashford

Permission is granted for a period of one year: after that it expires.
"""
# The three bodies PATCH 2 exists for -- all three were DELETED ENTIRELY by the
# unbounded `_TITLE`, and the first is a REAL GRANT BY REFERENCE.  These are pass
# 75's `title_defect.py` failing cases, landed here as regression controls so no
# later pass can re-introduce the unbounded form without a red test.
_REFERRAL_MIT = b"This software is released under the MIT license.\n"
_REFERRAL_AAMP = (
    b"This repository is a direfctory of Protocols and SDKs listed under AAMP "
    b"initiative. Each specificaiton or code repository listed in Readme file "
    b"will have the license in  its respective repository.\n")
_REFERRAL_CC = (
    b"This work is licensed under a Creative Commons Attribution-ShareAlike "
    b"3.0 Unported License.\n")
# The SHORT-PREFIX referral: prefix is 8 chars, so the prefix bound alone would
# still delete it.  This is why `_TITLE` carries a TAIL bound as well.
_REFERRAL_SEE = (
    b"See the LICENSE file in the root of this repository for the full license "
    b"text.\n")
# NEGATIVE controls for PATCH 2: these are TITLES and must STILL be deleted.
_TITLES_STILL_STRIPPED = [
    b"MIT License", b"The MIT License (MIT)", b"MIT Licence",
    b"Apache License, Version 2.0", b"GNU LESSER GENERAL PUBLIC LICENSE",
    b"GNU AFFERO GENERAL PUBLIC LICENSE", b"BSD 3-Clause License",
    b"## License", b"ISC License", b"Mozilla Public License Version 2.0",
    b"GNU GENERAL PUBLIC LICENSE Version 3, 29 June 2007",
]


def _controls() -> None:
    """Asserted BEFORE any corpus read.  Misfire => AssertionError, no verdict."""
    a, la, _ = normalise(_MIT_A)
    b, lb, _ = normalise(_MIT_B)
    s, _, _ = normalise(_MIT_SCOPED)
    e, le, _ = normalise(_EMPTY)

    # POSITIVE control: a 25-byte raw difference that is PURELY the party line
    # must be invisible.  This is the exact case the byte detector fails.
    assert len(_MIT_A) != len(_MIT_B), 'controls must differ in RAW size'
    assert a == b, f'party-only change must be SILENT, got {a} vs {b}'
    assert la == lb, 'normalised lengths must match for a party-only change'

    # NEGATIVE control: a narrowed grant must be DETECTED.
    assert a != s, 'an altered GRANT must be detected'

    # TYPOGRAPHY control (pass-65 defect): curly quotes are not a relicence.
    c, lc, _ = normalise(_MIT_CURLY)
    assert len(_MIT_CURLY) != len(_MIT_A), 'curly control must differ in RAW size'
    assert c == a, f'typographic quotes must be SILENT, got {c} vs {a}'
    assert lc == la, 'normalised length must survive quote folding'

    # REFLOW control (pass 69, closing 68-D3): line-wrapping is not a relicence.
    r, lr, _ = normalise(_MIT_REFLOW)
    w, lw, _ = normalise(_MIT_CRLF)
    assert len(_MIT_REFLOW) != len(_MIT_A) or len(_MIT_CRLF) != len(_MIT_A), \
        'reflow controls must differ in RAW size'
    assert r == a, f're-wrapping must be SILENT, got {r} vs {a}'
    assert w == a, f'CRLF line endings must be SILENT, got {w} vs {a}'
    assert lr == la and lw == la, 'normalised length must survive reflow'

    # EMPTINESS control: a title+copyright file grants nothing.
    assert le == 0 and e == hashlib.sha256(b'').hexdigest()[:12], \
        'a file with no grant must normalise to EMPTY'

    # PASS 76 / PATCH 1 -- `year:` is a party line.
    ry, lry, _ = normalise(_R_LICENSE)
    assert lry == 0, \
        f'the R convention grants NOTHING; got {lry} B of "grant"'
    assert ry == hashlib.sha256(b'').hexdigest()[:12], \
        'the R convention must carry the canonical EMPTY fingerprint'

    # PASS 76 / PATCH 1 BLAST RADIUS -- canonical MIT is byte-for-byte unchanged.
    # `_MIT_A` carries `Copyright (c) 2021`, i.e. a YEAR, and must be untouched.
    assert la > 0, 'canonical MIT must still carry a grant after PATCH 1'
    assert 'permission is hereby granted' in normalise(_MIT_A)[2], \
        'PATCH 1 must not touch the MIT grant sentence'
    g, lg, gt = normalise(_YEAR_IN_GRANT)
    assert 'one year:' in gt, \
        '"a period of one year:" is a GRANT, not a party line -- PATCH 1 over-reached'

    # PASS 76 / PATCH 2 -- a TITLE regex must not eat a GRANT BY REFERENCE.
    for _label, _body in (('MIT by reference', _REFERRAL_MIT),
                          ('AAMP referral paragraph', _REFERRAL_AAMP),
                          ('CC BY-SA by reference', _REFERRAL_CC),
                          ('"See the LICENSE file" referral', _REFERRAL_SEE)):
        _, _ln, _ = normalise(_body)
        assert _ln > 0, \
            f'75-D2 REGRESSION: _TITLE deleted a grant by reference ({_label})'

    # PASS 76 / PATCH 2 NEGATIVE -- real titles must STILL be stripped, or the
    # bound has broken the only job the regex has.
    for _t in _TITLES_STILL_STRIPPED:
        _, _ln, _ = normalise(_t)
        assert _ln == 0, f'_TITLE no longer strips a real title: {_t!r}'

    print('controls: party-only SILENT, curly quotes SILENT, REFLOW+CRLF SILENT, '
          'altered grant DETECTED, empty grant FLAGGED, '
          'YEAR: STRIPPED + MIT grant intact (p76/1), '
          f'{len(_TITLES_STILL_STRIPPED)} titles stripped + 4 referral grants KEPT (p76/2) '
          '(asserted pre-scan)')


def _self_test() -> int:
    _controls()
    rows = [
        ('same grant, 25 B apart in raw size', _MIT_A, _MIT_B, 'SAME'),
        ('grant narrowed to documentation only', _MIT_A, _MIT_SCOPED, 'CHANGED'),
        ('grant removed entirely', _MIT_A, _EMPTY, 'CHANGED'),
        ('identical bytes', _MIT_A, _MIT_A, 'SAME'),
        ('canonical MIT, typographic quotes', _MIT_A, _MIT_CURLY, 'SAME'),
        ('same grant, re-wrapped at a different width', _MIT_A, _MIT_REFLOW, 'SAME'),
        ('same grant, CRLF line endings', _MIT_A, _MIT_CRLF, 'SAME'),
        ('R convention vs an empty body (p76/1)', _R_LICENSE, _EMPTY, 'SAME'),
        ('MIT vs a one-line MIT BY REFERENCE (p76/2)', _MIT_A, _REFERRAL_MIT, 'CHANGED'),
        ('two different referral grants (p76/2)', _REFERRAL_AAMP, _REFERRAL_CC, 'CHANGED'),
    ]
    ok = 0
    for label, old, new, want in rows:
        got = 'SAME' if normalise(old)[0] == normalise(new)[0] else 'CHANGED'
        verdict = 'as expected' if got == want else f'WRONG (wanted {want})'
        ok += got == want
        print(f'{label:<44} raw{len(old):>5}->{len(new):<5} {got:<8} {verdict}')
    print(f'\nself-test: {ok}/{len(rows)} passed')
    return 0 if ok == len(rows) else 1


def main(argv: list[str]) -> int:
    if '--self-test' in argv:
        return _self_test()
    if '--fingerprint' in argv:
        _controls()
        paths = [a for a in argv if a != '--fingerprint']
        if not paths:
            print('usage: --fingerprint FILE...', file=sys.stderr)
            return 2
        print(f"{'file':<52} {'grant-fp':<14}{'norm':>6}{'raw':>8}")
        for p in paths:
            with open(p, 'rb') as fh:
                raw = fh.read()
            fp, ln, _ = normalise(raw)
            flag = '  <-- NO GRANT' if ln == 0 else ''
            print(f'{p.split("/")[-1]:<52} {fp:<14}{ln:>6}{len(raw):>8}{flag}')
        return 0
    paths = [a for a in argv if not a.startswith('--')]
    if len(paths) != 2:
        print(__doc__)
        return 2
    _controls()
    with open(paths[0], 'rb') as fh:
        old = fh.read()
    with open(paths[1], 'rb') as fh:
        new = fh.read()
    fo, lo, _ = normalise(old)
    fn, ln, _ = normalise(new)
    print(f'old: {fo} ({lo} B normalised, {len(old)} B raw)')
    print(f'new: {fn} ({ln} B normalised, {len(new)} B raw)')
    if fo == fn:
        print('VERDICT: grant UNCHANGED '
              f'(raw differs by {len(new) - len(old):+d} B, which is the party line)')
        return 0
    print('VERDICT: GRANT CHANGED - read both by hand')
    return 1


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
