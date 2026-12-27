#!/usr/bin/env python3
"""p76 grantclause.py -- the headline, measured rather than asserted.  The
unbounded `_TITLE` deleted lines; this counts how many bodies lost the clause
that IS the grant.  A gate promising "what survives is the GRANT" deleting
"2. Grant of Copyright License" is not a cosmetic defect."""
import collections, importlib.util as u, os, re, sys
_here = os.path.dirname(os.path.abspath(__file__))
def _load(p,n):
    s=u.spec_from_file_location(n,p); m=u.module_from_spec(s); s.loader.exec_module(m); return m
gate=_load(os.path.join(_here,'..','p65-right-to-repair','grant_fingerprint.py'),'gate')
old=_load(sys.argv[3],'old')
rows=[l.rstrip('\n').split('\t') for l in open(sys.argv[1]) if l.strip() and not l.startswith('#')]
hdr,rows=rows[0],rows[1:]; ix={k:i for i,k in enumerate(hdr)}
CLAUSES={
 'Apache-2.0 "Grant of Copyright License"': re.compile(r'grant of copyright licen[cs]e',re.I),
 'Apache-2.0 "Grant of Patent License"':    re.compile(r'grant of patent licen[cs]e',re.I),
 'Apache-2.0 "AS IS" BASIS disclaimer':     re.compile(r'distributed under the licen[cs]e is distributed on an',re.I),
 'Apache-2.0 compliance sentence':          re.compile(r'may not use this file except in compliance',re.I),
 'GPL "this License" operative clause':     re.compile(r'(?:propagate|convey|modify).{0,60}this licen[cs]e',re.I),
}
hit=collections.Counter(); bodies=collections.Counter(); fam=collections.Counter()
tot=0
for r in rows:
    if int(r[ix['orig_len']])==0 or r[ix['title_fp']]==r[ix['orig_fp']]: continue
    tot+=1
    f=os.path.join(sys.argv[2], r[0].replace('/','%')+'__'+r[2].replace('/','%'))
    raw=open(f,'rb').read(); txt=raw.decode('utf-8',errors='replace')
    lost=[]
    for line in txt.splitlines():
        s=line.strip().lstrip('>').strip()
        if not s or old._COPYRIGHT.match(s): continue
        if old._TITLE.match(s) and not gate._TITLE.match(s): lost.append(s)
    joined=' '.join(lost)
    seen=False
    for name,rx in CLAUSES.items():
        if rx.search(joined): hit[name]+=1; seen=True
    low=txt.lower()
    if 'apache license' in low: fam['Apache-2.0']+=1
    elif 'gnu general public' in low or 'gnu affero' in low or 'gnu lesser' in low: fam['GNU family']+=1
    elif 'mozilla public' in low: fam['MPL-2.0']+=1
    elif 'creative commons' in low: fam['Creative Commons']+=1
    elif 'permission is hereby granted' in low: fam['MIT-family']+=1
    else: fam['other / unclassified']+=1
    if seen: bodies['lost >=1 named grant clause']+=1
print(f're-fingerprinted bodies examined: {tot} [unit = bodies]\n')
print('bodies that LOST a named grant clause to the unbounded TITLE regex:')
for k,v in hit.most_common():
    print(f'  {v:>4} bodies  ({100*v/tot:5.1f} % of {tot})  {k}')
print(f'\n  {bodies["lost >=1 named grant clause"]} of {tot} lost AT LEAST ONE of the five '
      f'({100*bodies["lost >=1 named grant clause"]/tot:.1f} %)')
print('\nthe 583 by licence family (from the raw body text):')
for k,v in fam.most_common(): print(f'  {v:>4}  {k}')
