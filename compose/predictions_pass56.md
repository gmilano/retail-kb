---
industry: retail
region: North America
updated: 2026-12-16
---

# Sealed predictions — pass 56

**The DOWNLOADABLE-BUT-UNPROJECTABLE adverse-event register plane: FDA CAERS, with FAERS as a
within-regulator control and pass 55's NEISS cited, not re-measured.** Sealed before the first
`search/repositories` call of this pass and before any plane-specific `WebSearch`. A copy is written
outside the repository and `cmp`-verified byte-identical after writing.

⚠️ **Seal honesty, declared rather than claimed.** The ingest brief's mandated sweep — four global
queries plus one per region (North America, EMEA, APAC, LATAM), and two further queries closing the
LATAM and APAC regulatory gaps the first pass of regional queries left thin — ran **before** this seal.
Everything they returned is **GIVEN**. **No prediction below concerns a regulation, a price or an
adoption statistic.** No `search/repositories` call of any kind has run.

## §0 Plane authorisation (run BEFORE sealing, on the pass-55 tree)

Pass 55's nomination names a **SHAPE**: *one register whose case-level micro-data IS freely downloadable
but which ships NO sampling frame and NO weights.* Counts of literal occurrences over all `*.md` in the
pass-55 tree:

`CAERS` **0** · `adverse event` **0** · `FAERS` **0** · `dietary supplement` **0** ·
`incidence rate` **0** · `microdata` **0** · `unprojectable` **1** (pass 55's own nomination prose) ·
`sampling frame` **2** · `survey weights` **3** · `micro-data` **5** (all pass 55, all NEISS) ·
`openFDA` **7** · `FoodNet` **3**.

🔴 **The two non-zero product tokens are both DISCARDED, and the reasons differ — which is why this plane
was authorised by grep and not by reasoning.**

- **`openFDA` = 7 → 0 on-plane.** All seven are the **recall / enforcement** plane (18) or the licence
  measurement of `FDA/openfda` itself (CC0 1.0). **Recalls are on the do-not-re-measure list. The
  adverse-event endpoint of the same agency has never been touched.**
- **`FoodNet` = 3 → 0 on-plane, and it is a SUBSTRING HOMOGRAPH.** All three are
  `openfoodfoundation/openfoodnetwork` — *open food network*, a food-distribution co-op platform, not
  CDC's **FoodNet** active-surveillance system. 📌 **Exactly the homograph class `media`'s pass 114
  recorded when a DRM probe returned the word "licence" at 92.3 %. The fleet's substring matcher cannot
  tell an agency acronym from a compound noun, and this is the second industry to catch it doing so.**

## The design — three rungs, and the third is CITED, never re-measured

**One subject (harm from products bought at retail), one region (North America), case-level micro-data
freely downloadable at every rung. Only PROJECTABILITY and SUBJECT vary:**

| Rung | Register | Regulator | Downloadable micro-data | Frame | Weights | Role |
|---|---|---|---|---|---|---|
| **A — the plane** | **CAERS** (CFSAN Adverse Event Reporting System: foods, dietary supplements, cosmetics) | FDA | **yes**, bulk quarterly files | **none** — spontaneous, self-selected | **none** | **the plane** |
| **B — within-regulator control** | **FAERS** (FDA Adverse Event Reporting System: drugs and therapeutic biologics) | FDA | **yes**, bulk quarterly files | **none** — spontaneous | **none** | **the control** |
| **C — projectable comparator** | **NEISS** (pass 55) | CPSC | yes | **probability sample** | **yes** | **CITED, NOT re-measured** |

🥇 **Why this design and no other. Rungs A and B are IDENTICAL on every clause of `R55-1`** — same
agency, same spontaneous-reporting architecture, same bulk quarterly dump, same absence of frame and
weights, same statutory family. **They differ only in SUBJECT: retail assortment versus prescription
drugs.** Rung C differs only in projectability. ⇒ **If tier thickness tracks projectability, C ≫ A ≈ B.
If it tracks stakes, B ≫ C ≫ A. The two hypotheses make OPPOSITE predictions about B, and B is the rung
`R55-1` cannot see at all.**

🔴 **The one clause of the nomination I am RELAXING, declared rather than slipped.** Pass 55 asked that
**regulator** be held constant. **It cannot be: CPSC's injury and incident registers went onto the
do-not-re-measure list in the same breath.** I hold **region, subject-domain and downloadability**
constant and let **regulator** vary A/B → C, while holding it **constant across A/B**, which is where
the decisive comparison lives. **The relaxation is declared here, pre-seal, and any finding that turns
on it will say so.**

## Predictions

| id | Prediction | Falsifier |
|---|---|---|
| `56-P1` 🥇 | **THE DECISIVE ONE. `R55-1`'s projectability clause is NOT SUFFICIENT.** FAERS tier thickness exceeds CAERS tier thickness by **≥5×**, despite the two being identical on frame, weights and downloadability ⇒ a third variable (stakes / market size / clinical consequence) dominates tier formation, and `R55-1` as written cannot express it | thickness ratio **<5×** ⇒ `R55-1`'s clause survives as sufficient |
| `56-P2` | **`R55-1` as written, tested on rung A alone:** CAERS carries altitude **≤1** (absent or ETL) and **0** analysis-altitude (3) rows | ≥1 CAERS analysis-altitude row ⇒ downloadability alone is load-bearing |
| `56-P3` | Token census reported as the **P56 triple** (altitude · thickness · weight) and **never as a bare count**, with each band sealed on **token × on-plane fraction**, per pass 55's §2 (*never seal a numeric band on a BARE token*): `CAERS` on-plane-corrected **0–15**; `FAERS` on-plane-corrected **20–150**; `"adverse event"` **≥200** bare, on-plane fraction **<0.15** | any band missed, or any count published without its on-plane fraction |
| `56-P4` Z | **Standing UNANSWERABLE arm, pre-declared.** If CAERS thickness is **0**, the `56-P1` ratio is **undefined** and must be reported as **UNANSWERABLE AS POSED** — not as a hit, not as a refutation. If A and B both saturate at the same altitude, the altitude comparison is **UNDECIDED, not EQUAL** (`P56`) | the branch fires and is reported as anything other than unanswerable/undecided |
| `56-P5` | Licences per `P56`: ≥**2 distinct MIT byte lengths**, every length published as an **INSTANCE and never a constant**, and 🔧 **NO hash probe pointed at MIT** (holder field ⇒ unhashable by construction); ≥1 `NOASSERTION` or missing-licence row adjudicated by **reading the blob / the package metadata**, in whichever direction it falls | <2 MIT lengths, or a hash probe aimed at MIT, or any badge trusted without a blob read |
| `56-P6` | 🥇 **Third test of the DEMOTED adoptable-as-a-name rule** (`healthcare` `R35-2`, demoted by `55-P6` to *a* mechanism after a taxonomic prefix beat it 8:2). **`Caers` is a real Dutch/Flemish surname.** I predict ≥1 handle collision in the top 30 of `CAERS` — **and I predict the rule is again NOT the dominant mechanism**, i.e. some non-name mechanism (acronym reuse by an unrelated project, or a substring) outscores it | 0 handle collisions, **or** adoptable-as-a-name IS the dominant mechanism |
| `56-P7` | A ≥5-word quoted query returns **0** where a 2-word subset returns **≥100**. Fallback pair named in advance: `"cfsan adverse event reporting system"` / `"adverse event"` | the long query returns >0 |
| `56-P8` | 🌍 **Regional, with the gap class declared BEFORE measuring.** **No** EMEA, APAC or LATAM regulator publishes **case-level** consumer-product adverse-event micro-data in bulk; the closest EMEA instrument is **aggregate or alert-based, not case-level**. 🔴 **Any regional zero published this pass will have been probed on the regulator's acronym, the practitioners' phrase AND the region's own language, or it will be published as "NOT CENSUSED" rather than as a gap** (pass 55 §8) | ≥1 non-NA regulator publishes bulk case-level micro-data |
| `56-P9` | **`Pattern 238` stake/run check** (*does the owner have DOMAIN STAKE, and is the artefact built to RUN or to RANK?*) run on **every row** of **every token with <10 hits**; a farm or SEO population is found **or** its absence is stated explicitly | any niche-token population published without the check |
| `56-P10` | Every added GitHub URL re-verified alive **after** writing; ≥2 **invented** negative controls dead | any added URL dead, or no controls run |
| `56-P11` | Census by **`sort=updated`** as well as `sort=stars` — the fleet errand's **fifteenth** run — and the recently-pushed tail differs from the star head in **licence-file presence** | the tail is censused only by stars, or no difference is reported either way |
| `56-P12` | 🔧 **Pass 55's defect (a) does not recur.** The `updated:` bump carries an **EXCLUSION LIST asserted in code BEFORE the write**, and **all 21 sealed envelopes** (`predictions_pass36`–`pass55`) are verified **unchanged** afterwards | any sealed envelope's frontmatter altered |

## Standing method obligations carried into this pass

1. 🔧 **The envelope and the method file read AGAINST EACH OTHER, in both directions, before the seal.**
   `P56` (`compose/patterns.md:8844`) was read in full before this file was written; `56-P5` therefore
   predicts **lengths, not hashes**, for MIT, and no prediction here names an instrument `P56` retired.
2. Report the **P56 triple**. When maxima tie, the comparison is **UNDECIDED, not EQUAL**.
3. `git ls-remote --symref` for the ref **before** any licence probe.
4. **Rank** licence candidates; never read the first tree match.
5. **Subtract manufactured supply** before reporting a tier (`Pattern 238`).
6. Read **package metadata** before declaring a licence absent.
7. **Name the statute each arm of a ratio answers** (`P56` §3).
8. Census in the region's own language **and** in practitioners' words.
9. **Fallback token** named for every prediction presupposing a non-empty result — done for `56-P7`.
10. **Re-measure**, never repair, byte lengths; every length is an **INSTANCE**, never a constant.
11. Placeholder adjudication is **STRUCTURAL, by position**, and the gate runs as **CODE with its
    controls asserted before the corpus scan**. 🔧 **Pass 55's defect (b): the emptiness test must NOT
    reuse the marker test's stripped text** — stripping is correct for MARKER adjudication and wrong for
    EMPTINESS.
12. **Zero third-party code executed**; blobless `--no-checkout` clones only.
13. 🔴 **Zero outward actions.** No issue, no pull request, no comment, no contact with any project,
    vendor, platform or repository owner. **Nobody is watching live.**
