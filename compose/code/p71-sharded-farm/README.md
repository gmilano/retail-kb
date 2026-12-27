# pass 71 — the sharded-farm detector, turned on this KB's own corpus

Pays pass 70 §9's nomination: `owner_concentration.sh` cannot see a farm that shards, and
`farm_census.sh` had never been pointed at this KB's own published rows.

| Script | What it measures | Slot |
|---|---|---|
| `slugs_at_ref.sh` | The published population **at a pinned ref** (`70-R0`: a self-referential measurement must be addressed by ref, never by working tree). **Control: reproduces 814 at `99787c6` exactly.** | all |
| `naming_grammar.sh` | Whether the 88-account factory's naming grammar appears in this KB's rows. **3/3 positive + 3/3 negative controls asserted before any zero is believed** (`69-D2`). | `71-P1` |
| `polarity.sh` | Endorsement vs condemnation in a table row. **Records `71-D1`: its own first marker set over-reported 163 against a defensible 2.** | `71-P1` |
| `batch_meta.sh` | Per-repository metadata via batched `repo:` qualifiers — **the channel that ends 20 passes of `repos/{slug}` 403**. Enforces `71-D2`: a slug is never reported missing from a batch; every non-return is re-probed individually. | `71-P3`, `71-P6` |
| `owner_date_axis.sh` | Modal `pushed_at` calendar date share per owner. **Its header records `71-D3`: `sort=updated` inflated this metric 9.1× and was removed.** | `71-P2` |
| `grant_axis.sh` | Grant presence at **6 spellings** on the **measured** `default_branch`, status from `curl -s -D -` (never `curl -sI`, which returns the proxy's CONNECT 200). | `71-P4`, `71-P9` |
| `manifest_probe2.sh` | Tree shape with an **archive axis** — pays pass 70 nomination 1 (`70-D3`). ARCHIVE-BEARING is a **third state**, not a guess between the other two. | `71-P5` |

## What this directory is evidence of

Three of this pass's four defects are in the code above, each caught by **cross-reading two instruments over
one sample** (`70-R5`). The corrections are committed **in the scripts' own headers**, with the before/after
figures, so the defect cannot be re-introduced silently.

🔴 **Channel facts, reproduced for the 20th consecutive pass:** `gh api repos/{slug}` → **403**.
`gh api users/{login}` → **403**. `curl -sI` → `HTTP/1.1 200 Connection Established` (the **proxy's** reply,
not the origin's). **Working:** `search/repositories` (incl. batched `repo:`, ceiling ~60 exact / 100 lossy),
`search/users`, `git ls-remote --symref`, `raw.githubusercontent.com`, blobless depth-1 clone.
