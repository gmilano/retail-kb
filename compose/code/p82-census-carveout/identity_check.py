#!/usr/bin/env python3
"""p82 instrument 7 -- byte identity vs the pass-77 census, computed from the FILES, not from a
column of fetched.tsv. 82-D1: fetch_all.sh's `read` absorbed two spine fields into one variable,
so its byte_identity column was off by one and its "diff=0" was a FALSE ZERO for all 722 rows.
"""
import hashlib, os
same = diff = missing = 0
rows = []
for ln in open('testable_population.tsv'):
    slug, ref, path, raw, net, fp, md5 = ln.rstrip('\n').split('\t')
    safe = slug.replace('/', '__') + '__' + path.replace('/', '_')
    p = 'bodies/' + safe
    if not os.path.exists(p):
        missing += 1; continue
    h = hashlib.md5(open(p, 'rb').read()).hexdigest()
    if h == md5: same += 1
    else: diff += 1; rows.append((slug, ref, path, raw, os.path.getsize(p), md5, h))
print(f"bodies_on_disk={same+diff}  byte_identical_to_census={same}  CHANGED={diff}  missing={missing}")
for r in rows: print('  CHANGED %-48s %-10s %-14s census=%sB/%s  now=%sB/%s' %
                     (r[0], r[1], r[2], r[3], r[5][:12], r[4], r[6][:12]))
