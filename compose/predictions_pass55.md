---
industry: retail
region: North America
updated: 2026-12-16
---

# Sealed predictions — pass 55

**The PARTIALLY-PUBLISHED consumer-product injury register plane: US CPSC, one statute, four publication
completenesses.** Sealed before the first `search/repositories` call of this pass and before any plane-specific
`WebSearch`. A copy is written outside the repository and `cmp`-verified byte-identical after writing.

⚠️ **Seal honesty, declared rather than claimed.** Four **generic, industry-level** `WebSearch` calls (the
ingest brief's mandated global queries: open-source retail agents, GitHub trending retail, open-source
retail ERP/CRM, retail AI trends) ran **before** this seal and are what the brief requires of every pass.
**None of them touched this plane**, and no `search/repositories` call of any kind has run. The seal is over
the **plane**, not over the pass.

## §0 Plane authorisation (run BEFORE sealing, on the pass-54 tree)

Pass 54's nomination names a **SHAPE** — *one region, one duty, population LARGE and CHANGING but publication
PARTIAL* — and deliberately leaves the duty free. Counts of literal occurrences over all `*.md` in the pass-54
tree:

`6(b)` **0** · `consumer product safety commission` **0** · `RASFF` **0** · `COPIS` **0** ·
`approved establishment` **0** · `food fraud` **0** · `scanner accuracy` **0** · `2019/1020` **0** ·
`ICSMS` **1** (a token-census zero at `agents/top.md:2267`, not a plane) · `incident report` **1** (Canada's
CPSA, `intel/market.md:849`) · `saferproducts` **2** (both in `intel/trends.md:2410-2414`, and both are
records of the host failing to resolve through the proxy — **not** a measurement of the register) ·
`RAPEX` **1** · `Safety Gate` **12** · `CPSC` **45**.

🔴 **`CPSC` at 45 is the trap, and it is why this plane was authorised by grep and not by reasoning.** Every
one of the 45 is pass 18's **recall** plane (the keyless recalls API, `cyanheads/cpsc-recalls-mcp-server`,
`drakep/recall-relay`, `KanadeK/recall-match`) or pass 18's **eFiling** channel (the capacity-rationed
Software Developer account). 🥇 **Recalls are on the do-not-re-measure list (18). The §6(b)-restricted
INCIDENT register is not on the 54-item list, has never been measured, and sits inside the SAME agency, the
SAME statute, the SAME market and the SAME language as the plane already measured** — which is exactly the
within-regulator control pass 54's obligation 4 demands, available **for free, by citation**, with no
re-measurement of a closed plane.

## The design

**One region (North America), one regulator (US CPSC), one statute (the Consumer Product Safety Act), one
underlying population (consumer-product injury and incident events), published at FOUR completenesses:**

| Rung | Mechanism of partiality | Register | Status |
|---|---|---|---|
| **1 — FULL** | none | Recall notices; keyless public API | **MEASURED, pass 18 — cited, NOT re-measured** |
| **2 — PARTIAL BY FIELD** | **§6(b)**: manufacturer-identifying information not disclosable without notice and opportunity to comment | SaferProducts.gov public Reports of Harm | **The plane** |
| **3 — PARTIAL BY ENTITY** | **probability sample** of ~100 hospitals, published with weights and a coding manual | NEISS | **The plane** |
| **4 — WITHHELD** | **§15(b)** firm reports; confidential | not published | **The plane's floor** |

🥇 **Why this design and no other: rungs 2 and 3 are partial in OPPOSITE ways.** Rung 2 publishes **many
events with fields removed**; rung 3 publishes **few events with every field and a codebook**. `R54-1` as
written — *the tier scales with the published part* — cannot distinguish them, because "the published part"
is larger at rung 2 and richer at rung 3. **That is the discriminating case the nomination asked for.**

## Predictions

