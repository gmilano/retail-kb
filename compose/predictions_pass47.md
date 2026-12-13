---
industry: retail
region: Global
updated: 2026-12-13
---

# Sealed predictions — pass 47 (retail)

**Sealed before the first `WebSearch` and before the first `search/repositories` call of this pass.**
A copy is held outside the repository and re-verified with `cmp` before scoring.

**Plane chosen:** **the ALLERGEN DECLARATION duty** — *this food carries one of a statutorily enumerated set
of allergens: which set, must the allergen be EMPHASISED in the ingredient list, must it be declared on
non-prepacked / prepacked-for-direct-sale food, and what may a "may contain" statement say?*

## Why this plane answers pass 46's nomination

Pass 46 nominated a **shape** and withheld the duty: **a retail duty whose deadline has ALREADY PASSED BY
SEVERAL YEARS**, in order to test `R46-1` (*a star filter hides a shallow tier, but only a clock creates
one*) against the rival **PULSE/COHORT** hypothesis — that repositories appear around a date and then go
unmaintained, so a long-past-deadline tier is a graveyard. Pass 46 measured a clock **77 days old**;
pass 45's limb had **no clock**. Neither arm says what a tier looks like once the date is history.

🥇 **This plane is chosen because it carries SIX deadlines spanning 2.8 to ~21 years in the past, not one.**
That converts pass 46's binary into a **dose-response curve**: if `R46-1`-persist is right, tier depth and
push recency should be roughly flat in deadline age; if the pulse hypothesis is right, both should **decay**
with it. A single long-past clock could not have separated these.

| Region | Instrument (named from memory, **UNVERIFIED** until checked) | Deadline | Age at 2026-12-13 |
|---|---|---|---|
| EMEA | Reg. (EU) No 1169/2011 (FIC) Art. 21 + Annex II, 14 allergens, emphasis in the ingredient list | 2014-12-13 | **12 y, to the day** |
| EMEA | UK Food Information (Amendment) (England) Regs 2019 — PPDS labelling ("Natasha's Law") | 2021-10-01 | ~5.2 y |
| North America | FALCPA 2004 — 8 major allergens | 2006-01-01 | ~21 y |
| North America | FASTER Act 2021 — sesame as the 9th major allergen | 2023-01-01 | ~3.95 y |
| APAC | FSANZ P1044 Plain English Allergen Labelling (PEAL), Food Standards Code 1.2.3 | 2024-02-25 (+ stock-in-trade 2025-02-25) | ~2.8 y / ~1.8 y |
| LATAM | Brazil ANVISA RDC 26/2015 — allergen declaration | 2016-07 | ~10.4 y |

## Adjacency declared BEFORE sealing, because this plane is NOT virgin

Measured across the eight KB files: `allergen` **29**, `1169/2011` **9**, `Annex II` **29**,
`openfoodfacts` **100**, `Open Food Facts` **31**, `may contain` **3**, `precautionary` **5**, `ANVISA` **28**.
Zero: `FALCPA`, `sesame`, `Natasha`, `peanut`, `gluten`, `RDC 26`, `specified ingredient`, `FSANZ`, `PPDS`.

⚠️ **Declared near-neighbours: pass 33 (front-of-pack), pass 8 (fresh food), pass 1 (product data).**
Pass 33 **drew this exact boundary and declined to cross it**, in its own words: *"an allergen is a FIELD YOU
STORE — the part of EU 1169/2011 that is discharged by storing and printing a list; a warning seal is a
VERDICT."* It measured the **verdict** side (nutrient profiling, Nutri-Score, RDC 429) and left the **field**
side unmeasured, including an explicitly unread result: *"`Odoo`'s 65 allergen hits were not read."*
**This pass measures the field side.** I record the adjacency rather than claiming virginity.

⚠️ **`PEAL` is already known-dirty and I am not re-discovering it.** Pass 30 censused `PEAL` at 15
occurrences and found **all 15 were substrings of "repeal"/"appeal"**. Re-measured today at **25**, same
cause. Credit to pass 30; this pass will search the **phrase**, never the acronym.

## Predictions

Point estimates are my **honest median**, with the **signed** error to be published at scoring —
`media` pass 101 retired the fleet's "state it low" advice as 1-for-3 and I am honouring that.

