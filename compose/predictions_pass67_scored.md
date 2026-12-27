---
industry: retail
region: Global
updated: 2026-12-27
---

# Scorecard — Pass 67 (2026-12-27), the extended-warranty / service-contract plane

> Scored against `compose/predictions_pass67.md`, sealed in its own commit **before the first research search**
> and **never annotated** (`git log` shows exactly one commit touching it). All ten slots were written by this
> pass, each with a population floor (`128-R3`) and a falsifier intended as the exact negation of its claim
> (`65-R8`) — **and one of the ten failed that second test in a way the discipline does not yet cover.**
> See `67-D1`.

## 🎯 7 HIT · 3 REFUTED · 0 UNSCORABLE

| # | Verdict | Measured |
|---|---|---|
| **67-P1** | 🔴 **REFUTED on count, and `66-R7` reproduced** | Predicted MIT **> half** of bytes-read grants. Floor n ≥ 8 cleared at **16**. Measured **7 of 16 = 43.8 % MIT** — a plurality, not a majority; AGPL-3.0 is 4, GPL-3.0 2, Apache-2.0 1, proprietary 1, **no grant at all 1**. 🥇 **Weighted by stars, AGPL-3.0 is ≈ 95 %** (`Warracker` 1,596★, `OCA/rma` 96★, `warranty-watcher` 25★). **`66-R7` — the licence mix is a function of the weight — now holds on two independent planes.** |
| **67-P2** | ✅ **HIT** | Floor cleared: ≥ 2 independent sources in **all four** regions, none silent. **ZERO instruments** oblige a warranty or service-contract provider to cover a **non-fault** functionality loss. Every instrument found keys on defect, fault, non-conformity or breakdown. 🔑 **`66-P2` found no statute binding the seller to cloud continuity; this finds no contract reaching a working device. Same gap, measured from both sides.** |
| **67-P3** | ✅ **HIT, over-delivered 7×** | Predicted **≥ 2** retailer/dealer/after-sales-facing artefacts; floor n ≥ 8 cleared at **25**. Measured **≈ 15**: three storefronts' RMA modules, the underwriter's own plugin, the EU-withdrawal returns portal, an MSP warranty desk, **two LATAM retailer pricers**, a Chinese after-sales agent. 🔑 **Pass 66 measured 2 on the liberation plane and called it a stretch. The retailer appears where the retailer took money.** |
| **67-P4** | ✅ **HIT, both limbs** | Floor of ≥ 5 ranked results cleared. **Topic probe: 4 of 5 genuine** (needed ≥ 3). **Unquoted bare phrase: 0 of 5 genuine** (needed ≤ 2) — and 🥇 **three of the five are repositories whose entire content is a copy of the GNU GPL**, because "extended" and "warranty" both sit in the warranty-disclaimer boilerplate this KB reads for every row. **A third instrument the slot did not name: `topic:warranty-management`, 5 of 5 genuine, ceiling 64× higher — see `67-R4`.** |
| **67-P5** | ✅ **HIT** | Floor cleared: **6** Spanish/Portuguese probes, negative control `"zzzgarantiaextendidazzz"` asserted at **0** pre-verdict. LATAM non-empty: **`GabiProm/garantias-app`** (MIT, full-stack warranty management, Spanish). 🥇 **And the surface NAMES RETAILERS** — Etafashion, Falabella, Chapur, plus a standalone quoter. 📌 **Declared most likely to lose; it HIT, and it HIT differently from pass 66's equivalent slot.** |
| **67-P6** | 🔴 **REFUTED on limb 2, and the refutation names the fix** | Limb 1 held: the instruments disagree on **7 of 7**. Limb 2 failed: **case folding is NOT the entire cause.** Normalised lengths agree on only **5 of 7**; the two outliers differ by **exactly 34 B** = `Copyright (c) Mage-OS Association\n`, because `pass57_mitnorm.py:76` **requires `\d{4}`** and `grant_fingerprint.py:48` does not. Reconciliation ceiling **5/7 = 71.4 % < 90 %**. 🥇 **The older instrument reports canonical MIT as `UNRECOGNISED`. Pass 66 diagnosed the cosmetic defect and missed the one that changes a verdict.** |
| **67-P7** | 🔴 **REFUTED, and the disjointness reproduces** | Predicted **≥ 1 further** artefact in both pass 66's end-of-cloud plane and this one, excluding `marcosblg/assetscope`. Measured against pass 66's own committed sections: **zero.** 📌 **Pass 66 measured its tier intersection at 1 of 235 × 466 and called the finding disjointness. Same shape, different plane pair, same single shared artefact. Narrative adjacency is not corpus adjacency.** |
| **67-P8** | ✅ **HIT on the sealed wording — ⚠️ mischaracterisation declared** | `topic:warranty`'s #1 by stars is **`mhaowork/warranty-watcher` (25★, AGPL-3.0)**, sense-read: MSP warranty **lookup and sync**, **not** an extended-warranty or service-contract system — **the sealed falsifier did not trigger.** 🔴 **But the claim's second limb — "it will be a homograph" — is FALSE: it is genuine warranty software.** Scored on the wording; the writing is logged as **`67-D1`**, `65-R8` reproducing inside the pass that re-adopted it. |
| **67-P9** | ✅ **HIT on the claim — 🔴 published as a discovery it was not** | EMEA's nearest instrument is a **disclosure** duty, not a cover duty: **Commission Implementing Regulation (EU) 2025/1960**, a harmonised legal-guarantee notice **applicable since 2026-09-27**, plus **Directive (EU) 2019/771 Art. 17** (binding on the guarantor per its own statement and advertising, durable medium at delivery, five mandatory elements, form defects not voiding it). **It obliges display and content; it obliges nobody to cover a non-fault loss.** 🔴 **Scored on SECONDARY sources only — `eur-lex.europa.eu` does not resolve under this session's network policy.** 🔴🔴 **And `67-D5`: pass 46 had already recorded this exact instrument, with the OJ dates and the annex structure this pass did not obtain. The prediction is right; the 🥇 this pass first put on it was not.** |
| **67-P10** | ✅ **HIT, and it is the pass's largest finding** | Three-phrase probe returns **0** (claim reproduces); single word `warranty` returns **10**; denominator **3,121 ATX heading lines constructed in code**, paying `66-D1` in full. 🥇🥇🥇 **And reading the 10 produced `67-R1`: `## Added 2026-12-13 (pass 46) — the consumer warranty-terms plane` published `sassanix/Warracker` at ★1,588 and `willliam99/WarrantyRoster` — this plane's flagship and its #2 — 21 passes before pass 66 called the ground empty. A true zero from the wrong probe certified a worked plane as virgin.** |

