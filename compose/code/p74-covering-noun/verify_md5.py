#!/usr/bin/env python3
"""p74 verify_md5.py -- 74-P7: do the 22 bodies still match pass 73's stored md5?

A census is only a denominator while its bodies still return the same bytes.
This re-reads the stored raw_md5 from norm_final.tsv (committed at ece7ff3) and
compares it with what raw.githubusercontent.com returned this pass.
"""
import hashlib, pathlib, sys
# PASS-74 DEFECT, caught by reading this script's own output (70-R5) before the
# figure was published: v1 keyed the stored md5 by FINGERPRINT.  695 of the 1,418
# rows share fingerprint 56959050891f, so the dict kept whichever repository came
# last and the check compared one repository's bytes against another's md5.  It
# reported 6 of 22 "DRIFT" where there was none.  THE FINGERPRINT EXISTS IN ORDER
# TO EQUATE BODIES WITH DIFFERENT RAW BYTES -- the whole raw spread is the
# copyright line -- so raw_md5 is NOT a function of the fingerprint and keying a
# raw-byte check by it is a category error.  Keyed by (slug, branch, path) below.
stored = {}
for line in open(sys.argv[1]):
    f = line.rstrip('\n').split('\t')
    if len(f) < 7: continue
    stored[(f[0], f[1], f[2])] = (int(f[3]), f[6])   # slug/branch/path -> (raw_len, raw_md5)
root = pathlib.Path(sys.argv[3])
ok = drift = missing = 0
for line in open(sys.argv[2]):
    f = line.rstrip('\n').split('\t')
    fp, slug, branch, path = f[1], f[4], f[5], f[6]
    p = root / f'{fp}.txt'
    if not p.exists():
        print(f'MISSING   {fp} {slug}'); missing += 1; continue
    raw = p.read_bytes()
    got = hashlib.md5(raw).hexdigest()
    s_len, s_md5 = stored[(slug, branch, path)]
    if got == s_md5 and len(raw) == s_len:
        ok += 1
    else:
        drift += 1
        print(f'DRIFT     {fp} {slug}: stored md5={s_md5} len={s_len} -> got md5={got} len={len(raw)}')
print(f'\nreproduced={ok} drifted={drift} missing={missing} of {ok+drift+missing}')
