#!/usr/bin/env python3
"""p81 instrument 7 -- licence FAMILY from the body's self-name.

81-D5: the join's "does the grant say software" axis was satisfied by the BSD-2-Clause warranty
disclaimer ("THIS SOFTWARE IS PROVIDED ... AS IS") and by Apache-2.0's boilerplate, neither of
which is a grant sentence. Before any axis can be read, the licence FAMILY has to be read, and
D81 was selected by LENGTH, which is not a licence identity (pass 65 retired the byte count).
"""
import re, pathlib, sys
from collections import Counter
PATS = [
 ('CC0-1.0',        r'CC0\s*1\.0|Creative Commons Zero'),
 ('Apache-2.0',     r'^\s*Apache License'),
 ('BSD-2-Clause',   r'^\s*BSD 2-Clause'),
 ('BSD-3-Clause',   r'^\s*BSD 3-Clause|Redistributions in binary form.*?name of the copyright holder'),
 ('ISC',            r'^\s*ISC License'),
 ('MPL-2.0',        r'^\s*Mozilla Public License'),
 ('MIT',            r'^\s*(The )?MIT License|Permission is hereby granted, free of charge'),
]
out=[]; c=Counter()
for p in sorted(pathlib.Path('bodies').iterdir()):
    if not p.is_file(): continue
    raw=p.read_text(errors='replace'); head=raw.lstrip()
    fam='UNKNOWN'
    for name,pat in PATS:
        if re.search(pat, head[:400], re.I|re.S|re.M): fam=name; break
    # the grant sentence only, so disclaimer boilerplate cannot vote (81-D5)
    g=re.search(r'Permission is hereby granted.*?(?:conditions:|restriction[^.]*\.)', re.sub(r'\s+',' ',raw), re.I)
    gs=g.group(0) if g else ''
    out.append((p.name, fam, 'yes' if gs else 'no',
                len(re.findall(r'\bsoftware\b', gs, re.I))))
    c[fam]+=1
for r in out: print('\t'.join(map(str,r)))
print('---',file=sys.stderr)
for k,v in c.most_common(): print(f'{v:3}  {k}',file=sys.stderr)
print(f'{sum(c.values()):3}  TOTAL',file=sys.stderr)
