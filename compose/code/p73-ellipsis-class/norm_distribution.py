#!/usr/bin/env python3
"""p73 norm_distribution.py — the ELLIPSIS-CLASS census.

THE NOMINATION (retail pass 72, intel/trends.md §9), carried verbatim:
    run grant_fingerprint.py over every licence body this KB can reach for its own
    published rows at a pinned ref, report the distribution of NORMALISED GRANT LENGTH,
    and flag every body whose normalised grant is < 400 B as CONVEYS-NOTHING-CANDIDATE.

WHY NORMALISED AND NOT RAW: pass 65 measured that the entire raw-byte spread of an MIT
family is the COPYRIGHT LINE. Pass 72 found a LICENSE whose grant sentence ends in a
literal ellipsis: 123 B raw, 79 B normalised. Badge, filename, existence and a raw-size
lower bound all pass that file. Only the normalised grant catches it.

THE CONTROLS ARE grant_fingerprint.py's OWN (7/7, asserted by importing it), plus one
asserted here: canonical MIT must land ABOVE the bar, so the bar is not a restatement of
"MIT is short".
"""
import os, sys, json, importlib.util

HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location(
    'gf', os.path.join(HERE, '..', 'p65-right-to-repair', 'grant_fingerprint.py'))
gf = importlib.util.module_from_spec(spec); spec.loader.exec_module(gf)

BAR = 400

def main():
    census, bodydir, out = sys.argv[1], sys.argv[2], sys.argv[3]
    gf._controls()                                    # 69-D2: before any corpus read
    # BAR control: canonical MIT must be ABOVE the bar, else the bar just means "MIT".
    mit_fp, mit_len, _ = gf.normalise(open(
        os.path.join(HERE, 'control_canonical_mit.txt'), 'rb').read())
    assert mit_len > BAR, f'BAR CONTROL FAILED: canonical MIT normalises to {mit_len} <= {BAR}'
    print(f'bar control: canonical MIT = {mit_fp} @ {mit_len} B normalised, ABOVE the {BAR} B bar')

    rows, fps, cands = [], {}, []
    seen_md5 = {}
    for line in open(census):
        f = line.rstrip('\n').split('\t')
        if len(f) < 6 or f[5] == '-':
            continue
        slug, branch, sp, http, raw, md5 = f[0], f[1], f[2], f[3], int(f[4]), f[5]
        if md5 not in seen_md5:
            p = os.path.join(bodydir, md5)
            if not os.path.exists(p):
                continue
            seen_md5[md5] = gf.normalise(open(p, 'rb').read())
        fp, nlen, _ = seen_md5[md5]
        rows.append((slug, branch, sp, raw, nlen, fp, md5))
        fps.setdefault(fp, []).append(slug)
        if nlen < BAR:
            cands.append((slug, branch, sp, raw, nlen, fp, md5))

    with open(out, 'w') as fh:
        for r in rows:
            fh.write('\t'.join(str(x) for x in r) + '\n')

    n = len(rows)
    print(f'\nreachable grants normalised: {n}')
    print(f'distinct normalised grants (fingerprints): {len(fps)}')
    buckets = [(0, 1), (1, 100), (100, 200), (200, 400), (400, 600), (600, 900),
               (900, 1100), (1100, 2000), (2000, 10000), (10000, 10**9)]
    print('\nNORMALISED GRANT LENGTH DISTRIBUTION (unit = repositories)')
    for lo, hi in buckets:
        c = sum(1 for r in rows if lo <= r[4] < hi)
        label = f'{lo}-{hi-1} B' if hi < 10**9 else f'{lo}+ B'
        print(f'  {label:>14} : {c:>5}  {100*c/n:5.2f} %' + ('   <-- UNDER THE BAR' if hi <= BAR else ''))
    print(f'\nCONVEYS-NOTHING-CANDIDATES (normalised < {BAR} B): '
          f'{len(cands)} of {n} = {100*len(cands)/n:.3f} %')
    print('\nTOP 5 FINGERPRINTS, each with a NAMED representative (72-D4):')
    for fp, slugs in sorted(fps.items(), key=lambda kv: -len(kv[1]))[:5]:
        ln = next(r[4] for r in rows if r[5] == fp)
        print(f'  {fp} @ {ln:>5} B  n={len(slugs):>5}  e.g. {sorted(slugs)[0]}')
    json.dump([{'slug': c[0], 'branch': c[1], 'spelling': c[2], 'raw': c[3],
                'norm': c[4], 'fp': c[5], 'md5': c[6]} for c in cands],
              open(out + '.candidates.json', 'w'), indent=1)
    print(f'\ncandidates written to {out}.candidates.json')
    return 0

if __name__ == '__main__':
    sys.exit(main())
