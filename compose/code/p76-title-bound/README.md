# p76 — both gate patches landed in the committed gate

**Pass 76, retail KB.** Pass 75 measured two defects in
`compose/code/p65-right-to-repair/grant_fingerprint.py` and patched **neither** in the committed gate, by
design (`67-R4`: the seal said *"in a COPY"*, and a second unsealed edit would have moved the denominator
under the measurement). This pass lands both, with their regression controls, and re-censuses.

## The headline

The unbounded `_TITLE` regex was not deleting the occasional prose paragraph. **It was deleting the clause
that IS the grant, in hundreds of bodies, for eleven passes.** Across the 583 bodies whose fingerprint the
bound moves:

| clause deleted by the unbounded `_TITLE` | bodies | share of 583 |
|---|---|---|
| Apache-2.0 **"2. Grant of Copyright License"** | **287** | 49.2 % |
| Apache-2.0 **"3. Grant of Patent License"** | **287** | 49.2 % |
| Apache-2.0 `"AS IS" BASIS` disclaimer | 271 | 46.5 % |
| Apache-2.0 compliance sentence | 270 | 46.3 % |
| GPL operative `this License` clause | 182 | 31.2 % |
| **lost ≥ 1 of the five** | **480** | **82.3 %** |

A gate whose docstring promises *"what survives is the GRANT and the warranty disclaimer"* was deleting
**Grant of Copyright License** and **Grant of Patent License** from canonical Apache-2.0.

**Canonical Apache-2.0: `633e88218309` @ 8,383 B → `406b7e107ef1` @ 9,713 B. 1,330 bytes of grant text
restored to every Apache-2.0 body in this KB.** The figure **8,383 B** has been published by this KB as the
normalised size of canonical Apache-2.0 across several passes. It is 1,330 B short of the grant.

## Files

| file | what it does |
|---|---|
| `seal_census.sh` | seal-time counts, **zero network**, from the committed census alone; **exits 1 if the census blob differs between the ref the bar was written against (`71f9c4d`) and the ref it is scored against (`4d31c6f`)**. It is identical: blob `45a45e76`. |
| `fetch_corpus.sh` | fetches every body the census recorded, at the slug/branch/path it recorded, and reports md5 agreement against the stored column. **1,418/1,418 HTTP 200, 1,418/1,418 md5 SAME.** Bodies are written **outside** the repository: 1,418 licence files are other people's copyrighted text and are not this KB's to redistribute. |
| `recensus.py` | the **four-arm** re-census (`orig` / `year` / `title` / `both`). Four arms, not a single before/after, because the two patches act on the same line stream and `76-P2` asks whether the `year:` edit still yields 17 **when `_TITLE` is bounded at the same time**. Arm A is the pre-patch gate read out of git, so it **must** reproduce pass 73's stored `norm_len` and `fingerprint12`: **1,418/1,418 reproduce**. |
| `score.py` | scores `76-P1`, `76-P2`, `76-P3` off `recensus.tsv`; every figure carries its unit and denominator. |
| `whichlines.py` | **why** `76-P3` was refuted: which LINES the bound now keeps. 1,021 distinct lines, 18,876 rescues. |
| `grantclause.py` | the headline table above — how many bodies lost a **named** grant clause. |
| `supply_sweep.sh` | `76-P7`. `75-D4` binds: `in:name,description` **only**, never `in:readme`. |
| `verify_new.sh` | existence by `git ls-remote` **exit code on its own line** (`181-R1`), then the licence body over 8 spellings × 2 branches. |
| `convention_probe.sh` | `76-P4`/`76-P5`: `LICENSES/` directory, REUSE, and five package manifests over a **deterministic** every-9th-row sample (158 slugs). |
| `manifest_agree.sh` + `manifest_disagree.py` | the honest substitute for the vacuous `76-P5` — see below. |

## The two bounds, and why one was not enough

Pass 75's nomination offered *"a length bound, **or** an anchor requiring the line to END within a few words
of the title"*. **The measurement says you need both, and the tail does most of the work:**

| bound that rescued the line | rescues | share |
|---|---|---|
| tail > 30 chars after the title word | **12,346** | 65.4 % |
| prefix > 30 chars before it | 6,530 | 34.6 % |

