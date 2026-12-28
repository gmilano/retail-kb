#!/usr/bin/env python3
"""p82 instrument 6 -- pass 81's EXACT term list, extended from its 165-row GNU band to all 722.
Apples to apples: the regex is transcribed verbatim from compose/code/p81-extension-census/
infile_carveout.sh, so the only thing that changes is the denominator.
"""
import re
from fam_one import fam
P81 = re.compile(r'commercial licen|enterprise edition|subscription|proprietary licen|'
                 r'@license Enterprise|Business Source', re.I)
CANON = {'MIT':1020,'Apache-2.0':9713,'GPL-3.0':33731,'AGPL-3.0':33007,'LGPL-3.0':7102,
         'CC0-1.0':6886,'MPL-2.0':15025,'BSD-3-Clause':1420,'BSD-2-Clause':1232,'ISC':629}
tot=exc=hit=hit_any=0
rows=[]
for ln in open('testable_population.tsv'):
    slug,ref,path,raw,net,fp,md5 = ln.rstrip('\n').split('\t')
    safe=slug.replace('/','__')+'__'+path.replace('/','_')
    try: b=open('bodies/'+safe,errors='replace').read()
    except FileNotFoundError: continue
    tot+=1
    f=fam(b); c=CANON.get(f,0); m=P81.search(b)
    if m: hit_any+=1
    if c and int(net)-c > 100:
        exc+=1
        if m: hit+=1; rows.append((slug,path,f,int(net)-c,m.group(0)))
print(f"rows={tot}  with_excess>100={exc}  P81-TERMS_AND_EXCESS={hit}  P81-TERMS_anywhere={hit_any}")
for r in sorted(rows,key=lambda x:-x[3]): print('  %-46s %-12s ex=+%-7s %s" % (r[0],r[2],r[3],r[4]))
