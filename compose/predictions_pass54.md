---
industry: retail
region: Global
updated: 2026-12-14
---

# Sealed predictions — pass 54

**The nicotine-product PRE-MARKET NOTIFICATION register plane.** Sealed before the first `WebSearch` and
before the first `search/repositories` call of this pass. A copy is written outside the repository and
`cmp`-verified byte-identical after writing.

## §0 Plane authorisation (run BEFORE sealing, on the pass-53 tree)

Pass 53's nomination names a SHAPE, not a duty, so the plane had to be authorised by grep rather than by
reading the nomination's example. Counts over all `*.md` in the pass-53 tree:

`e-cigarette` **0** · `nicotine` **0** · `TPD` **0** · `EU-CEG` **0** · `PMTA` **0** · `vape` **8** ·
`tobacco` **9** · `vaping` **1**.

Every one of the 18 `vape`/`tobacco`/`vaping` occurrences is **pass 13 POS age-gating**
(`point of sale age restricted alcohol tobacco` → 0) or **pass 17 alcoholometry**. 🥇 **Pre-market
notification/authorisation of a nicotine product — a duty discharged by the MANUFACTURER or IMPORTER before a
retailer may stock the SKU — is unmeasured in 53 passes, and is not on the 53-item do-not-re-measure list.**
Age-restricted **sale** (13) is a different duty with a different obligor at a different moment.

## The design, as the nomination prescribed it

**Nomination:** test `R53-1` (*consolidation decides whether an open tier exists; publication FORMAT decides
how high it climbs*) on **ONE region, ONE regulator, TWO registers of comparable scope differing in
PUBLICATION FORMAT ONLY**, so format varies with region, language, legal system and enforcement culture held
constant.

**Primary pair (to be verified, not assumed):** **UK MHRA**, EMEA, one duty — notification under the Tobacco
and Related Products Regulations 2016 — publishing a list of notified **e-cigarette / refill container**
products and a list of notified **tobacco** products.
**Fallback pair, named in advance per obligation 9:** **US FDA**, North America, one duty — premarket
authorisation of tobacco products — bulk order list vs searchable portal.
**Second fallback:** two Member-State lists published under TPD Art. 20(2) by the same Commission framework.

**Three arms, because an exclusive pair presupposing a non-empty tier returns two failures and no information
(`media` pass 101):**

- **Arm A — the mandate.** Quoted statutory tokens: `EU-CEG`, `PMTA`, `"e-cigarette notification"`.
- **Arm B — the adjacent, UN-mandated artefact.** E-liquid formulation/mixing calculators and recipe tools.
- **Arm C — the commodity.** Generic product catalogue / PIM / e-commerce age gating.
- **Arm Z — "the tier is empty."** A standing third arm that can fire instead of A or B.

## Predictions

| id | Prediction | Falsifier |
|---|---|---|
| `54-P1` A | Quoted mandate tokens return **0–8** repositories each; **≤1 of 10** top rows on-plane; **0 analysis-altitude** rows | ≥9 repositories, or ≥2 on-plane, or any analysis row |
| `54-P1` B | `eliquid`/`e-liquid` calculator tokens return **20–300**; **≥3 of 10** on-plane; **maximum altitude 2 (application)** | Outside the band, or <3 on-plane, or an altitude-3 row |
| `54-P1` C | Commodity arm **≥10,000** and **C ÷ (A+B) ≥ 50×** | Either clause fails |
| `54-P1` Z | 🥇 **Arm Z fires for the MANDATE tier: maximum altitude of Arm A is 0 or 1, and strictly BELOW Arm B's** | Arm A's maximum altitude ≥ Arm B's |
| `54-P2` | `R101-1` (media, law not example — **NOT** tax rates, measured at pass 39): ≥2 **named commercial vendors** sell notification/authorisation as a service or dataset, and genuine permissive open supply implementing the submission is **≤1** | <2 vendors, or ≥2 permissive submission implementations |
| `54-P3` | The same-regulator, same-duty, two-format pair **exists and is identifiable** in the primary or a named fallback | No such pair ⇒ record as unanswerable, not as a hit |
| `54-P4` | 🥇 **The nomination's decisive clause: the bulk/machine-readable register carries a STRICTLY HIGHER maximum altitude than the portal/PDF register.** ⚠️ **Declared in advance: if BOTH registers sit at altitude 0, the result is UNANSWERABLE AS POSED, and must be reported as such — not as a hit and not as a refutation** | Portal register ≥ bulk register at non-zero altitude ⇒ `R53-1` refuted |
| `54-P5` | ≥1 region where the duty is **PROHIBITION, not notification** — a rung this KB has never recorded, where altitude is undefined because the market is closed. Predicted region: **APAC** | No region prohibits, or the prohibiting region is not APAC |
| `54-P6` | ≥1 LATAM artefact or regulatory instrument findable **only in PT/ES**, **or** an explicit statement that the PT/ES census returned zero | Neither the artefact nor the explicit zero is recorded |
| `54-P7` | ≥3 **distinct** MIT byte lengths among probed repositories; `P53`'s `$(curl …)` trailing-newline defect reproduces; ≥1 absence **proved by a clean root-tree listing plus a clean package-metadata read** | <3 lengths, or no tree-proved absence |
| `54-P8` | A ≥5-word quoted query returns **0** where a 2-word subset of it returns **≥100** | The long query returns >0 |
| `54-P9` | Farm check (`Pattern 236`, domain coherence) run on **every** niche token; a farm is found **or** its absence is stated explicitly | Any niche-token population published without the check |
| `54-P10` | A legal-sounding token returns **non-code in its top 3**. Fallback token named in advance: `vape` | Neither token returns non-code in its top 3 |
| `54-P11` | 🔧 **Per §14's lesson, NO star band is predicted on a research tier.** Instead: if an analysis altitude exists, ≥1 row carries **research apparatus** (paper, replication package, methods note or data dictionary); and the **median** stars of on-plane mandate rows is **≤5** | An analysis tier with no apparatus, or median >5 |
| `54-P12` | ≥3 **distinct** statutory clock shapes across the four regions, at most one identical pair | <3 shapes, or ≥2 identical pairs |
| `54-P13` | Every added GitHub URL re-verified alive by `git ls-remote` after writing; ≥2 invented controls dead | Any added URL dead, or no controls run |

## Standing method obligations carried into this pass

1. `git ls-remote --symref` for the ref **before** any licence probe.
2. **Rank** licence candidates; never read the first tree match.
3. Measure **altitude**, not population.
4. **Subtract manufactured supply** before reporting a tier.
5. Farm vs specialist by **domain coherence**.
6. Read **package metadata** before declaring a licence absent.
7. Anchor every grep on a **basename or grant clause**.
8. Census in the region's own language **and** in practitioners' words.
9. **Fallback token** named for every prediction presupposing a non-empty result — done for `54-P3` and `54-P10`.
10. **Re-measure**, never repair, byte lengths.
11. Placeholder adjudication is **structural, by position**; controls exercised **after** the last edit to the gate.
12. **Zero third-party code executed**; blobless `--no-checkout` clones only.
