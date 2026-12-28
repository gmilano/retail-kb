#!/usr/bin/env python3
"""p81 instrument 6 -- JOIN the two axes. This is the pass's method claim.

Axis A (covering_noun_v2.tsv): what the grant SAYS it covers.
Axis B (dominant.tsv):         what the repository DISTRIBUTES.

Neither axis alone separates a scoping DEFECT from a scoping DECISION. A grant that declines to
say "the Software" is only a defect when axis B CONTRADICTS it. The join is the instrument.
"""
import csv, re, sys
cn={}
for r in csv.reader(open('covering_noun_v2.tsv'), delimiter='\t'):
    # 81-D4: the first draft stripped only `__LICENSE` and `__LICENSE.md`, so the three bodies
    # stored as `__LICENSE.txt` never joined and the cell counts summed to 38 of 41. Caught by
    # checking the total, not by reading the rows. The path suffix is now removed by a pattern
    # over the committed spine's OWN third column rather than by a hand-written list.
    slug = re.sub(r'__[Ll][Ii][Cc][Ee][Nn][SsCc]E?[^_]*$', '', r[0])
    slug = slug.replace('__','/',1)
    cn[slug]=dict(term=r[1], spelling=r[2], n_sw=int(r[4]), verdict=r[6])
dom={}
for r in csv.reader(open('dominant.tsv'), delimiter='\t'):
    dom[r[0]]=dict(files=r[1], ext=r[2], n=r[3], share=r[4], inp80=r[5])

print('slug\tgrant_verdict\tterm\tcode_present\tdominant_ext\tcell')
cells={}
for slug in sorted(dom):
    a=cn.get(slug); b=dom[slug]
    if a is None:
        print(f'UNJOINED\t{slug}', file=__import__('sys').stderr); continue
    code = 'NO-CODE' if b['ext']=='NO-CODE-FILES' else 'CODE'
    says_software = a['verdict']=='CANONICAL' or a['n_sw']>0
    if   says_software and code=='CODE':      cell='AGREE: grant says software, repo ships code'
    elif says_software and code=='NO-CODE':   cell='DISAGREE: grant says software, repo ships NO code'
    elif not says_software and code=='CODE':  cell='DISAGREE: grant avoids software, repo ships code'
    else:                                     cell='AGREE: grant avoids software, repo ships no code'
    cells[cell]=cells.get(cell,0)+1
    print(f"{slug}\t{a['verdict']}\t{a['term']}\t{code}\t{b['ext']}\t{cell}")
import sys
print('---', file=sys.stderr)
for k,v in sorted(cells.items(), key=lambda x:-x[1]): print(f'{v:3}  {k}', file=sys.stderr)
