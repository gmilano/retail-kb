#!/usr/bin/env python3
"""Pass 77: WHY did the largest class move by +1? Zero network. Generated."""
import collections, hashlib
RC = "compose/code/p76-title-bound/recensus.tsv"
rows=[]
with open(RC, encoding="utf-8") as fh:
    hdr=fh.readline().rstrip("\n").split("\t"); ci={n:i for i,n in enumerate(hdr)}
    for line in fh: rows.append(line.rstrip("\n").split("\t"))

print("empty-string sha256[:12] =", hashlib.sha256(b"").hexdigest()[:12])
print()
def zero(col_len): return sum(1 for f in rows if f[ci[col_len]]=="0")
print(f"bodies normalising to 0 B, PRE-patch  (orig_len==0) = {zero('orig_len')}  [unit = bodies]")
print(f"bodies normalising to 0 B, POST-patch (both_len==0) = {zero('both_len')}  [unit = bodies]")
print()
print("=== the six newly-emptied bodies: raw size, slug, path ===")
for f in rows:
    if f[ci['both_len']]=="0" and f[ci['orig_len']]!="0":
        print(f"  raw={f[ci['raw']]:>7} B  orig_len={f[ci['orig_len']]:>6} B -> 0 B   {f[ci['slug']]}  {f[ci['path']]}")
print()
print("=== class-level transition map: pre-patch class -> post-patch class(es), for the top pre classes ===")
pre=collections.Counter(f[ci['orig_fp']] for f in rows)
trans=collections.defaultdict(collections.Counter)
for f in rows: trans[f[ci['orig_fp']]][f[ci['both_fp']]]+=1
for fp,n in pre.most_common(6):
    dests=trans[fp]
    kind = "IDENTITY UNCHANGED" if list(dests)==[fp] else ("RELABELLED WHOLESALE" if len(dests)==1 else f"SPLIT into {len(dests)}")
    print(f"  pre {fp} ({n:4d} bodies) -> {kind}")
    for d,c in dests.most_common(4): print(f"        {c:5d} -> {d}")
print()
print("=== which post-patch classes are MERGES of >1 pre-patch class? ===")
rev=collections.defaultdict(collections.Counter)
for f in rows: rev[f[ci['both_fp']]][f[ci['orig_fp']]]+=1
merges=[(fp,srcs) for fp,srcs in rev.items() if len(srcs)>1]
merges.sort(key=lambda x:-sum(x[1].values()))
print(f"post-patch classes formed from more than one pre-patch class = {len(merges)}  [unit = fingerprints]")
for fp,srcs in merges[:6]:
    print(f"  post {fp} ({sum(srcs.values())} bodies) <- {len(srcs)} pre classes: " +
          ", ".join(f"{s}({c})" for s,c in srcs.most_common(5)))
print()
print("=== where did the largest class's +1 come from? ===")
for f in rows:
    if f[ci['both_fp']]=='56959050891f' and f[ci['orig_fp']]!='56959050891f':
        print(f"  {f[ci['slug']]}  {f[ci['path']]}  orig {f[ci['orig_fp']]} @ {f[ci['orig_len']]} B  ->  both 56959050891f @ {f[ci['both_len']]} B")
