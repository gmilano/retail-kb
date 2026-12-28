#!/usr/bin/env python3
"""p82 -- licence FAMILY from the body's self-name. Ordered and WINDOW-BOUNDED (head[:400]),
which is pass 81 s5's measured-correct form; an unbounded window was 81's published defect.
Extended with the GNU families, which pass 81 handled in a separate band."""
import re, sys
PATS = [
 ('CC0-1.0',      r'CC0\s*1\.0|Creative Commons Zero'),
 ('AGPL-3.0',     r'^\s*GNU AFFERO GENERAL PUBLIC LICENSE'),
 ('LGPL-3.0',     r'^\s*GNU LESSER GENERAL PUBLIC LICENSE'),
 ('GPL-3.0',      r'^\s*GNU GENERAL PUBLIC LICENSE'),
 ('Apache-2.0',   r'^\s*Apache License'),
 ('BSD-2-Clause', r'^\s*BSD 2-Clause'),
 ('BSD-3-Clause', r'^\s*BSD 3-Clause|Redistributions in binary form.*?name of the copyright holder'),
 ('ISC',          r'^\s*ISC License'),
 ('MPL-2.0',      r'^\s*Mozilla Public License'),
 ('MIT',          r'^\s*(The )?MIT License|Permission is hereby granted, free of charge'),
]
def fam(raw):
    head = raw.lstrip()[:400]
    for name, pat in PATS:
        if re.search(pat, head, re.I | re.S | re.M): return name
    return 'UNKNOWN'
if __name__ == '__main__':
    print(fam(open(sys.argv[1], errors='replace').read()))
