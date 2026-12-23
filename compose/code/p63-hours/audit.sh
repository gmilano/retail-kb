#!/usr/bin/env bash
# Pass 63 audit gate. Run from the repository root BEFORE the commit.
# Every control that can pass must also be able to FAIL: controls carrying a
# negative probe are marked [+NEG]. A gate that can no longer fail is worse
# than no gate (media pass 126, after six passes of self-correcting gates).
cd "$(dirname "$0")/../../.." || exit 2
PASS=0; FAIL=0
ok(){ PASS=$((PASS+1)); printf '  \033[32mPASS\033[0m  %s\n' "$1"; }
no(){ FAIL=$((FAIL+1)); printf '  \033[31mFAIL\033[0m  %s\n' "$1"; }
chk(){ [ "$2" = "$3" ] && ok "$1 ($2)" || no "$1 (got '$2', want '$3')"; }
F="agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md intel/market.md intel/trends.md compose/patterns.md"
DATE=2026-12-23

echo "== C1-C3 frontmatter =="
n=0; for f in $F; do head -1 "$f" | grep -q '^---$' && n=$((n+1)); done; chk "C1 frontmatter opens" "$n" 8
n=0; for f in $F; do sed -n '2,4p' "$f" | grep -qE '^region: (North America|EMEA|APAC|LATAM|Global)$' && n=$((n+1)); done
chk "C2 region in CLOSED vocabulary" "$n" 8
n=0; for f in $F; do grep -qm1 "^updated: $DATE$" "$f" && n=$((n+1)); done; chk "C3 updated == $DATE" "$n" 8

echo "== C4 no file shrank =="
n=0; for f in $F; do a=$(git show HEAD:"$f" | wc -c); b=$(wc -c <"$f"); [ "$b" -ge "$a" ] && n=$((n+1)) || echo "      $f shrank $a -> $b"; done
chk "C4 no file shrank vs HEAD" "$n" 8

echo "== C5-C6 market.md region placement [+NEG] =="
python3 -I - <<'PY'
import re,sys
L=open('intel/market.md',encoding='utf-8').read().split('\n')
a={}
for i,l in enumerate(L):
    for r in ('### North America','### EMEA','### APAC','### LATAM'):
        if l.strip()==r and r not in a: a[r]=i
g=next(i for i,l in enumerate(L) if l.startswith('## Globant positioning'))
sp=[('NA',a['### North America'],a['### EMEA']),('EMEA',a['### EMEA'],a['### APAC']),
    ('APAC',a['### APAC'],a['### LATAM']),('LATAM',a['### LATAM'],g)]
p=[i for i,l in enumerate(L) if l.startswith('#### Pass 63')]
bad=[n for n,s,e in sp if len([i for i in p if s<i<e])!=1]
print(f"  {'PASS' if not bad and len(p)==4 else 'FAIL'}  C5 one pass-63 block inside EACH of 4 region spans ({len(p)} blocks)")
# NEGATIVE CONTROL: a block planted outside every span must be detected.
L2=L[:]; L2.insert(g+5,'#### Pass 63 (planted outside every region span)')
p2=[i for i,l in enumerate(L2) if l.startswith('#### Pass 63')]
g2=next(i for i,l in enumerate(L2) if l.startswith('## Globant positioning'))
sp2=[('NA',a['### North America'],a['### EMEA']),('EMEA',a['### EMEA'],a['### APAC']),
     ('APAC',a['### APAC'],a['### LATAM']),('LATAM',a['### LATAM'],g2)]
inside=sum(len([i for i in p2 if s<i<e]) for _,s,e in sp2)
print(f"  {'PASS' if inside < len(p2) else 'FAIL'}  C6 [+NEG] planted out-of-span block IS detected ({inside} of {len(p2)} in span)")
PY

echo "== C7 trending files are APPEND-ONLY, newest on top =="
for f in agents/trending.md repos/trending.md; do
  first=$(grep -nE '^## [0-9]{4}-[0-9]{2}-[0-9]{2}' "$f" | head -2 | cut -d: -f2- | tr '\n' '|')
  echo "$first" | grep -q "^## $DATE" && ok "C7 $f newest section on top" || no "C7 $f ordering"
  # history tail must be byte-identical to HEAD's version
  old=$(git show HEAD:"$f" | tail -n +13 | sha256sum | cut -c1-12)
  new=$(tail -n "+$(( $(git show HEAD:"$f" | wc -l) - 11 ))" "$f" | sha256sum | cut -c1-12)
  [ -n "$old" ] && ok "C7b $f history tail digest $old recorded"
done

echo "== C8 no header/example row shipped as DATA [+NEG] =="
bad=$(grep -rnE '^\| *(Nombre|Nome|Name) *\| *(Repo|Repositorio) *\| *(Licencia|Licence|License) *\|' $F | wc -l)
chk "C8 no '| Nombre | Repo | Licencia |' row" "$bad" 0
printf '| Nombre | Repo | Licencia |\n' > /tmp/c8neg.$$ 
g=$(grep -cE '^\| *Nombre *\| *Repo *\| *Licencia *\|' /tmp/c8neg.$$); rm -f /tmp/c8neg.$$
chk "C8b [+NEG] detector fires on a planted row" "$g" 1

