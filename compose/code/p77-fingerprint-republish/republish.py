#!/usr/bin/env python3
"""Pass 77: republish norm_final.tsv's norm_len/fingerprint12 from recensus.tsv's both_len/both_fp.
GENERATED, NEVER TYPED (75-D5, 187-D5). Zero network. Exits 1 if the join is not total."""
import sys, collections

NF = "compose/code/p73-ellipsis-class/norm_final.tsv"
RC = "compose/code/p76-title-bound/recensus.tsv"
OUT = "compose/code/p77-fingerprint-republish/norm_final_v2.tsv"

nf_rows = []
with open(NF, encoding="utf-8") as fh:
    for line in fh:
        f = line.rstrip("\n").split("\t")
        assert len(f) == 7, f"norm_final row has {len(f)} cols"
        nf_rows.append(f)

rc = {}
with open(RC, encoding="utf-8") as fh:
    hdr = fh.readline().rstrip("\n").split("\t")
    ci = {n: i for i, n in enumerate(hdr)}
    for line in fh:
        f = line.rstrip("\n").split("\t")
        rc[(f[ci["slug"]], f[ci["branch"]], f[ci["path"]])] = f

# --- CONTROL 1: the join must be total, both directions ---
nf_keys = {(r[0], r[1], r[2]) for r in nf_rows}
rc_keys = set(rc)
if nf_keys != rc_keys:
    print(f"FAIL: join not total. nf-only={len(nf_keys-rc_keys)} rc-only={len(rc_keys-nf_keys)}")
    sys.exit(1)
print(f"CONTROL 1 join total: {len(nf_rows)} rows, 0 orphans either side  [unit = bodies]")

# --- CONTROL 2: recensus's stored_* must reproduce norm_final's published columns ---
mismatch = 0
for r in nf_rows:
    f = rc[(r[0], r[1], r[2])]
    if f[ci["stored_len"]] != r[4] or f[ci["stored_fp"]] != r[5]:
        mismatch += 1
print(f"CONTROL 2 stored_len/stored_fp reproduce published norm_len/fingerprint12: "
      f"{len(nf_rows)-mismatch}/{len(nf_rows)} exact, {mismatch} mismatched  [unit = bodies]")
if mismatch:
    print("FAIL: recensus's stored columns do not reproduce the published ones; comparison inadmissible")
    sys.exit(1)

# --- CONTROL 3: control column all OK ---
bad = sum(1 for f in rc.values() if f[ci["control"]] != "OK")
print(f"CONTROL 3 arm-A control: {len(rc)-bad}/{len(rc)} OK  [unit = bodies]")
if bad:
    sys.exit(1)

# --- republish, generated ---
orig_fp = collections.Counter(); both_fp = collections.Counter()
orig_of = {}; both_of = {}
moved = 0
with open(OUT, "w", encoding="utf-8") as out:
    for r in nf_rows:
        f = rc[(r[0], r[1], r[2])]
        o_fp, o_len = f[ci["orig_fp"]], f[ci["orig_len"]]
        b_fp, b_len = f[ci["both_fp"]], f[ci["both_len"]]
        orig_fp[o_fp] += 1; both_fp[b_fp] += 1
        orig_of.setdefault(o_fp, []).append(r[0]); both_of.setdefault(b_fp, []).append(r[0])
        if (o_fp, o_len) != (b_fp, b_len):
            moved += 1
        out.write("\t".join([r[0], r[1], r[2], r[3], b_len, b_fp, r[6]]) + "\n")

print()
print("=== REPUBLISHED COLUMN ===")
print(f"rows written            = {len(nf_rows)}  [unit = bodies]")
print(f"bodies whose (fp,len) moved = {moved}  ({100*moved/len(nf_rows):.1f} % of {len(nf_rows)})  [unit = bodies]")
print(f"orig distinct fingerprints  = {len(orig_fp)}  [unit = fingerprints]")
print(f"both distinct fingerprints  = {len(both_fp)}  [unit = fingerprints]")
print()
print("=== THE BAR (77-P1): largest single grant class ===")
o_top, o_n = orig_fp.most_common(1)[0]
b_top, b_n = both_fp.most_common(1)[0]
print(f"PRE-patch  largest class = {o_n} bodies at {o_top}  ({100*o_n/len(nf_rows):.1f} %)")
print(f"POST-patch largest class = {b_n} bodies at {b_top}  ({100*b_n/len(nf_rows):.1f} %)")
print(f"delta = {b_n - o_n:+d} bodies  [unit = bodies]")
print(f"BAR was >= 696. VERDICT: {'HIT' if b_n >= 696 else 'REFUTED'}")
print()
print("=== top 8 classes, post-patch ===")
for fp, n in both_fp.most_common(8):
    print(f"  {n:5d}  {fp}")
print()
print("=== the 56959050891f collision question (nomination clause c) ===")
print(f"orig class 56959050891f holds {orig_fp.get('56959050891f',0)} bodies  [unit = bodies]")
print(f"both class 56959050891f holds {both_fp.get('56959050891f',0)} bodies  [unit = bodies]")
src = set(orig_of.get('56959050891f', []))
dests = collections.Counter()
for r in nf_rows:
    f = rc[(r[0], r[1], r[2])]
    if f[ci["orig_fp"]] == '56959050891f':
        dests[f[ci["both_fp"]]] += 1
print(f"the pre-patch 56959050891f class lands in {len(dests)} post-patch class(es): MERGE/SPLIT test")
for fp, n in dests.most_common(6):
    print(f"  {n:5d} -> {fp}")
print()
print("=== singleton classes (a 'grant' held by exactly one body) ===")
print(f"orig singletons = {sum(1 for v in orig_fp.values() if v==1)}  [unit = fingerprints]")
print(f"both singletons = {sum(1 for v in both_fp.values() if v==1)}  [unit = fingerprints]")
