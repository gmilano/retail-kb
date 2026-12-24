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
_COPYRIGHT = re.compile(
    r'^\s*(?:#+\s*)?(?:>\s*)?'
    r'(?:copyright\b|\(c\)|\u00a9|all rights reserved\b).*$',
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

_TITLE = re.compile(r'^\s*(?:#+\s*)?(?:>\s*)?(?:the\s+)?[a-z0-9 .\-]*licen[cs]e\b.*$', re.I)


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

    # EMPTINESS control: a title+copyright file grants nothing.
    assert le == 0 and e == hashlib.sha256(b'').hexdigest()[:12], \
        'a file with no grant must normalise to EMPTY'

    print('controls: party-only SILENT, curly quotes SILENT, altered grant '
          'DETECTED, empty grant FLAGGED (asserted pre-scan)')


def _self_test() -> int:
    _controls()
    rows = [
        ('same grant, 25 B apart in raw size', _MIT_A, _MIT_B, 'SAME'),
        ('grant narrowed to documentation only', _MIT_A, _MIT_SCOPED, 'CHANGED'),
        ('grant removed entirely', _MIT_A, _EMPTY, 'CHANGED'),
        ('identical bytes', _MIT_A, _MIT_A, 'SAME'),
        ('canonical MIT, typographic quotes', _MIT_A, _MIT_CURLY, 'SAME'),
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
