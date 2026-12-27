---
industry: retail
region: Global
updated: 2026-12-27
---

# Scorecard — Pass 66 (2026-12-27), the end-of-cloud-support plane

> Scored against `compose/predictions_pass66.md`, which was sealed in its own commit **before the first research
> search** and **has not been annotated** (`git log` shows exactly one commit touching it). All ten slots were
> written by this pass, and **all ten falsifiers were written as the exact logical negation of their claims**,
> which is the discipline `65-R8` demanded after pass 65 lost two of six inherited slots to the writing.

## 🎯 6 HIT · 4 REFUTED · 0 UNSCORABLE

| # | Verdict | Measured |
|---|---|---|
| **66-P1** | 🔴 **REFUTED on count** | Predicted copyleft **> half**. Floor n ≥ 8 cleared at **33** on-plane artefacts with a grant read from the bytes. Measured: **5 of 33 = 15.2 %** AGPL/GPL; **24 of 33 are MIT**. 🥇 **And it would have been CONFIRMED on stars (≈ 62 %)** — the flagships are AGPL, the long tail is MIT. See `66-R7`. |
| **66-P2** | ✅ **HIT** | Floor cleared: ≥ 2 independent sources in **all four** regions, none left silent. **ZERO instruments place a cloud-continuity or post-shutdown functionality duty on the SELLER** in NA, EMEA, APAC or LATAM. Every instrument found binds the **manufacturer**, and most oblige only disclosure. |
| **66-P3** | 🔴 **REFUTED, and the judgement call is declared** | Predicted **≤ 1** retailer/after-sales-facing artefact; measured **2**: `Junkz3/wrench-board` (repair-shop technician assistant) and `marcosblg/assetscope` (warranties + end-of-support desk). ⚠️ **Under a stricter reading — "a retailer proper" — the count is 0 and this would HIT. It is scored on the sealed wording, which says "retailer OR after-sales operation", and the falsifier triggered.** |
| **66-P4** | 🔴 **REFUTED** | Floor cleared at **4** tokens, both forms, negative control `"zzzabandonwarezzz"` asserted at **0**. **Not one token reached 100×**: `bricked` **68.5×**, `abandonware` 3.1×, `debloat` 1.9×, `unbrick` 1.7×. 🔑 **`65-R9`'s 1,341× is token-specific, not a property of single-word probing** — narrowed, not refuted. |
| **66-P5** | ✅ **HIT** | Floor cleared: 6 Spanish/Portuguese probes, control at 0. **LATAM non-empty at 2 on-plane artefacts** — `papaingeniero/ElOjoDelAbuelo` (MIT, a 2010 Galaxy S repurposed as an NVR) and `marcosblg/assetscope` (AGPL-3.0, warranties + `fin de soporte`). 📌 **But the surface is 11/13 student coursework; the region writes ABOUT the grievance where the anglophone plane writes AGAINST it.** |
| **66-P6** | ✅ **HIT, over-delivered** | Floor n ≥ 6 cleared at **27**. **25 of 27 (92.6 %) resolve to one identical grant**; **MIT-family 25 of 25 = 100 %**, across raw sizes **1,063–1,090 B**. Absorbed correctly: a `™` in the holder line and a **third** title spelling (`The MIT License`). |
| **66-P7** | ✅ **HIT, at exactly its floor** | **Exactly ONE** artefact in both the DPP tier and this plane: `MRJonam91/ProductGraph` (Apache-2.0). 📌 **Honest reading: 1 out of 235 × 466 means the two tiers are essentially disjoint. The prediction scraped its own floor and the finding is the disjointness, not the intersection.** |
| **66-P8** | ✅ **HIT, both limbs** | Floor of ≥ 5 ranked results cleared. **Topic probe: 5 of 5 genuine** (needed ≥ 3). **Bare phrase, read as the UNQUOTED form per `65-R1`'s own table: 0 of 5 genuine** (needed ≤ 2) — top hit `danderfer/Comp_Sci_Sem_2`, **the Bee Movie script**, at 242★. 🥇 **A third instrument the prediction did not name: the QUOTED phrase is 5 of 5 genuine at a 3★ ceiling.** |
| **66-P9** | ✅ **HIT** | EMEA's nearest instrument is **Directive (EU) 2019/771**'s update duty plus the **September 2026** pre-contract disclosure of the minimum update period. **It obliges updates and disclosure; it obliges nobody to keep a cloud running.** 🔴 **Scored on SECONDARY sources only — `eur-lex.europa.eu` does not resolve under this session's network policy.** |
| **66-P10** | 🔴 **REFUTED — the shelf claim reproduced** | Predicted ≥ 1 heading would match and the shelf claim would fail. Measured: **0 matches**, exactly as pass 65 reported. ✅ **The zero is TRUE.** 🔴 **The denominator is not:** pass 65 wrote *"0 of ~5,500"* against a repository holding **3,075** Markdown heading lines (3,073 real ATX headings; 3,156 including `.py` comments; 3,631 lines containing any `#`). **No construction reaches 5,500.** See `66-D1`. |

## What the scorecard says about the pass

🥇🥇🥇 **`65-R8` PAID OFF IN FULL, and this is the pass's cheapest important result.** Pass 65 lost **2 of 6**
inherited slots (33 %) to falsifiers that were not negations of their claims. Pass 66 wrote all ten as exact
negations and lost **0 of 10**. 🔑 **Every slot resolved to HIT or REFUTED; not one died on arrival. A population
floor (`128-R3`) plus a negating falsifier (`65-R8`) is, on this evidence, sufficient to make a sealed slot
scorable.**

🥇🥇 **The two refutations that taught the most were refutations of THIS KB's own generalisations, not of the
world.** `66-P1` carried `65-R3`'s audience/licence rule onto the promoted plane and found it true only when
star-weighted; `66-P4` carried `65-R9`'s stem discriminant forward and found it **40-fold token-dependent**.
📌 **Both sealed slots were built on last pass's flagship findings, and both narrowed them. Testing your own
conclusions out of sample is where the yield was.**

🥇 **"Expect at least two to lose" MET for the seventh consecutive pass** (4 of 10 refuted).

⚠️ **"Naming the likely loser does not localise the loss" — reproduced a SEVENTH time.** Two slots were declared
most likely to lose: **`66-P5` HIT** and **`66-P10` was REFUTED — but refuted in the direction that means the
KB's earlier claim was RIGHT.** One of two, again. 📌 **Meanwhile the hardest loss, `66-P1`, was a slot this pass
expected to hold because its mechanism had been measured only three days earlier.**

🔴 **And the pass's largest finding was not in any sealed slot.** `66-R1` — that this repository's two committed
normalisers disagree on the MIT fingerprint for 25 of 25 files, that the cause is case folding, and that the
1,020 B length they agree on is produced by the very operation that makes them differ — **was found by running
both instruments before adopting pass 65's fleet nomination, not by any prediction.** 🔑 **Three of the four
scored refutations came from the envelope; the finding that blocks a fleet-wide instrument change came from
obeying method obligation §5: RUN the committed instruments, re-measure, never repair.**
