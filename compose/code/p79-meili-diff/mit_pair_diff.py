#!/usr/bin/env python3
"""p79 mit_pair_diff.py — pay nomination 4 (pass 76 n1 / 77 n2 / 78 n4, THREE passes open).

Isolate the difference between this KB's two norm_len==1020 MIT fingerprint classes:
  56959050891f (695 rows)  vs  473b6f26042d (1 row, agentcentral-to/agent-central-mcp)
Both normalise to 1020 B under the COMMITTED gate, so the difference is a SUBSTITUTION.
Controls: gf._controls() before any read (69-D2), plus md5 re-verification of both bodies.
"""
import os, sys, importlib.util, hashlib, difflib
HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location('gf', os.path.join(HERE,'..','p65-right-to-repair','grant_fingerprint.py'))
gf = importlib.util.module_from_spec(spec); spec.loader.exec_module(gf)
gf._controls()
print('gf controls: PASS')

A_md5, B_md5 = '21025fbe04311b598be83ade5355e45b', 'af413a9dc7736f986a76445525052ca6'
A = open(os.path.join(HERE,'mitpair',A_md5),'rb').read()
B = open(os.path.join(HERE,'mitpair',B_md5),'rb').read()
for n,b,e in (('A(695-class)',A,A_md5),('B(singleton)',B,B_md5)):
    got = hashlib.md5(b).hexdigest()
    assert got == e, f'MD5 CONTROL FAILED {n}: {got} != {e}'
    print(f'{n} md5 control: PASS  raw={len(b)} B')

fa, la, na = gf.normalise(A)
fb, lb, nb = gf.normalise(B)
print(f'\nA: fingerprint={fa} norm_len={la}')
print(f'B: fingerprint={fb} norm_len={lb}')
assert fa == '56959050891f', f'class A reproduces as {fa}, expected 56959050891f'
assert fb == '473b6f26042d', f'class B reproduces as {fb}, expected 473b6f26042d'
print('BOTH FINGERPRINTS REPRODUCE EXACTLY under the committed gate.')
print(f'equal normalised length: {la == lb}  ({la} vs {lb})')

na_b = na if isinstance(na,(bytes,bytearray)) else str(na).encode()
nb_b = nb if isinstance(nb,(bytes,bytearray)) else str(nb).encode()
diffs = [(i,na_b[i:i+1],nb_b[i:i+1]) for i in range(min(len(na_b),len(nb_b))) if na_b[i:i+1]!=nb_b[i:i+1]]
print(f'\ndiffering byte POSITIONS in the normalised bodies: {len(diffs)}')
for i,x,y in diffs[:12]:
    print(f'  pos {i}: A={x!r} (0x{x.hex()})  B={y!r} (0x{y.hex()})')
if diffs:
    i0 = diffs[0][0]
    print(f'\ncontext A: ...{na_b[max(0,i0-55):i0+55]!r}...')
    print(f'context B: ...{nb_b[max(0,i0-55):i0+55]!r}...')
    allw = all(x.isspace() or y.isspace() for _,x,y in diffs)
    print(f'\n79-P5 BAR: every differing byte is whitespace/line-ending => {allw}')
    print(f'79-P5 VERDICT: {"HIT" if allw else "REFUTED (falsifier: word character)"}')
