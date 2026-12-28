#!/usr/bin/env python3
"""p79 gate.py — run the COMMITTED normalisation gate over every body fetched this pass.
Catches altered grants the way pass 79 caught `agent-central-mcp`'s software->metadata swap:
a body can be the right LENGTH and the right TITLE and still not grant what it appears to.
"""
import os, importlib.util, glob, hashlib
HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location('gf', os.path.join(HERE,'..','p65-right-to-repair','grant_fingerprint.py'))
gf = importlib.util.module_from_spec(spec); spec.loader.exec_module(gf)
gf._controls(); print('gf controls: PASS\n')

CANON_MIT = open(os.path.join(HERE,'..','p73-ellipsis-class','control_canonical_mit.txt'),'rb').read()
mit_fp, mit_len, _ = gf.normalise(CANON_MIT)
print(f'canonical MIT reference: {mit_fp} @ {mit_len} B\n')
rows=[]
for p in sorted(glob.glob(os.path.join(HERE,'bodies','*'))):
    b=open(p,'rb').read()
    fp,nlen,_=gf.normalise(b)
    name=os.path.basename(p)
    # does the normalised body still contain MIT's operative noun?
    low=b.lower()
    noun = b'software' in low
    rows.append((name,len(b),nlen,fp,'MIT-MATCH' if fp==mit_fp else '-', 'software' if noun else 'NO-"software"'))
w=max(len(r[0]) for r in rows)
print(f'{"body".ljust(w)}  {"raw":>6} {"norm":>6}  {"fingerprint":12}  {"vs canon MIT":12}  operative-noun')
for r in rows:
    print(f'{r[0].ljust(w)}  {r[1]:6} {r[2]:6}  {r[3]:12}  {r[4]:12}  {r[5]}')
print('\nbodies gated:', len(rows))
print('MIT-fingerprint matches:', sum(1 for r in rows if r[4]=='MIT-MATCH'))
print('bodies with NO "software" noun:', [r[0] for r in rows if r[5].startswith('NO')])