| id | Prediction | Falsifier |
|---|---|---|
| `55-P1` 🥇 | **The decisive one. `R54-1` is REFUTED AS WRITTEN:** rung 3 (NEISS) publishes the **smallest** fraction of the true population of any non-withheld rung, yet carries the **highest altitude — 3 (analysis)** | NEISS altitude ≤ rung-2 altitude ⇒ `R54-1` survives as written |
| `55-P2` 🥇 | **The replacement rule: the tier scales with JOINABILITY, not volume.** NEISS tier ships ≥1 row with **research apparatus** (codebook, survey weights, paper or replication package); rung 2 ships **0** analysis-altitude rows | Either clause fails |
| `55-P3` | Token census, reported as the **P56 triple** (altitude · thickness · weight) and never as a bare count, per `media`'s `R102-2` (*a bare token estimates the TOKEN, never the PLANE*): `NEISS` **20–200**; `saferproducts` **0–10**; `"reports of harm"` **0–5**; each with its on-plane fraction of the top 10 | Any band missed, or any count published without its on-plane fraction |
| `55-P4` Z | **Standing "the tier is empty" arm, for rung 2 specifically:** rung-2 thickness **≤2** genuine on-plane rows after subtraction. ⚠️ **UNANSWERABLE branch pre-declared per `P56`#2: if rungs 2 AND 3 both sit at altitude 0, the comparison is UNANSWERABLE AS POSED and must be reported as such — not as a hit, not as a refutation** | Rung-2 thickness ≥3 |
| `55-P5` | §6(b) removes a **field**, so ≥1 artefact visibly **works around the missing manufacturer identity** (brand extraction from the narrative text, or a join attempted on product code instead) **or** the absence of any such workaround is stated explicitly | Neither the workaround nor the explicit absence is recorded |
| `55-P6` | 🥇 **Controlled test of `healthcare`'s `R35-2` as amended (purity is governed by whether the token is ADOPTABLE AS A NAME, not by token length):** `Neiss` **is** a surname, so ≥1 of the top 30 `NEISS` rows is a **handle collision**, despite NEISS being a 5-letter agency coinage | 0 handle collisions in the top 30 |
| `55-P7` | Licences per `P56`: ≥3 **distinct** MIT byte lengths, and 🔧 **NO MIT hash match is predicted — MIT carries a holder field and is unhashable by construction**; ≥1 `NOASSERTION` adjudicated by **reading the blob**, in whichever direction it falls | <3 lengths, or a hash probe pointed at MIT, or a badge trusted without a blob read |
| `55-P8` | A ≥5-word quoted query returns **0** where a 2-word subset of it returns **≥100** | The long query returns >0 |
| `55-P9` | The partial-publication design is **not** unique to North America: ≥1 other region maintains an injury-surveillance register, and **EMEA's (the EU Injury Database / IDB) is published WORSE than NEISS** (discontinued, frozen, or aggregate-only) | EMEA's is published equal to or better than NEISS |
| `55-P10` | Within-regulator control **by citation, not re-measurement** (pass 18): the FULLY-published rung carries altitude **2** and thickness **≥3**; rung-2 thickness is **strictly below** it | Rung-2 thickness ≥ recall-tier thickness |
| `55-P11` | A legal-sounding token returns **non-code in its top 3**. Fallback token named in advance: `consumer product safety` | Neither token returns non-code in its top 3 |
| `55-P12` | `Pattern 238` stake/run check (**does the owner have DOMAIN STAKE, and is the artefact built to RUN or to RANK?**) run on **every** row of **every** token with <10 hits; a farm or SEO population is found **or** its absence is stated explicitly | Any niche-token population published without the check |
| `55-P13` | Every added GitHub URL re-verified alive **after** writing; ≥2 invented negative controls dead | Any added URL dead, or no controls run |

## Standing method obligations carried into this pass

1. 🔧 **NEW, and it is pass 54's obligation 1: the envelope and the method file are read AGAINST EACH OTHER,
   in both directions, before the seal.** `P56` was read in full before this file was written; `55-P7`
   therefore predicts **lengths and not hashes** for MIT, and no prediction in this envelope names an
   instrument `P56` retired.
2. Report the **P56 triple** — altitude · thickness · weight. When maxima tie, the comparison is **UNDECIDED,
   not EQUAL**.
3. `git ls-remote --symref` for the ref **before** any licence probe.
4. **Rank** licence candidates; never read the first tree match.
5. **Subtract manufactured supply** before reporting a tier (`Pattern 238`).
6. Read **package metadata** before declaring a licence absent.
7. **Name the statute each arm of a ratio answers** (`P56`#3).
8. Census in the region's own language **and** in practitioners' words.
9. **Fallback token** named for every prediction presupposing a non-empty result — done for `55-P11`.
10. **Re-measure**, never repair, byte lengths; every length is an **instance**, never a constant.
11. Placeholder adjudication is **STRUCTURAL, by position**, and the gate runs as **CODE with its controls
    asserted before the corpus scan** (`P56`, and pass 54's §14 failure).
12. **Zero third-party code executed**; blobless `--no-checkout` clones only.
