---
industry: retail
region: Global
updated: 2026-12-27
---

# Scorecard — Pass 76 (2026-12-27)

> Outcomes for `compose/predictions_pass76.md`, which is **never annotated**. Sealed and **pushed** at
> `1bc4ac6` **before the first research search of this pass**. Scored id by id, with signed errors where the
> claim carried a number.

## Result

**4 HIT · 1 REFUTED · 1 PARTIAL · 1 VACUOUS BY CONSTRUCTION.**

| id | claim | measured | verdict |
|---|---|---|---|
| `76-P1` | bounding `_TITLE` moves **≥ 3** of the 8 bodies out of the 0 B class | **3** | ✅ **HIT, exactly at the bar** |
| `76-P2` | the `year:` patch **in the committed gate** yields **exactly 17** bodies at 0 B | **17** | ✅ **HIT, error 0** |
| `76-P3` | the title bound re-fingerprints **< 25** of the 1,410 non-zero bodies | **583** | 🔴 **REFUTED, 23.3× the bar** |
| `76-P4` | the `LICENSES/` convention is carried by **> 1** repository in the probed set | **1** in the probed set, **2** known across passes | ⚠️ **PARTIAL** |
| `76-P5` | ≥ 1 repository declares a licence in a manifest **while carrying no grant file** | **unsatisfiable** on this denominator | 🔴 **VACUOUS — `76-D2`** |
| `76-P6` | ≥ 1 region has a binding obligation **in force on 2026-12-27** | EMEA: **2 Aug 2026** and **2 Dec 2026** | ✅ **HIT** |
| `76-P7` | ≥ 5 new repositories with a **read** permissive grant | **14** | ✅ **HIT, +9** |

## `76-P1` — HIT, exactly at its bar

Transcribed verbatim from pass 75 §12 and therefore unmovable. **3 of 8 left the 0 B class:**
`IABTechLab/AAMP` (0 → 195 B), `TomLent1/GHScrunch` (0 → 91 B), **`konfidas/TTC` (0 → 161 B)**.

**The bar required a body no pass had read, and §3.3 of the seal established that before the probe.** Of the
three prose-referral shapes pass 75 hand-read, only **two** are in the 0 B class:
`dppa-as/dppa-digital-product-passport` normalises to **9 B**, because its CC BY 4.0 referral is a **URL** and
a URL contains characters outside `[a-z0-9 .\-]`. **The bar sat one above the observed floor, not at it.**
`konfidas/TTC` met it.

**Both readings reported, as the seal required:** 3 of 8 under `title` alone and 3 of 8 under `both`.
**Direction was stated in the seal as arithmetic, not a result:** no body entered the 0 B class, because a
bound can only keep lines the unbounded form deleted.

## `76-P2` — HIT, signed error 0, and the interaction term is the real content

**17**, reproducing pass 75's copy-measured figure in the **landed** gate. Arms: `orig` 8 → `year` 17 →
`title` 5 → `both` 14. **17 − 14 = 3**: the three bodies `year:` pushes to 0 B are exactly the three the title
bound rescues. **A two-arm test would have reported `8 → 14` and attributed it to neither edit.**
⇒ `Pattern P76-3`.

## `76-P3` — REFUTED by 23.3×, and the refutation produced the better result

Predicted **< 25**, measured **583** of 1,410 (41.3 %). **The slot assumed a bug fix; it was a repair.**
**480 of 583 (82.3 %) had lost at least one named grant clause**, including **287** that lost Apache-2.0's
*"2. Grant of Copyright License"* and the same **287** that lost *"3. Grant of Patent License"*. 1,021 distinct
lines, 18,876 deletions, **148 bodies lost ≥ 70 lines each**.

**Consequences, stated as numbers:** canonical Apache-2.0 `633e88218309` @ 8,383 B → `406b7e107ef1` @ 9,713 B
(**+1,330 B**); **595 of 1,418 bodies (42.0 %) move**; **169 of 254 published fingerprints (66.5 %) retired**;
distinct classes 254 → 248. **The published figure `8,383 B` was the measurer printing its own defect as data.**

**This is scored REFUTED and not re-framed.** The prediction was wrong, by a wide and well-specified margin,
and the margin is the finding.

## `76-P4` — PARTIAL, and the reason costs the prediction

**Found:** `SAP-samples/aicore-multioutput-regression-restaurant-inspections` carrying
`LICENSES/Apache-2.0.txt` **and** `.reuse/dep5`, both 200 — a repository no pass had probed. **But
`openfoodfacts/openfoodfacts-python` was not in the 158-slug sample**, so the probed set holds **exactly 1**
carrier. That **meets the falsifier's arithmetic** while answering the slot's actual question — *is
`openfoodfacts` a singleton?* — **NO**.

**Scored PARTIAL rather than HIT because the honest read costs the prediction.** The falsifier's parenthetical
(*"only `openfoodfacts`"*) contradicts its own arithmetic over a sampled denominator: **`76-D1`**.

**Bonus finding, worth more than the slot:** re-probing `openfoodfacts/openfoodfacts-python` on `develop`,
**`.reuse/dep5` is now 404 and `REUSE.toml` is 200** — pass 75's prescription named `dep5` only. **Two
carriers, two mutually exclusive spellings, one each.** ⇒ `Pattern P76-5`.

## `76-P5` — VACUOUS BY CONSTRUCTION. Scored NOT RUN, recorded as `76-D2`

