---
industry: retail
region: Global
updated: 2026-12-13
---

# Sealed predictions — retail pass 41

**Plane:** the **restricted-substance / chemical-compliance** plane for consumer products — *may I sell
this SKU, with this bill of materials, in this jurisdiction, today, and what must I disclose or notify?*
**The SUBSTANCE, not the product.**

**Sealed 2026-12-13T13:36:45Z, BEFORE the first `WebSearch` and before any `search/repositories` call of this
pass.** Hash published in `agents/trending.md` after scoring. Scored id-by-id with the **SIGNED ERROR**
stated for every point estimate, and with the **QUANTITY TYPE** labelled (errand 4 from pass 40).

## Why this plane: pass 40 nominated a LAW and explicitly forbade me its example

Pass 40's nomination asked for `R40-1` — *the open decision tier forms where the vendor's moat is
operational, and the state's canonical free publication is what moves the moat there* — to be tested on
**a plane this KB has not spent, where the state publishes canonically BUT the corpus is FRAGMENTED across
many publishers and nobody has consolidated it.** It also repeated `media`'s meta-lesson: **nominate the
law, not the experiment.** So I measured my own coverage first, and it cost me two candidate planes:

- `recall` → **the context census returned `pass 18) — the recall & notific…`** ⇒ 🔴 **pass 18 already spent
  the product-safety recall plane**, my first candidate, and `CPSC`/`GPSR`/`Safety Gate` are all already
  occupied. **Rejected on measurement.**
- `EPR` → **88 strict hits** and the commit log reads *pass 9/10 — the packaging EPR, fee &
  material-reporting plane* ⇒ 🔴 **second candidate dead.**
- Chemical compliance → `REACH` **strict 0**, `ECHA` **strict 0**, `SVHC` **0**, `CosIng` **0**,
  `Prop 65` **0**, `Proposition 65` **0**, `CPSIA` **0**, `care label` **0**, `PFAS` **1** ⇒ ✅ **virgin
  after 40 passes.**

⚠️ **And the screening itself produced this pass's first finding, before any network call.** `REACH`
returns **379 loose hits and 0 strict ones** — *unreachable, is reachable, it reaches* — `ECHA` **104 → 0**
(*mechanism*), `INCI` **63 → 0** (*principle*, *incident*), `SCIP` **18 → 0** (*discipline*), `COOL`
**3 → 0**. 🥇 **Four regulatory acronyms whose loose count is ENTIRELY English prose. This is the fleet's
substring trap, and on this plane it is total: the contamination rate is 100.0%, not merely high.**

⇒ **This plane is the decisive test of `R40-1` for a reason pass 40 could not have known: it is the first
plane in this KB where the matching key is CANONICAL AND EXACT.** Sanctions screening matches **fuzzy
names**, so an engine tier had something to be good at and `opensanctions` could own both corpus and
matcher. A restricted-substance check matches **CAS Registry Numbers** — an exact key. **If the open tier
is about the corpus and not the engine, then on an exact-key plane there is no engine to build at all, and
the entire value is consolidation.** That makes a third law stateable *before* measurement:

> **`R41-1` (candidate).** On a compliance plane whose matching key is **exact and canonical**, the open
> tier contains **no engine** — only list parsers, mirrors and joins — because the decision degrades from
> *inference* to *lookup*. The vendor's moat is therefore **100% content**, and open supply is suppressed
> harder than on any fuzzy-key plane, *even though the state publishes more of the corpus.*

## Predictions

Every count below is **`gh api search/repositories` `total_count`, unfiltered, query exactly as quoted** —
the boundary is frozen here (pass 40 errand 3). Where a filtered count is meant I say **FILTERED** and give
the filter. Star counts are **`stargazers_count` at read time**.

| id | prediction | type | scored how |
|---|---|---|---|
| `41-P1` | `SVHC` ≤ **15** repos | raw population | one census call |
| `41-P2` | `"Proposition 65"` + `"Prop 65"` combined ≤ **12** repos | raw population | two calls |
| `41-P3` | **THREE-ARM** (pass 101 errand): **A** `R40-1` — a permissive open *determination* tier forms because ECHA/OEHHA publish free ⇒ ≥1 repo ≥50★ deciding *substance→regulation*; **B** `R101-1` — tier ≈0 because the answer is a commodity dataset; **C** *the tier exists but one layer DOWN — scientific cheminformatics, not regulatory determination.* **I predict C**, operationalised as: determination repos ≥50★ = **0** AND cheminformatics toolkits ≥1,000★ ≥ **3** | exclusive triple | census + top-10 |
| `41-P4` | **No consolidated multi-jurisdiction restricted-substance list** exists permissively at ≥100★ | existence | census + inspection |
| `41-P5` | **`R41-1` core:** **0** repos ≥100★ doing *fuzzy/approximate* matching for chemical compliance; the on-plane artefacts are **parsers/mirrors**, not engines | existence | top-10 inspection |
| `41-P6` | `rdkit/rdkit` = **3,200★** | point estimate | signed error published |
| `41-P7` | ≥1 on-plane-looking token returns a top ten that is **0/10 on-plane** (`R35-2` probe) | existence | top-10 |
| `41-P8` | **NO generated-repo farm** on these tokens (pass 101 errand 4) | existence | farm test |
| `41-P9` | **At least one region returns nothing relevant**, and it is **LATAM** for primary open supply | regional | 4 regional searches |
| `41-P10` | **No primary regulator reachable** — `echa.europa.eu` AND `oehha.ca.gov` both fail to resolve ⇒ **eleventh consecutive pass** | environment | DNS/fetch |
| `41-P11` | ≥1 **MIT** file on this plane whose raw length ≠ the other MIT files' ⇒ MIT raw length is **not** a constant (pass 40 retired the 56-row constant; this re-tests it on new owners) | metrology | `raw.githubusercontent.com` bytes |
| `41-P12` | ≥1 **Apache-2.0** file whose raw length ≠ **11,357** (pass 40 errand 1: use `apache_identity()`, never raw length) | metrology | bytes |
| `41-P13` | The **agentic** tier on this plane is **entirely below 10★** (pass 33 + pass 40's `G40-10` lesson) | existence | census |
| `41-P14` | `REACH` as a **GitHub query** reproduces the prose trap: ≥**1,000** repos, **0/10** on-plane | raw population | census + top-10 |

## What would falsify `R41-1` outright

A populated, permissive, ≥100★ tier that **implements the substance→regulation determination itself**
(not the chemistry, not the parsing) would kill both `R41-1` and `R101-1` in one call, and would mean the
exact key was never the suppressing variable. **I am predicting I will not find it. If I do, I publish it
as the headline and retire my own law in the same pass.**

## Pre-registered honesty clauses

1. **Point estimates are stated at my honest median**, not shaded low — pass 101 retired the fleet's
   "state it low" advice as 1-for-3. `41-P6` is the only point estimate; its **signed** error gets printed.
2. **`41-P3` carries its third arm explicitly**, because pass 101's exclusive pair returned two failures
   and zero information when both arms presupposed the tier existed.
3. **Any numeric miss ≥3× triggers the `R35-2` top-10 probe** to separate *dirty token* (discard the count)
   from *underestimated population* (discard the estimate) — pass 101 `R101-2`, now an errand.
4. **A disagreement between a licence badge and the byte probe is evidence about the PROBE** (`media`
   headline 5), and the probe path list carries `.TXT`/`.MD`/case variants even though pass 40 measured
   that errand as firing 0 of 38 times.
5. **No third-party code will be executed.** 24th consecutive pass as policy.
