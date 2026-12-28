#!/usr/bin/env python3
"""p80 spine_join.py — 80-P3: do the two committed census spines agree ANYWHERE?
Pays nomination 2 of passes 77/78/79. A corpus with two spines is a corpus with none;
this says which retirement is safe."""
import os
HERE=os.path.dirname(os.path.abspath(__file__))
V1=os.path.join(HERE,'..','p73-ellipsis-class','norm_final.tsv')
V2=os.path.join(HERE,'..','p77-fingerprint-republish','norm_final_v2.tsv')
def load(p):
    d={}
    for line in open(p,encoding='utf-8'):
        f=line.rstrip('\n').split('\t')
        if len(f)<6: continue
        d[(f[0],f[1],f[2])]=f
    return d
a,b=load(V1),load(V2)
common=sorted(set(a)&set(b))
print(f'v1 rows: {len(a)}   v2 rows: {len(b)}   common keys: {len(common)}')
print(f'v1-only: {len(set(a)-set(b))}   v2-only: {len(set(b)-set(a))}')
agree=[k for k in common if a[k][5]==b[k][5]]
disagree=[k for k in common if a[k][5]!=b[k][5]]
print(f'\nfingerprint12 AGREE   : {len(agree)}  ({100*len(agree)/len(common):.1f} % of common)')
print(f'fingerprint12 DISAGREE: {len(disagree)}  ({100*len(disagree)/len(common):.1f} % of common)')
# does norm_len agree where fp agrees?
nl_agree=sum(1 for k in common if a[k][4]==b[k][4])
print(f'norm_len AGREE        : {nl_agree}  ({100*nl_agree/len(common):.1f} %)')
# raw_len should ALWAYS agree (same bytes upstream) - a control
raw_agree=sum(1 for k in common if a[k][3]==b[k][3])
print(f'raw_len AGREE (CONTROL, expect 100 %): {raw_agree}  ({100*raw_agree/len(common):.1f} %)')
print('\n=== first 5 AGREEING rows ===')
for k in agree[:5]: print('  ',k[0],k[2],'raw',a[k][3],'norm',a[k][4],'fp',a[k][5])
print('\n=== first 5 DISAGREEING rows (v1 -> v2) ===')
for k in disagree[:5]:
    print(f'   {k[0]:40} {k[2]:18} raw {a[k][3]:>7}  norm {a[k][4]:>6} -> {b[k][4]:>6}   fp {a[k][5]} -> {b[k][5]}')
# is the delta constant?
deltas={}
for k in disagree:
    try: d=int(b[k][4])-int(a[k][4])
    except ValueError: continue
    deltas[d]=deltas.get(d,0)+1
print('\n=== norm_len delta (v2 - v1) distribution, top 10 ===')
for d,c in sorted(deltas.items(), key=lambda x:-x[1])[:10]:
    print(f'   delta {d:>+7} : {c} rows')
