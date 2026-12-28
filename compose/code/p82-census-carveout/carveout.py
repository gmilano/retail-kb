#!/usr/bin/env python3
"""p82 instrument 5 -- THE IN-FILE CARVE-OUT CENSUS over all 722 testable rows (82-P1).

Probe set as sealed: family from the body's self-name (ordered, window-bounded) -> canonical
length for that family -> EXCESS -> grep the file for commercial terms, recording whether the
match sits BEYOND the canonical length (i.e. inside the excess region) or before it.
Never length alone (pass 81 s1 is why).
"""
import re, sys, csv
from fam_one import fam

# canonical NORMALISED lengths. MIT is the sealed 1,020 B; the rest are taken as the MODE of
# net_bytes within the family IN THIS CORPUS and printed, so the arithmetic is auditable.
SEALED = {'MIT': 1020}
TERMS = re.compile(r'commercial licen|commercial purpose|commercial use|enterprise edition|'
                   r'enterprise licen|subscription|proprietary licen|all rights reserved|'
                   r'Business Source|non-commercial|noncommercial', re.I)

rows = []
with open('testable_population.tsv') as fh:
    for ln in fh:
        slug, ref, path, raw, net, fp, md5 = ln.rstrip('\n').split('\t')
        safe = slug.replace('/', '__') + '__' + path.replace('/', '_')
        try:
            body = open('bodies/' + safe, errors='replace').read()
        except FileNotFoundError:
            continue
        rows.append([slug, path, int(raw), int(net), fam(body), body])

# modal normalised length per family, measured
from collections import Counter, defaultdict
modes = {}
byfam = defaultdict(list)
for r in rows: byfam[r[4]].append(r[3])
for f, v in byfam.items():
    modes[f] = Counter(v).most_common(1)[0][0]
canon = dict(modes); canon.update(SEALED)

w = csv.writer(sys.stdout, delimiter='\t', lineterminator='\n')
w.writerow(['slug','path','family','net','canon','excess','n_terms','first_term','offset','in_excess_region'])
hits_sealed = 0; testable_with_canon = 0
for slug, path, raw, net, f, body in rows:
    c = canon.get(f, 0)
    if f == 'UNKNOWN' or c == 0:
        ex = None
    else:
        ex = net - c
        testable_with_canon += 1
    m = TERMS.search(body)
    n = len(TERMS.findall(body))
    off = m.start() if m else -1
    inx = 'n/a'
    if m and ex is not None:
        inx = 'yes' if off > c else 'no'
    # the SEALED probe set: an excess over the family canonical, AND a commercial term in the file
    sealed_hit = (ex is not None and ex > 100 and n > 0)
    if sealed_hit: hits_sealed += 1
    if n > 0 or (ex is not None and ex > 100):
        w.writerow([slug, path, f, net, c, '' if ex is None else ex, n,
                    (m.group(0) if m else ''), off, inx])
print('--- MODAL NORMALISED LENGTH PER FAMILY (measured in this corpus) ---', file=sys.stderr)
for f in sorted(byfam, key=lambda k: -len(byfam[k])):
    print(f'{len(byfam[f]):4}  {f:14} modal_net={modes[f]}  canon_used={canon.get(f,0)}', file=sys.stderr)
print(f'--- rows={len(rows)}  with_known_family_canon={testable_with_canon}  '
      f'SEALED_PROBE_HITS={hits_sealed}', file=sys.stderr)