## What the scorecard says about the pass

🥇🥇🥇 **THE MOST VALUABLE RESULT CAME FROM THE SLOT DECLARED MOST LIKELY TO LOSE, AND IT CAME FROM READING THE
MATCHES RATHER THAN COUNTING THEM.** `67-P10` was sealed as a self-audit and scored a HIT on both limbs — but
its worth is not the verdict. **Reading the 10 matching headings found that pass 46 had already censused this
entire plane, flagship included.** 🔑 **The prediction asked whether a number would reproduce; the finding came
from asking what the number was made of. A pass that had only scored the slot would have published the nomination
unchallenged.**

🥇🥇 **"RUN THE COMMITTED INSTRUMENTS, RE-MEASURE, NEVER REPAIR" PAID FOR THE SECOND CONSECUTIVE PASS.**
Method obligation §5 produced `67-R2` — a four-digit-year dependency that makes `pass57_mitnorm.py` reject
canonical MIT — and `67-R3`, the overturning of `fe2a9817987f`'s retirement on four out-of-sample
reproductions. **Neither was in any sealed slot.** 📌 **Pass 66 said the same thing about `66-R1`. Two passes
running, the finding that changed a fleet-wide rule came from obeying §5 rather than from the envelope.**

🥇 **"Expect at least two to lose" MET for the eighth consecutive pass** (3 of 10 refuted).

⚠️ **"Naming the likely loser does not localise the loss" — reproduced an EIGHTH time, and emphatically.** Both
declared losers (`67-P5`, `67-P10`) **HIT**. The three that lost — `67-P1`, `67-P6`, `67-P7` — were all slots
built on **pass 66's own flagship findings**, and all three lost by **narrowing** them rather than breaking
them. 🔑 **Third consecutive pass in which carrying last pass's conclusions out of sample is where the yield
was, and this pass confirms the pattern: the sealed slots that lose are the ones that assume the previous pass
was general.**

🔴🔴 **AND `67-R1` REPRODUCED INSIDE THE PASS THAT DISCOVERED IT, WITHIN THE HOUR.** This pass caught pass 66
for certifying a worked plane as virgin, published the rule, built `concept_probe.sh` to enforce it — **and had
itself already published Regulation (EU) 2025/1960 as a 🥇 EMEA discovery that pass 46 recorded 14 days earlier
with better provenance.** The duplication was caught **by running this pass's own new instrument on this pass's
own output**, before the commit. 🔑 **The rule is not "pass 66 was careless". The rule is that a shelf claim is
unreliable in the direction of FALSE VIRGINITY for everyone, including the pass that discovers it — and the only
defence that worked was a tool, run on oneself.** Logged as `67-D5`.

🔴 **The pass's own discipline failed once more, in the clause that re-adopted the discipline.** `67-D1`: a
two-limb claim with a one-limb falsifier. `65-R8` demands the falsifier be the exact negation of the claim and
**says nothing about claims that contain two claims**. **An exact negation of a conjunction is not the negation
of its first conjunct.** 📌 **Seventh consecutive pass of this KB in which a defect was in the MEASURER and not
the corpus, and the third in which the pass caught its own.**
