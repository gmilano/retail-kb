#!/usr/bin/env python3
"""p74 split_enum.py -- enumerate the diff-and-classify WORK SET from pass 73's
committed fingerprint census, without a single network call.

Pass 73 nominated: for every body whose normalised length matches a canonical
anchor but whose FINGERPRINT does not, diff it against the anchor and classify
the substitution as NOUN SWAP / TYPOGRAPHIC / CLAUSE EDIT.

The floor it named was "all 941 repositories sitting on a multi-fingerprint
length".  This script states the honest reduction up front: bodies sharing a
fingerprint are IDENTICAL after normalisation, so 941 repositories collapse to
a far smaller number of DISTINCT NORMALISED BODIES.  Diffing one representative
per fingerprint covers all 941 -- that is a property of the fingerprint, not a
sample.

Input: norm_final.tsv  (slug, branch, file, raw_len, norm_len, fp12, raw_md5)
Output: workset.tsv    (norm_len, fp12, n_repos, role, representative_slug)
        role = MAJORITY (the length's most common fingerprint) or MINORITY.
"""
import sys, collections

by_len = collections.defaultdict(collections.Counter)
rep = {}
rows_by_fp = collections.defaultdict(list)
for line in open(sys.argv[1]):
    f = line.rstrip('\n').split('\t')
    if len(f) < 6:
        continue
    slug, branch, path, raw, nlen, fp = f[0], f[1], f[2], f[3], int(f[4]), f[5]
    by_len[nlen][fp] += 1
    rep.setdefault(fp, (slug, branch, path, raw))
    rows_by_fp[fp].append(slug)

split = {n: c for n, c in by_len.items() if len(c) > 1 and n > 0}
total_repos = sum(sum(c.values()) for c in split.values())
total_fps = sum(len(c) for c in split.values())
minority = sum(len(c) - 1 for c in split.values())

print(f'population (reachable grants at the pinned ref) = {sum(sum(c.values()) for c in by_len.values())} rows')
print(f'distinct normalised lengths                     = {len(by_len)}')
print(f'lengths carrying MORE THAN ONE fingerprint      = {len(split)}')
print(f'repositories sitting on such a length           = {total_repos}')
print(f'DISTINCT NORMALISED BODIES among those          = {total_fps}   <-- the real work set')
print(f'  of which MAJORITY (one per length)            = {len(split)}')
print(f'  of which MINORITY (the candidates)            = {minority}')
print()
with open(sys.argv[2], 'w') as out:
    for n in sorted(split, key=lambda k: -sum(split[k].values())):
        ranked = split[n].most_common()
        for i, (fp, cnt) in enumerate(ranked):
            role = 'MAJORITY' if i == 0 else 'MINORITY'
            slug, branch, path, raw = rep[fp]
            out.write(f'{n}\t{fp}\t{cnt}\t{role}\t{slug}\t{branch}\t{path}\t{raw}\n')
            print(f'  norm={n:<7} {role:<9} fp={fp} n={cnt:<4} {slug} @{branch}/{path}')
