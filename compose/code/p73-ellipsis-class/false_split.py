#!/usr/bin/env python3
"""p73 false_split.py — how often does the grant FINGERPRINT split ONE licence in two?

Pass 65 retired the RAW BYTE COUNT as a licence identity and replaced it with the
normalised-grant fingerprint. This pass measures the cost of that replacement on
Apache-2.0: `anthropics/commerce-agents` and `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`
both carry a complete Apache-2.0, both normalise to EXACTLY 8,383 B, and their fingerprints
DIFFER. The whole normalised difference is two characters -- "[]" vs "{}" -- inside the
*"APPENDIX: How to apply the Apache License"*, which is an INSTRUCTION TO THE PUBLISHER and
conveys nothing to a licensee.

So the fingerprint is sensitive in a region where the licence has no legal content, and the
normalised LENGTH -- identical at 8,383 -- could not see it at all. Neither statistic alone
is a licence identity. This script groups by normalised LENGTH and reports every length
carrying more than one fingerprint: the candidate false splits.
"""
import sys, collections
rows = collections.defaultdict(set)
counts = collections.Counter()
rep = {}
for line in open(sys.argv[1]):
    f = line.rstrip('\n').split('\t')
    if len(f) < 6: continue
    slug, nlen, fp = f[0], int(f[4]), f[5]
    rows[nlen].add(fp); counts[fp] += 1; rep.setdefault(fp, slug)
split = {n: fps for n, fps in rows.items() if len(fps) > 1 and n > 0}
tot_fp = sum(len(v) for v in rows.values())
print(f'normalised lengths observed: {len(rows)}   distinct fingerprints: {tot_fp}')
print(f'lengths carrying MORE THAN ONE fingerprint: {len(split)}')
affected = sum(counts[fp] for fps in split.values() for fp in fps)
print(f'repositories sitting on such a length: {affected}\n')
print('TOP 10 CANDIDATE FALSE SPLITS (one length, several fingerprints):')
for n, fps in sorted(split.items(), key=lambda kv: -sum(counts[f] for f in kv[1]))[:10]:
    tot = sum(counts[f] for f in fps)
    print(f'  norm={n:<7} fingerprints={len(fps):<3} repos={tot:<5}')
    for f in sorted(fps, key=lambda x: -counts[x])[:4]:
        print(f'      {f}  n={counts[f]:<5} e.g. {rep[f]}')
