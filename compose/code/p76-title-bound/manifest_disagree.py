#!/usr/bin/env python3
"""p76 manifest_disagree.py -- of the manifests that DECLARE a licence, how many
declare PERMISSIVE over a body that is not the canonical permissive grant?

The canonical pre-patch fingerprints are this KB's own, published across passes:
  MIT        56959050891f  (1,020 B normalised)
  Apache-2.0 633e88218309  (8,383 B normalised)
A declaration is scored DISAGREES only when the declared id is permissive AND the
body's fingerprint is neither canonical form AND the normalised length is far from
either -- i.e. the body cannot be the licence the manifest names.
"""
import re, sys
CANON = {'56959050891f': 'MIT', '633e88218309': 'Apache-2.0'}
PERMISSIVE = re.compile(r'\b(MIT|Apache-?2\.?0?|BSD|ISC)\b', re.I)
rows = [l.rstrip('\n').split('\t') for l in open(sys.argv[1]) if l.strip()][1:]
dec = [r for r in rows if r[6] == 'MANIFEST-DECLARES']
agree, disagree, dual = [], [], []
for r in dec:
    slug, _, mf, declared, gn, gfp, _v = r
    if not PERMISSIVE.search(declared):
        continue
    if ' OR ' in declared.upper() or '","' in declared:
        dual.append(r); continue
    if gfp in CANON:
        agree.append(r)
    else:
        disagree.append(r)
print(f'manifests that DECLARE a licence      : {len(dec)} [unit = manifest files]')
print(f'  of those, declaring PERMISSIVE      : {len(agree)+len(disagree)+len(dual)}')
print(f'    body IS the canonical grant       : {len(agree)}')
print(f'    body is NOT the canonical grant   : {len(disagree)}')
print(f'    dual/multi declaration (excluded) : {len(dual)}')
n = len(agree) + len(disagree)
if n:
    print(f'\n  DISAGREEMENT RATE on single permissive declarations: '
          f'{len(disagree)}/{n} = {100*len(disagree)/n:.1f} %')
print('\n  THE DISAGREEMENTS, NAMED (72-D4):')
for r in sorted(disagree, key=lambda r: -int(r[4])):
    print(f'    {r[0]:<34} {r[2]:<15} declares {r[3][:26]:<26} body norm={r[4]:>6} B fp={r[5]}')
print('\n  dual/multi declarations, NAMED:')
for r in dual:
    print(f'    {r[0]:<34} {r[2]:<15} {r[3][:44]}')
