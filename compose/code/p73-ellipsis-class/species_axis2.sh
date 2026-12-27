#!/usr/bin/env bash
# p73 species_axis2.sh — the FOUR-species partition. v1 (`species_axis.sh`) is KEPT UNPATCHED
# and both partitions are published, so the first reading and the corrected one are legible.
#
# `73-D3`, found by cross-reading v1's output against this pass's own hand-read (70-R5):
#   v1 classed `DEFRA/epr-*` VACUOUS because its referral regex required `https?://` and the
#   body writes `www.nationalarchives.gov.uk/doc/open-government-licence/version/3` with NO
#   SCHEME. v1 also classed `gflohr/e-invoice-eu`, `techtemplemy/mcp-myinvois` and
#   `xiongchiamiov/ifixit-repairability-scores` VACUOUS -- all three carry the COMPLETE WTFPL,
#   and `shyampandey1104/frappe-...` the COMPLETE ISC. A complete licence can be SHORT.
#
# THE SPECIES, in precedence order:
#   COMPLETE-SHORT — the file holds a whole recognised licence that is simply short (WTFPL,
#                    ISC/0BSD-family permission grant). NOT a defect. The bar's blind spot.
#   RESERVED       — rights expressly WITHHELD. The dangerous species: not an incomplete
#                    grant but a refusal, and a permissive badge over it is a false statement.
#   REFERRAL       — names a real licence and says where its text is: URL (scheme OPTIONAL),
#                    repo path, SPDX id, or R/CRAN's `YEAR:`/`COPYRIGHT HOLDER:` convention
#                    where the licence is named in DESCRIPTION.
#   VACUOUS        — names a licence (or nothing) and points NOWHERE. Nothing conveys.
set -uo pipefail
python3 -I - "${1:?candidates.json}" "${2:?bodydir}" <<'PY'
import json,sys,re,os
from collections import Counter
cand,body=sys.argv[1],sys.argv[2]
SHORT=[r'DO WHAT THE FUCK YOU WANT TO PUBLIC LICENSE',
       r'Permission to use, copy, modify,? and distribute this software for any purpose']
RESERVED=[r'all rights reserved', r'no licen[cs]e[,]? express or implied[,]? is granted',
          r'strictly prohibited', r'non-?commercial purposes only',
          r'does not follow any standard licen[cs]e',
          r'you agree to the terms and conditions']
REFERRAL=[r'(?:https?://|www\.)\S*(?:licen[cs]e|creativecommons|gnu\.org|mozilla\.org|apache\.org|nationalarchives|w3\.org|opensource\.org)',
          r'SPDX-License-Identifier', r'LICENSES/', r'LICENSE-(?:APACHE|MIT|GPL)',
          r'/docs/licenses/', r'^\s*YEAR:', r'COPYRIGHT HOLDER:',
          r'Licensed under the Apache License, Version 2\.0',
          r'licensed under (?:a|the) (?:\[)?(?:Creative Commons|Mozilla|W3C|Open Government|GNU|Server Side)',
          r'(?:triple|dual)[- ]licen[cs]e', r'Licensed under either of',
          r'Public domain \(US Government work', r'as noted\s+in the applicable header',
          r'will have the license in\s+its respective repository',
          r'GNU GENERAL PUBLIC LICENSE Version 2']
rows=[]
for x in sorted(json.load(open(cand)),key=lambda d:(d['norm'],d['slug'])):
    raw=open(os.path.join(body,x['md5']),'rb').read().decode('utf-8','replace')
    hit=lambda ps:[p for p in ps if re.search(p,raw,re.I|re.M)]
    sh,res,ref=hit(SHORT),hit(RESERVED),hit(REFERRAL)
    if sh:    sp,ev='COMPLETE-SHORT',sh[0]
    elif res: sp,ev='RESERVED',res[0]
    elif ref: sp,ev='REFERRAL',ref[0]
    else:     sp,ev='VACUOUS','(names a licence or nothing; points nowhere)'
    rows.append((x['slug'],x['norm'],x['raw'],sp,ev))
    print(f"{x['slug']}\t{x['norm']}\t{x['raw']}\t{sp}\t{ev[:60]}")
c=Counter(r[3] for r in rows)
print(f'\nFOUR-SPECIES PARTITION (unit = repositories, n={len(rows)}):',file=sys.stderr)
for k,v in c.most_common(): print(f'  {k:<16}{v:>3}  {100*v/len(rows):5.1f} %',file=sys.stderr)
PY