The clause asked for repositories declaring a licence in a manifest *"while carrying no grant file that this
KB's flat spelling set can reach"*. The denominator — the committed census — holds **only** repositories
**with** a reachable grant file: **1,221 `LICENSE` + 81 `LICENSE.md` + 69 `LICENSE.txt` + 18 `COPYING` + 13
`license.txt` + 9 `LICENCE` + 4 `license` + 3 `LICENSE-MIT`**. **No row can satisfy it.** The clause and its
denominator were written four paragraphs apart in the same envelope.

**Same shape as media pass 187's `187-P4`** — a sealed clause whose action and metric cannot interact —
reproduced in a different industry by a different mechanism. **The repair is one line: before sealing a
prevalence slot, print one row that WOULD satisfy it.**

**The honest substitute, run instead and reported as a substitute:** when a repository declares a licence in
**both** a manifest and a grant file, do they agree? **7 of 49 single permissive declarations disagree —
14.3 %** — and the disagreements include **`beikeshop/beikeshop` (2,012★, `composer.json`: MIT, licence: a
Chinese proprietary notice forbidding commercial resale)** and **`mikel-brostrom/boxmot` (`pyproject.toml`:
MIT, licence: AGPL-3.0)**. **The substitute is the pass's flagship finding; it is not scored as a prediction.**

## `76-P6` — HIT

**EMEA has two binding dates already in force on 2026-12-27:** EU AI Act **Article 50 from 2 August 2026**
(147 days) and the machine-readable-marking deadline for generative systems already on the market,
**2 December 2026** (25 days). The Digital Omnibus moved **Annex III to 2 Dec 2027** and **Annex I to
2 Aug 2028** and **did not move Article 50**. Keyed on **dated transitions**, never a name (`Pattern P74-5`).

⚠️ **Marked `[sourced, not fetched]`:** `WebFetch` is unavailable for every non-GitHub host on this session
(**48th consecutive pass** of this fleet limit), so **no primary legal text was fetched**. The *dates* are
corroborated across independent sources; the *regulation number* reported as (EU) 2026/1744 is **not**
verified against EUR-Lex and is marked not-citable.

## `76-P7` — HIT, +9 over the bar

**14** new repositories: 14/14 exist by `git ls-remote --symref` **exit code on its own line**, 14/14 carry a
reachable grant file, 14/14 permissive with the **body read and normalised**. Tabled in `agents/trending.md`.

🔴 **`75-D4`'s fix is necessary and not sufficient.** With `in:readme` removed, the two highest-starred "new"
hits are still curation — `ashishpatel26/500-AI-Agents-Projects` (**41,500★**) and `AgriciDaniel/claude-seo`
(**37,074★**, an SEO skill) — both matching on `name` and `description` alone.

## Controls exercised AFTER the last change

- `grant_fingerprint.py --self-test` after both patches: **10/10**, with 4 new referral-grant regression
  controls and 11 negative title controls, all asserted **pre-scan**.
- Pass 75's own unmodified `title_defect.py` against the patched gate: **3 of 6 → 0 of 6**.
- `seal_census.sh`: census blob **identical** at `71f9c4d` and `4d31c6f` (`45a45e76`), **exit 0**.
- Corpus re-fetch: **1,418/1,418 HTTP 200, 1,418/1,418 md5 SAME**.
- `recensus.py` arm A vs pass 73's stored columns: **1,418/1,418 reproduce**, exit 0.

## Defects of this pass

| id | Defect | How it was caught |
|---|---|---|
| `76-D1` | `76-P4`'s falsifier — *"exactly 1 (only `openfoodfacts`)"* — contradicts its own arithmetic over a **sampled** denominator that need not contain `openfoodfacts`; the slot could be met and refuted at once | scoring it honestly against the probed set |
| `76-D2` | **`76-P5` vacuous by construction**: a clause about repositories with **no** grant file, over a denominator of repositories **with** one | reading the census's own `path` column before running the probe |
| `76-D3` | the contradiction probe read `beikeshop/beikeshop` and `spruceid/isomdl` at `main/LICENSE`, got **404**, which reads like a removed grant file; **both are my path error** (`master/LICENSE`, `main/LICENSE-MIT`) | comparing against the census's recorded path **and** this pass's own earlier fetch, which had returned 200/md5-SAME for both |

**All three are defects of this pass's own seal or code, and all three were caught by this pass's own
controls — the third consecutive pass in which that holds.**

## Noise series

Published **#325–#353** — **29 ids**, contiguous, zero duplicates within the pass — from **max(field, the local maximum read in the files over BOTH notations) + 1**. The
`noise_series_by_industry.retail` field read **225**; the true local maximum is **#324**, **99 ids below it**
— the trap's **eighth** fleet reproduction.

🥇 **And this pass found a NEW failure mode created by the FIX for that trap.** Pass 74 ruled ids must be read
from the anchored `Noise series #NNN` phrase, *"never a bare `#NNN` grep"* — correct against the false
positive it was written for (`ACP #334`, an upstream issue number) — **and in the same pass switched its own
notation to a bare trailing `` (`#NNN`) ``.** Pass 75 obeyed the rule, read the maximum as **#311**, and
published from **#312**, which pass 74 had already used. **`#312`–`#316` each appear twice in
`intel/trends.md`, once in each pass's section.**

**Corrected rule, applied here:** read **both** notations, take the maximum over both, and **write new ids in
the anchored form your successor will grep for** — this pass's 29 ids are all written as
`**Noise series #NNN.**`. Struck from the seal as a slot under `74-D1` because it was already true at seal
time; recorded in §3.2 as a measured fact.