The prefix bound separates a title from a sentence: the longest real licence-title prefix catalogued here is
`GNU AFFERO GENERAL PUBLIC ` (26); the shortest prose prefix measured is
`This software is released under the MIT ` (40). The tail bound catches the referral shape whose **prefix is
short** — `See the LICENSE file in the root of this repository for the full license text.` has a prefix of
**8** and is a grant by reference. **The prefix bound alone leaves that line deleted.**

## Known and measured cost, recorded rather than hidden

The bound **under-strips** three shapes: a long-form Creative Commons title (prefix 46), a merged
title+copyright line (tail 32), and `Attribution-NonCommercial-ShareAlike 4.0 International Public License`
(prefix 62). Under-stripping splits one grant across two fingerprints. The unbounded form **deleted grants
outright**. The failure directions are not symmetric and the bound deliberately chooses the recoverable one.

## `76-P5` was VACUOUS BY CONSTRUCTION — this pass's own `76-D2`

The sealed clause asked for repositories declaring a licence in a manifest *"while carrying no grant file
that this KB's flat spelling set can reach"*, over a denominator — the committed census — that holds **only
repositories with a reachable grant file** (1,221 `LICENSE` + 81 `LICENSE.md` + 69 `LICENSE.txt` + 18
`COPYING` + …). **No row can satisfy it.** The clause and its denominator were written in the same seal, four
paragraphs apart, and the contradiction survived both.

The answerable question on that denominator is better: **when a repository declares a licence in BOTH a
manifest and a grant file, do the two AGREE?** They disagree **7 times in 49** single permissive declarations
— **14.3 %** — and the disagreements are not cosmetic:

| slug | manifest says | the `LICENSE` file actually is |
|---|---|---|
| `beikeshop/beikeshop` (**2,012★**) | `composer.json`: **MIT** | **12,456 B of Chinese proprietary notice** — copyright to 成都光大网络科技有限公司, and clause 2 **forbids selling, leasing or profiting** from the system or its derivatives without written permission |
| `dpfines/dpfines-app` | `composer.json`: **MIT** | **GNU GENERAL PUBLIC LICENSE Version 3**, 35,149 B |
| `mikel-brostrom/boxmot` | `pyproject.toml`: **MIT** | **GNU Affero General Public License v3**, 34,715 B |
| `meilisearch/meilisearch` | `Cargo.toml`: **MIT** | parts under **Business Source License 1.1** (Enterprise Edition) |
| `castorini/pyserini` | `pyproject.toml`: **Apache-2.0** | 7,915 B — **not** canonical Apache (8,383 B) |
| `Technika11y/allergen-validator` | `pyproject.toml`: **Apache** | 8,394 B — 11 B off canonical |
| `oie-mines-paristech/lca_algebraic` | `pyproject.toml`: **BSD** | 1,232 B, fingerprint `a63ef1112ebb` |
| `wri/gfw` | `package.json`: **MIT** | 941 B — 79 B short of canonical MIT |

**`spruceid/isomdl` is the counter-example and it matters:** `Cargo.toml` declares `Apache-2.0 OR MIT`, there
is **no `LICENSE` at all** (404), and it ships `LICENSE-APACHE` **and** `LICENSE-MIT`, both 200. **The
manifest is right and the one-flat-file assumption is what is wrong.**

## Controls and defects of this instrument

- Every control is asserted **before** any corpus read, and its output is captured and re-emitted on
  **stderr** — in `recensus.py` stdout **is** the data file (`75-D1`).
- `verify_new.sh`'s exit code is **not** a verdict; read the TSV (`75-D6`).
- **`76-D3`, caught by a control:** the contradiction probe fetched `beikeshop/beikeshop` and
  `spruceid/isomdl` at `main/LICENSE` and got **404**, which reads like a removed grant file. Both are
  **my path error**: the census records `master/LICENSE` and `main/LICENSE-MIT`. Caught by comparing against
  the census's own recorded path — and the full fetch had already returned **200 with md5 SAME** for both.
  **A 404 at a path you chose measures your choice, not the repository** — the same shape as `75-D3`'s
  `128` at a guessed owner, in a second guise.
