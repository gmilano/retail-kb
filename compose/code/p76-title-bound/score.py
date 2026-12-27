#!/usr/bin/env python3
"""p76 score.py -- score 76-P1, 76-P2 and 76-P3 off recensus.tsv.  Reads only;
every figure carries its unit and its denominator."""
import sys
rows = [l.rstrip('\n').split('\t') for l in open(sys.argv[1]) if l.strip() and not l.startswith('#')]
hdr, rows = rows[0], rows[1:]
ix = {k: i for i, k in enumerate(hdr)}
def L(r, arm): return int(r[ix[f'{arm}_len']])
def F(r, arm): return r[ix[f'{arm}_fp']]
N = len(rows)
print(f'corpus = {N} bodies [unit = bodies], control = {sum(r[ix["control"]]=="OK" for r in rows)}/{N} reproduce\n')

zero = {a: [r for r in rows if L(r, a) == 0] for a in ('orig','year','title','both')}
for a in ('orig','year','title','both'):
    print(f'0 B class under arm {a:<6} = {len(zero[a]):>4} bodies')
print()

print('=== 76-P1: bounding _TITLE moves >=3 bodies OUT of the 0 B class ===')
print('    denominator: the 8 bodies at 0 B under the COMMITTED (orig) gate\n')
out_title = [r for r in rows if L(r,'orig') == 0 and L(r,'title') > 0]
out_both  = [r for r in rows if L(r,'orig') == 0 and L(r,'both')  > 0]
for label, s in (('title-bound alone', out_title), ('both patches', out_both)):
    print(f'  left the 0 B class, {label}: {len(s)} of 8')
    for r in s:
        print(f'      {r[0]:<52} {r[2]:<12} raw={r[3]:>4} B  0 -> {L(r,"title" if label.startswith("title") else "both")} B')
print(f'\n  VERDICT 76-P1: {"HIT" if len(out_title) >= 3 else "REFUTED"} '
      f'({len(out_title)} >= 3)' if len(out_title) >= 3 else
      f'\n  VERDICT 76-P1: REFUTED ({len(out_title)} < 3)')
print()
print('  still 0 B after both patches, NAMED (72-D4):')
for r in rows:
    if L(r,'orig') == 0 and L(r,'both') == 0:
        print(f'      {r[0]:<52} {r[2]:<12} raw={r[3]:>4} B')
print()

print('=== 76-P2: the year: patch yields EXACTLY 17 bodies at 0 B ===')
print(f'  year-only arm : {len(zero["year"])} bodies at 0 B  (pass 75 copy measured 17)')
print(f'  both-patch arm: {len(zero["both"])} bodies at 0 B')
print(f'  VERDICT 76-P2 (year-only): {"HIT" if len(zero["year"])==17 else "REFUTED"}')
print(f'  the two patches INTERACT: {"YES" if len(zero["year"]) != len(zero["both"]) else "NO"}'
      f' (year-only {len(zero["year"])} vs both {len(zero["both"])})')
print()

print('=== 76-P3: title bound re-fingerprints <25 of the 1,410 non-zero bodies ===')
nz = [r for r in rows if L(r,'orig') > 0]
ch = [r for r in nz if F(r,'title') != F(r,'orig')]
print(f'  denominator: {len(nz)} bodies with orig_len > 0')
print(f'  fingerprint CHANGED by the title bound: {len(ch)} bodies')
print(f'  VERDICT 76-P3: {"HIT" if len(ch) < 25 else "REFUTED"} ({len(ch)} < 25)')
print()
if ch:
    print('  the re-fingerprinted bodies, NAMED:')
    for r in sorted(ch, key=lambda r: -(L(r,'title')-L(r,'orig'))):
        print(f'      {r[0]:<50} {r[2]:<12} {L(r,"orig"):>5} -> {L(r,"title"):<5} '
              f'(+{L(r,"title")-L(r,"orig")} B)  {F(r,"orig")} -> {F(r,"title")}')
print()
print('=== fingerprint-space effect (the relicence-alarm question) ===')
for a in ('orig','year','title','both'):
    print(f'  distinct fingerprints under arm {a:<6} = {len(set(F(r,a) for r in rows))}')