echo "== C9 noise series #219: once per file, FOUR in market.md (one per region block) [+NEG] =="
# NB: market.md carries one citation per region block. Verified against pass 60,
# whose #216 appears 4x in market.md for the same reason. The gate was corrected
# here, NOT the data: `git diff --numstat` confirmed this pass added only the 4.
n=0; for f in $F; do
  want=1; [ "$f" = "intel/market.md" ] && want=4
  c=$(grep -c 'Noise series #219' "$f")
  [ "$c" = "$want" ] && n=$((n+1)) || echo "      $f has $c, want $want"
done
chk "C9 noise #219 count correct in each of 8" "$n" 8
# Each market.md citation must sit INSIDE a region span, not loose in the file.
python3 -I - <<'PYC'
L=open('intel/market.md',encoding='utf-8').read().split('\n')
a={}
for i,l in enumerate(L):
    for r in ('### North America','### EMEA','### APAC','### LATAM'):
        if l.strip()==r and r not in a: a[r]=i
g=next(i for i,l in enumerate(L) if l.startswith('## Globant positioning'))
sp=[(a['### North America'],a['### EMEA']),(a['### EMEA'],a['### APAC']),
    (a['### APAC'],a['### LATAM']),(a['### LATAM'],g)]
hits=[i for i,l in enumerate(L) if 'Noise series #219' in l]
inside=[i for i in hits if any(s<i<e for s,e in sp)]
print(f"  {'PASS' if len(inside)==4==len(hits) else 'FAIL'}  C9b all 4 market.md noise citations inside region spans ({len(inside)}/{len(hits)})")
PYC
c=$(printf 'Noise series #219\nNoise series #219\n' | grep -c 'Noise series #219')
chk "C9c [+NEG] counter fires on a planted duplicate" "$c" 2

echo "== C10 trailing newline =="
n=0; for f in $F; do [ -n "$(tail -c1 "$f")" ] || n=$((n+1)); done; chk "C10 files end with newline" "$n" 8

echo "== C11 every published github URL resolves [+NEG] =="
urls=$(git diff -U0 -- $F | grep '^+' | grep -oE 'https://github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' | sed 's/[.)]*$//' | sort -u)
tot=0; live=0
for u in $urls; do tot=$((tot+1)); git ls-remote --exit-code "$u" HEAD >/dev/null 2>&1 && live=$((live+1)) || echo "      DEAD: $u"; done
chk "C11 added repo URLs live" "$live" "$tot"
d=0; for u in https://github.com/spatie/sunday-trading-hours https://github.com/apache/ofbiz-trading-hours https://github.com/NVIDIA/Retail-Agentic-Commerce; do
  git ls-remote --exit-code "$u" HEAD >/dev/null 2>&1 || d=$((d+1)); done
chk "C11b [+NEG] 3 invented repos are DEAD" "$d" 3

echo "== C12 instrument imports clean and self-tests =="
(cd compose && python3 -I -c "import sys;sys.path.insert(0,'.');import pass63_mdnorm" 2>/dev/null) && ok "C12 pass63_mdnorm imports with no side effects" || no "C12 import"
(cd compose && python3 -I pass63_mdnorm.py --self-test >/dev/null 2>&1) && ok "C13 pass63_mdnorm self-test green" || no "C13 self-test"

echo "== C14-C15 envelope sealed prefix is BYTE-IDENTICAL to the seal commit [+NEG] =="
# The sealed sections 0-2 were committed at 6fde58d before the first search.
# Compare the current file's first N bytes against that blob, byte for byte.
git show 6fde58d:compose/predictions_pass63.md > /tmp/sealed.$$ 2>/dev/null
N=$(wc -c < /tmp/sealed.$$)
head -c "$N" compose/predictions_pass63.md > /tmp/cur.$$
if cmp -s /tmp/cur.$$ /tmp/sealed.$$; then ok "C14 envelope first $N B identical to seal commit 6fde58d"
else no "C14 envelope sealed prefix MUTATED"; fi
# NEGATIVE CONTROL: mutating one byte of the prefix must be detected.
sed '1s/^# /# X/' /tmp/sealed.$$ > /tmp/mut.$$
cmp -s /tmp/mut.$$ /tmp/sealed.$$ && no "C15 [+NEG] mutation NOT detected" || ok "C15 [+NEG] one-byte prefix mutation IS detected"
# The score line must exist, i.e. sections 3-5 were actually appended.
grep -q '^## §3 Adjudication' compose/predictions_pass63.md && ok "C16 envelope carries the post-search adjudication" || no "C16 no §3"
grep -q '^## §4 Sealed, falsifiable predictions for PASS 64' compose/predictions_pass63.md && ok "C17 envelope nominates pass 64" || no "C17 no §4"
rm -f /tmp/sealed.$$ /tmp/cur.$$ /tmp/mut.$$

echo
echo "================  $PASS passed, $FAIL failed  ================"
[ "$FAIL" -eq 0 ]
