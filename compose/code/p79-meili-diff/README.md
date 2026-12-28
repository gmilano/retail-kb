# p79 — `meilisearch/meilisearch`: `LICENSE` vs `LICENSE-MIT`, and the two MIT fingerprint classes

Pays the 🥇🥇 headline nomination of pass 78 §11, sealed verbatim as `79-P1` / `79-P2` in
`compose/predictions_pass79.md` (commit `209bb94`, **before the first research search**).

## What it found

- `LICENSE` (468 B) is **not a grant**: a routing document declaring
  `SPDX-License-Identifier: MIT AND OpenLDAP AND BUSL-1.1`.
- Four licence files total: `LICENSE`, `LICENSE-MIT` (1,070 B), `LICENSE-EE` (3,121 B, **BUSL-1.1**),
  `LICENSE-OPENLDAP` (2,214 B). Confirmed as the complete set from the branch tarball.
- **14 Enterprise-Edition paths**, each marked in-file. Restricted scope = sharding, multi-node network,
  S3 snapshots, federated search.
- 🔑 `LICENSE-EE` names **`enterprise_editions`** (plural). The tree contains **`enterprise_edition`**
  (singular) 14 times and the plural **zero** times.

## Files

- `bodies/` — the four Meilisearch licence bodies, plus `mitpair/` (the two MIT-class representatives).
- `cargo_probes.tsv` — the **discarded** seven-path guess list (six 404s). Kept as the record of `79-D5`:
  an absence read off a guessed spelling list is not a measurement.
- `mit_pair_diff.py` — `79-P5`. Normalises both MIT-class bodies under the committed gate
  (`../p65-right-to-repair/grant_fingerprint.py`), asserts both fingerprints reproduce, re-verifies both
  md5s against the values recorded in `../p73-ellipsis-class/norm_final.tsv`, and diffs the normalised
  bodies.

## Reproduce

```sh
python3 -I mit_pair_diff.py
```

Expected: `gf controls: PASS`, both md5 controls PASS, fingerprints `56959050891f` and `473b6f26042d`,
**63 differing byte positions**, verdict `REFUTED`. The difference is `software` → `metadata`.
