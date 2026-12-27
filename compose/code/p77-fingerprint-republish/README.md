# p77 — the fingerprint column republished under the patched gate

Instruments for retail pass 77. **The headline cost ZERO network calls**: it is a join over two files already
committed at pass-76 HEAD `006eab4`, pinned **by blob** rather than by path.

| file | what it does | network |
|---|---|---|
| `seal_inputs.sh` | seal-time census. Asserts both input blobs, exits 1 on drift. Reads `orig_fp` only — **never** `both_fp` | none |
| `republish.py` | regenerates `norm_len`/`fingerprint12` from `recensus.tsv`'s `both_len`/`both_fp`. 3 controls, exits 1 on any failure | none |
| `mechanism.py` | why the largest class moved: transition map, merge detection, the 0 B population | none |
| `norm_final_v2.tsv` | **the republished column** — 1,418 rows, 7 cols, generated never typed | none |
| `supply_sweep.sh` | 12 queries × 2 pages over `gh api search/repositories` | GitHub API |
| `sweep_raw.tsv` | 1,636 deduped sweep rows | — |
| `suffix_reuse_probe.sh` | `77-P2` + `77-P6`: 7 paths × 120 named slugs = 840 probes | raw.githubusercontent |
| `suffix_reuse.tsv` | the 840 probe results (3 × 200, 837 × 404) | — |
| `verify_new.sh` | existence by `git ls-remote --symref` (branch is READ), licence body fetch at 6 spellings | both |
| `newverify.tsv` | the 13 verified candidate rows | — |

## Reproduce

```sh
bash compose/code/p77-fingerprint-republish/seal_inputs.sh HEAD   # exits 1 if an input blob moved
python3 -I compose/code/p77-fingerprint-republish/republish.py    # exits 1 if the join is not total
python3 -I compose/code/p77-fingerprint-republish/mechanism.py
python3 -I compose/code/p65-right-to-repair/grant_fingerprint.py --self-test   # 10/10
```

## Headline figures

- **1,418 bodies; 254 → 248 distinct fingerprints; largest class 695 → 696 (`+1`); 595 (42.0 %) moved.**
- **196 of 248 classes are singletons (79.0 %); only 52 hold ≥ 2 bodies.** Quote **52**, not 248.
- **0 B bodies 8 → 14**: 9 newly emptied (all `orig_len` **exactly 10 B**, the R convention), **3 rescued**,
  5 unchanged. `8 − 3 + 9 = 14`.
- Canonical Apache-2.0 is **`406b7e107ef1` @ 9,713 B**; `633e88218309` @ 8,383 B is **retired**.

## Known defect in this directory's own output

**`mechanism.py` prints the heading "the six newly-emptied bodies" and then lists NINE rows** (`77-D3`). The
`+6` is the **net** change; the listing is the **gross**. The published figures are the generated ones, and
`republish.py`'s assertion `pre0 - rescued + newly == post0` is what caught it. **Left in place, documented
here, rather than silently corrected, so the defect stays reproducible.**
