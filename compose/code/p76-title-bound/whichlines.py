#!/usr/bin/env python3
"""p76 whichlines.py -- 76-P3 was REFUTED by 23x.  This asks WHY: which LINES
does the bounded _TITLE now keep that the unbounded one deleted?  The refutation
is only useful if the mechanism is named."""
import collections
import importlib.util as u
import os
import sys

_here = os.path.dirname(os.path.abspath(__file__))
def _load(p, n):
    s = u.spec_from_file_location(n, p); m = u.module_from_spec(s); s.loader.exec_module(m); return m
gate = _load(os.path.join(_here, '..', 'p65-right-to-repair', 'grant_fingerprint.py'), 'gate')
old = _load(sys.argv[3], 'old')

recensus, bodydir = sys.argv[1], sys.argv[2]
rows = [l.rstrip('\n').split('\t') for l in open(recensus) if l.strip() and not l.startswith('#')]
hdr, rows = rows[0], rows[1:]
ix = {k: i for i, k in enumerate(hdr)}

freq = collections.Counter()
per_body = collections.Counter()
changed = 0
for r in rows:
    if int(r[ix['orig_len']]) == 0 or r[ix['title_fp']] == r[ix['orig_fp']]:
        continue
    changed += 1
    f = os.path.join(bodydir, r[0].replace('/', '%') + '__' + r[2].replace('/', '%'))
    raw = open(f, 'rb').read()
    n = 0
    for line in raw.decode('utf-8', errors='replace').splitlines():
        s = line.strip().lstrip('>').strip()
        if not s or old._COPYRIGHT.match(s):
            continue
        if old._TITLE.match(s) and not gate._TITLE.match(s):
            freq[s] += 1; n += 1
    per_body[n] += 1

print(f'bodies re-fingerprinted by the title bound: {changed} [unit = bodies]')
print(f'distinct LINES rescued: {len(freq)}   total rescues: {sum(freq.values())}\n')
print('lines newly KEPT in 20 or more bodies:')
for line, c in freq.most_common():
    if c < 20: break
    print(f'  {c:>5}x  {line[:108]}')
print('\nrescued lines PER BODY (how many lines each affected body got back):')
for n, c in sorted(per_body.items()):
    print(f'  {n:>3} line(s) rescued : {c:>4} bodies')
print(f'\nrescued lines by LENGTH of the pre-"licen[cs]e" run:')
import re
buck = collections.Counter()
for line, c in freq.items():
    m = re.match(r'^\s*(?:#+\s*)?(?:>\s*)?(?:the\s+)?([a-z0-9 .\-]*)licen[cs]e\b(.*)$', line, re.I)
    if m:
        pre, tail = len(m.group(1)), len(m.group(2))
        key = 'prefix>30' if pre > 30 else ('tail>30' if tail > 30 else 'other')
        buck[key] += c
for k, v in buck.most_common():
    print(f'  {k:<12} {v:>6} rescues')
