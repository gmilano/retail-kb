#!/usr/bin/env bash
# p73 species_axis.sh — partition the CONVEYS-NOTHING-CANDIDATES into species by MARKERS
# READ FROM THE BYTES, so the partition is generated and never typed from memory.
#
# WHY: media pass 187 (`187-D5`) measured 4 of 9 hand-typed rows WRONG (44.4 %) against
# 0 % on generated rows in the same pass. A hand-read is for the NARRATIVE; the TABLE is
# generated.
#
# THE AXIS. A grant under 400 B normalised says only "the grant is not in this file".
# That splits three ways and the three have OPPOSITE commercial consequences:
#   REFERRAL  — the file NAMES a real licence and says where it is (URL, path, or SPDX id).
#               The repository is licensed; the probe simply looked in the wrong place.
#   VACUOUS   — the file NAMES a licence and points NOWHERE. Nothing conveys.
#   RESERVED  — the file expressly withholds rights ("all rights reserved", "no license is
#               granted", "non-commercial", "contact us"). This is the dangerous species:
#               it is not an incomplete grant, it is a REFUSAL, and a permissive badge over
#               it is a false statement about what a studio may do.
# Usage: ./species_axis.sh <candidates.json> <bodydir>
set -uo pipefail
CAND="${1:?}"; BODY="${2:?}"
printf '%s\t%s\t%s\t%s\t%s\n' slug norm species evidence markers
python3 -I - "$CAND" "$BODY" <<'PY'
import json,sys,re,os
cand,body=sys.argv[1],sys.argv[2]
RESERVED=[r'all rights reserved', r'no license[,]? express or implied[,]? is granted',
          r'strictly prohibited', r'non-?commercial purposes only',
          r'does not follow any standard licen[cs]e', r'prior written permission',
          r'you agree to the terms and conditions']
REFERRAL=[r'https?://\S*(licen[cs]e|creativecommons|gnu\.org|mozilla\.org|apache\.org|nationalarchives|w3\.org|developer\.visa)',
          r'SPDX-License-Identifier', r'LICENSES/', r'see LICENSE', r'/docs/licenses/',
          r'^YEAR:', r'COPYRIGHT HOLDER:', r'licensed under the \[', r'read \[']
out=[]
for x in sorted(json.load(open(cand)),key=lambda d:(d['norm'],d['slug'])):
    raw=open(os.path.join(body,x['md5']),'rb').read().decode('utf-8','replace')
    res=[p for p in RESERVED if re.search(p,raw,re.I|re.M)]
    ref=[p for p in REFERRAL if re.search(p,raw,re.I|re.M)]
    if res: sp,ev='RESERVED',res[0]
    elif ref: sp,ev='REFERRAL',ref[0]
    else: sp,ev='VACUOUS','-'
    out.append((x['slug'],x['norm'],sp,ev,f'res={len(res)},ref={len(ref)}'))
    print(f"{x['slug']}\t{x['norm']}\t{sp}\t{ev[:46]}\t res={len(res)} ref={len(ref)}")
from collections import Counter
c=Counter(o[2] for o in out)
print('\nSPECIES PARTITION (unit = repositories, n=%d):'%len(out),file=sys.stderr)
for k,v in c.most_common(): print(f'  {k:<10} {v:>3}  {100*v/len(out):5.1f} %',file=sys.stderr)
PY
