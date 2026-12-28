#!/usr/bin/env python3
"""p80 filter.py — reduce the raw enumeration to GENUINE grant-file paths.
The enumeration pattern was deliberately over-inclusive (safe direction): it matched
source files such as `app/Classes/Notice.php` and `noticeApi.js` because `NOTICE`
matches case-insensitively at the start of a basename. Those are filtered HERE, after
a complete enumeration, never by narrowing the enumeration itself (79-D5/78-D1)."""
import re, sys, os
GRANT = re.compile(r'^(LICEN[CS]E|COPYING|NOTICE|ENTERPRISE)[A-Za-z0-9._-]*$', re.I)
SUFFIX = re.compile(r'^[A-Za-z0-9._-]*-(LICEN[CS]E|EE)[A-Za-z0-9._-]*$', re.I)
# a basename that is a source file, not a grant
CODE = re.compile(r'\.(php|js|ts|tsx|jsx|vue|py|go|rs|java|cs|rb|json|yml|yaml|xml|html|css|scss|svg|png|lock|sql|sh|cshtml|razor|twig|blade)$', re.I)
rows=[]
for line in open('entries.tsv', encoding='utf-8'):
    slug,branch,path = line.rstrip('\n').split('\t')
    base = os.path.basename(path)
    if CODE.search(base):            # Notice.php, noticeApi.js, ns-...-license-selection.vue
        rows.append((slug,branch,path,'SOURCE-FILE-NOT-A-GRANT')); continue
    if GRANT.match(base) or SUFFIX.match(base):
        depth = path.count('/')
        rows.append((slug,branch,path,'ROOT' if depth==0 else 'NON-ROOT'))
    else:
        rows.append((slug,branch,path,'UNCLASSIFIED'))
with open('filtered.tsv','w',encoding='utf-8') as f:
    for r in rows: f.write('\t'.join(r)+'\n')
from collections import Counter
c=Counter(r[3] for r in rows)
print('raw entries:', len(rows))
for k,v in sorted(c.items()): print(f'  {k:26} {v}')
print()
print('=== GRANT FILES BY REPO (root first) ===')
from collections import defaultdict
d=defaultdict(list)
for slug,branch,path,kind in rows:
    if kind in ('ROOT','NON-ROOT'): d[slug].append((kind,path))
for slug in sorted(d):
    items=sorted(d[slug], key=lambda x:(x[0]!='ROOT', x[1]))
    print(f'{slug}  ({len(items)})')
    for kind,path in items: print(f'    [{kind:8}] {path}')
