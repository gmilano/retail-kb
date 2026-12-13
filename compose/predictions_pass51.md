---
industry: retail
region: Global
updated: 2026-12-13
---

# Sealed predictions — pass 51

**Sealed before the first `WebSearch` and before the first `search/repositories` call of this pass.**
Plane chosen from pass 50's nomination (`intel/trends.md` §13), which named a **shape** and deliberately
not a duty.

## 0. Plane selection, and the corpus grep that pass 50 made mandatory

Pass 50's closing meta-lesson: *"THE NOMINATING PASS CANNOT SEE THE TARGET'S PLANE HISTORY, BUT THE TARGET
CAN, AND UNTIL NOW NO ENVELOPE RECORDED HAVING LOOKED."* This envelope records having looked, **before**
choosing.

`media` pass 101 independently nominated **tax-rate / place-of-supply determination** as the test bed for
its `R101-1`. 🔴 **That plane is retail pass 39 and is on pass 50's own do-not-re-measure list.** Honouring
the fleet rule — *nominate the law, not the experiment* — I keep `R101-1` as a secondary law under test and
**change the example**.

Candidate grep over the whole retail corpus (`*.md`, excluding `.git`), run before this file was written:

| Token | Files hit | Raw hits | Adjudication |
|---|---|---|---|
| `liquor` | none | 0 | **free** |
| `disciplinary` | none | 0 | **free** |
| `FSIS` | none | 0 | **free** |
| `slaughter` | none | 0 | **free** |
| `pesticide` | none | 0 | **free** |
| `alcohol` | 7 | 13 | **not the plane** — every hit is pass 13 POS age-gating (`point of sale age restricted alcohol tobacco` → 0) or pass 17 alcoholometry (`alcoholometry-core`) |
| `organic` | 6 | 8 | **not the plane** — all incidental: the GitHub owner `enorganic`, and "total organic fluorine" in PFAS limits |
| `meat` / `poultry` | 1 | 1 each | **free** — single passing mention in `intel/market.md` |
| `tobacco` | 6 | 7 | pass 13 age-gating only |
| `franchise` | 8 | 152 | 🔴 **pass 49, excluded** |

**Plane for pass 51: LICENSED-TRADE REGISTERS.** The duty where one regulator publishes, about the same
population of retail licensees, **both** a positive record (the licence/approval itself) **and** an adverse
record (suspension, revocation, disciplinary action, enforcement). Spine: **alcohol beverage retail
licensing**. Matched-reading-cost control: **USDA FSIS establishment directory vs quarterly enforcement
report**, chosen because both are published by one regulator, on one site, as structured downloads — which
is the one confound pass 50 could not hold constant.

## 1. The decisive test — and it carries a THIRD ARM

`R50-1`: *open code accumulates where a published compliance artefact records an **adverse consequence** for
an identifiable party.* Pass 50 gave it one within-regulator control (NSW, 0 vs 9) and flagged it as
confounded with `R48-1` and resting on one site.

Pass 101 of `media` established that an exclusive pair whose arms both presuppose a non-empty tier returns
**two failures and zero information**. So:

- **`51-P1` — Arm A (positive register).** `"liquor license"` and near neighbours: **40–200 repositories**
  total, **≥3 of top-10 on-plane**.
- **`51-P1` — Arm B (adverse register).** Violation / suspension / disciplinary tokens on the same plane:
  **0–5 repositories**, **≤1 on-plane**.
- **`51-P1` — Arm C (the tier is empty).** Both arms yield **<10 on-plane** repositories and the plane has
  **no permissive compliance tier in either direction**.

🔴 **My sealed call: Arm A beats Arm B, ratio ≥10×, and `R50-1` is therefore REFUTED on its first
independent cross-regulator test.** Confidence **65%**. Arm C at **25%**. `R50-1` surviving (B > A) at
**10%**. I am predicting against the hypothesis I was handed, and the reason is stated in advance: a liquor
licence register is a *consumer-useful* dataset (who may sell alcohol, where) while a disciplinary register
is useful only to the regulator, so technical interest — pass 43's generator — should dominate consequence.

## 2. Secondary predictions

- **`51-P2`** The FSIS matched-cost control is **UNANSWERABLE**: both limbs return **<5 on-plane**
  repositories, firing Arm C for that control. **70%.** If it *is* answerable it is the most valuable
  measurement available on this plane, because reading cost is genuinely held constant.
- **`51-P3`** The largest repository on the whole plane is **not** a compliance artefact but consumer /
  venue-discovery / scraping code, at **≥200★**, while the largest compliance-tier repository is **<50★** —
  a ratio **≥10×**.
- **`51-P4`** Unlicensed-or-non-OSI floor among on-plane repositories: **≥50%**. (Pass 50 measured 77.9% on
  food hygiene and called it the plane's most consistent number.)
- **`51-P5`** `R101-1` (*where the decision ships as a commodity dataset, open supply is ~0*) **does not
  explain this plane**, because the register is free government data. But I predict **≥1 named commercial
  vendor selling aggregated US liquor-licence data** exists — i.e. the decision is sold even when the
  input is free. Both halves must hold for a HIT.
- **`51-P6`** LATAM returns **0 on-plane repositories**, and **≥1 major LATAM market has no single national
  published licence register** (licensing sits municipal). **75%.**
- **`51-P7`** MIT raw byte-length is **again not a constant**: **≥2 distinct lengths** among MIT files read
  this pass. Pattern 223 (operative sentence) adjudicates **100%** of fetched licences, and **≥1** case
  arises where filename or length alone would have given the wrong answer.
- **`51-P8`** Structural placeholder adjudication: **0 real** placeholders in what I write, **>0 inert**
  markers corpus-wide (code spans, meta-discussion of the gate itself). Positive control asserted **before**
  scanning the corpus, per `media` pass 101.
- **`51-P9`** Generic administrative tokens (`disciplinary action register` and kin) return **<20**
  repositories globally and **0 on-plane**.
- **`51-P10`** Pattern 225 **replicates**: some 4+-word query on this plane returns **0** where its 2-word
  subset returns **≥100**.

## 3. Named failure modes I am watching for

1. **A generated-repo farm or a homework cohort** on a niche token (pass 41 farms, pass 50's 90-repo
   cohort which scored 1.0 repos-per-owner and was invisible to the farm detector). I will census **owners
   and descriptions**, not just counts.
2. **Accepting a zero from a long query** (Pattern 225). Every zero gets its 2-word subset run before it is
   written.
3. **`eur-lex.europa.eu` unreachable** — eleventh consecutive fleet pass if it holds. Any EU claim will be
   labelled secondary.
4. **Licence byte-length carried as a constant** across industries — refused by construction this pass.
5. **Calling a 404 body a licence**: byte-count floor plus type check, and the probe path list extended with
   `.TXT` / `.MD` / `.Txt` per `media` pass 101's false absence on a 564★ repo.
6. **Reporting a truncated query as a zero** (`G50-6`). Rate-limited queries are recorded as *unmeasured*.

## 4. What would make this pass worthless

If I measure only the alcohol spine and never run the FSIS matched-cost control, the pass reproduces pass
50's exact weakness — one regulator, one site, consequence confounded with voluntariness. **The control is
the deliverable, not the census.**
