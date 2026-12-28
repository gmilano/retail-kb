#!/usr/bin/env python3
"""p80 spine_crossval.py — which spine do THIS PASS's fresh bodies agree with?
The two spines were both committed by earlier passes. Neither is privileged by age.
This pass fetched 30 bodies independently; their (norm_len, fingerprint12) under the
SAME committed gate is an external referee."""
import os
HERE=os.path.dirname(os.path.abspath(__file__))
# values measured this pass, by the committed gate, over freshly fetched bodies
FRESH = {
 'Apache-2.0': ('9713','406b7e107ef1'),
 'GPL-3.0':    ('33731','eb24cf3d3933'),
 'MIT-canon':  ('1020','56959050891f'),
}
def load(p):
    d={}
    for line in open(p,encoding='utf-8'):
        f=line.rstrip('\n').split('\t')
        if len(f)<6: continue
        d[(f[0],f[1],f[2])]=f
    return d
a=load(os.path.join(HERE,'..','p73-ellipsis-class','norm_final.tsv'))
b=load(os.path.join(HERE,'..','p77-fingerprint-republish','norm_final_v2.tsv'))
common=sorted(set(a)&set(b))
dis=[k for k in common if a[k][5]!=b[k][5]]
print(f'disagreeing rows: {len(dis)}\n')
tot_v1=tot_v2=0
for name,(nl,fp) in FRESH.items():
    v1=sum(1 for k in dis if a[k][5]==fp)
    v2=sum(1 for k in dis if b[k][5]==fp)
    tot_v1+=v1; tot_v2+=v2
    print(f'{name:12} fp={fp}  -> v1 matches this pass: {v1:4}   v2 matches this pass: {v2:4}')
print(f'\nTOTAL over the three families measured fresh this pass:')
print(f'  rows where V1 agrees with this pass : {tot_v1}')
print(f'  rows where V2 agrees with this pass : {tot_v2}')
if tot_v1+tot_v2:
    print(f'  v2 share: {100*tot_v2/(tot_v1+tot_v2):.1f} %')