| id | Prediction |
|---|---|
| `47-P1` | A populated on-plane tier exists despite every deadline being years past. `allergen` as a repository-search token returns **≈ 420** repositories (honest median). |
| `47-P2` | 🥇 **THE NOMINATION'S TEST — a three-armed set, because pass 101's exclusive pair failed by presupposing the tier exists.** **Arm PERSIST:** ≥ 50% of the on-plane cohort pushed within the last 12 months, creation dates spread across ≥ 6 distinct years ⇒ `R46-1` holds unmodified. **Arm PULSE:** < 25% pushed in the last 12 months **and** creation clustered within ±18 months of a deadline ⇒ `R46-1` needs a decay term, "a clock creates a tier" becomes "a clock creates a cohort." **Arm EMPTY:** < 5 on-plane repositories ⇒ **neither arm scores and the pass says so.** I predict **PERSIST**, and I expect it to be the *wrong* call on push recency and the *right* call on spread. |
| `47-P3` | 🥇 **The dose-response, which is the part no single clock could measure.** Tier depth will **NOT** be monotone in deadline age. Specifically: the **oldest** deadline (FALCPA, ~21 y) will have **more** on-plane supply than the **newest** (PEAL, ~2.8 y), inverting the pulse prediction. |
| `47-P4` | Exact-citation tokens are near-empty, **declared per region** (pass 46 errand 3): `1169/2011` **≤ 6**; `FALCPA` **≤ 3**; `"RDC 26/2015"` **= 0**; `"Plain English Allergen Labelling"` **= 0**; `"Natasha's Law"` **≤ 2**. |
| `47-P5` | `R35-2` again: `allergen` (semi-technical noun) scores **≤ 3 / 10** on-plane for *retail labelling compliance* in its top ten — the top rows will be **consumer allergy-tracking apps and menu filters**, not labelling-compliance code. A buyer searching the duty's own noun lands in the wrong market. |
| `47-P6` | 🥇 **Second independent test of `R101-1`, which pass 46 correctly recorded as still n = 1 and OPEN.** `R101-1`: where the regulated decision ships as a cheap commercial dataset, permissive supply ≈ 0. This plane **does** have a dataset tier (Trustwell/Genesis R&D, ESHA, Decernis, FoodChain ID commercially; Open Food Facts freely). Prediction: the open artefact is a **DATASET under share-alike** (AGPL-3.0 / ODbL / CC-BY-SA), **not** a permissive determination engine ⇒ `R101-1` survives **in modified form**: *you buy the answer, or you get it under copyleft; either way not permissively.* 🔴 **If a populated MIT/Apache tier implements allergen DETERMINATION itself, `R101-1` is dead on its second test.** |
| `47-P7` | `openfoodfacts/openfoodfacts-server` is **AGPL-3.0** and now at **≈ 1,290★** (it was 1,220★ when pass 8/45 read it). Signed error to be published. |
| `47-P8` | Licence metrology via `P53` (blob from the root tree, never a path list): MIT specimens will span **≥ 3 distinct byte lengths** in 1,060–1,090 B, confirming `R45-4` that raw length is a fingerprint and never a constant. ≥ 1 repository will have **no licence blob at all** in its root tree. |
| `47-P9` | The farm gate fires: **≥ 1 manufactured-supply cluster** (same-week pushes, N frameworks, one paraphrased description, 8–15★) on a niche allergen token. Passes 41, 45 and 46 each found ≥ 1; the base rate is now high enough that predicting zero would be the brave call, and I am not making it. |
| `47-P10` | Regional census 4/4 with **no region silently empty**: LATAM will have **real regulation and zero permissive repositories implementing it**; APAC's PEAL tier will be **0**. |
| `47-P11` | `curl -sI` remains unusable for existence; `gh api repos/{slug}` remains **403** under repository scope; `eur-lex.europa.eu` **still does not resolve**, making this the **ninth** consecutive pass with no primary regulator text. |
| `47-P12` | My contrarian call, stated so it can lose: 🥇 **the EMEA allergen duty's load-bearing technical requirement is TYPOGRAPHIC — emphasis by font, style or background colour — and there will be essentially NO open code that renders it**, because typography is discharged in a print template, not a library. ⇒ a new tier shape for this fleet: **a duty discharged in a STYLESHEET**. |

**Scoring rule, fixed now:** HIT / FAIL / PARTIAL per id, signed error printed for every numeric estimate,
and `47-P2` scores **one arm only** — if Arm EMPTY fires, `47-P2` and `47-P3` both return
*no information* rather than a convenient reinterpretation.
