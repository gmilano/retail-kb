#!/usr/bin/env python3
"""p75 title_defect.py -- `75-D2`: does the COMMITTED gate's `_TITLE` regex
delete whole PROSE PARAGRAPHS, not just title lines?

Found by reading a body, not a count: `IABTechLab/AAMP`'s 197-byte LICENSE is a
single-line referral notice and the committed gate normalises it to 0 B, i.e.
reports NO GRANT.  The verdict is right by accident; the mechanism is wrong.
`_TITLE` is `^\\s*(?:#+\\s*)?(?:>\\s*)?(?:the\\s+)?[a-z0-9 .\\-]*licen[cs]e\\b.*$`
-- it is unbounded in length, so ANY line whose text up to the word "license"
uses only letters, digits, spaces, dots and hyphens is dropped ENTIRELY,
however long and whatever it says after that word.

This script does not patch anything.  It measures the reach of the defect on the
committed gate and on this KB's own corpus.
"""
import importlib.util as u
import os
import sys

_here = os.path.dirname(os.path.abspath(__file__))
spec = u.spec_from_file_location(
    'gf', os.path.join(_here, '..', 'p65-right-to-repair', 'grant_fingerprint.py'))
gf = u.module_from_spec(spec)
spec.loader.exec_module(gf)

CASES = [
    ('a real one-line GRANT by reference',
     b'This software is released under the MIT license.', 'DELETED = defect'),
    ('a one-line grant with a COMMA before the word',
     b'Permission is granted to all, under this license.', 'kept = safe'),
    ('AAMP\'s actual referral paragraph (one line, 197 B)',
     b'This repository is a direfctory of Protocols and SDKs listed under AAMP '
     b'initiative. Each specificaiton or code repository listed in Readme file '
     b'will have the license in  its respective repository.', 'DELETED = defect'),
    ('CC BY-SA by reference, one line',
     b'This work is licensed under a Creative Commons Attribution-ShareAlike '
     b'3.0 Unported License.', 'DELETED = defect'),
    ('an ordinary MIT title line (the regex\'s actual job)',
     b'MIT License', 'DELETED = correct'),
    ('a grant sentence with NO title word at all',
     b'Permission is hereby granted, free of charge, to any person.', 'kept = safe'),
]

print(f"{'case':<52}{'raw':>6}{'norm':>6}  outcome")
bad = 0
for label, body, want in CASES:
    _, ln, _ = gf.normalise(body)
    outcome = 'DELETED ENTIRELY' if ln == 0 else f'kept ({ln} B)'
    flag = ''
    if ln == 0 and 'defect' in want:
        bad += 1
        flag = '  <-- 75-D2'
    print(f'{label:<52}{len(body):>6}{ln:>6}  {outcome}{flag}')
print(f'\n{bad} of {len(CASES)} cases show a PROSE PARAGRAPH deleted by a TITLE regex')
sys.exit(0)
