---
industry: retail
region: Global
updated: 2026-12-27
---

# Scorecard — Pass 72 (2026-12-27), the 122 unread grants read at series scale

> Scored against `compose/predictions_pass72.md`, sealed in its own commit **before the first research
> search** (`065a93e`, pushed and verified on the remote by `ls-remote` before any query) and **never
> annotated** — `git log` shows exactly one commit touching it. All ten slots were written by this pass,
> each with a population floor (`128-R3`), a falsifier intended as the exact negation of its claim
> (`65-R8`), exactly one claim per slot (`67-D1`) and its unit declared (`69-R0`).

## 🎯 8 HIT · 1 REFUTED · 1 UNSCORABLE

| # | Verdict | Measured |
|---|---|---|
| **72-P1** | ✅ **HIT — and the floor was cleared 2.5× over** | Predicted **ZERO** of ≥ 40 non-commerce `genpark-*` repositories carrying the 643-byte commerce template. Floor cleared at **100**, drawn **in code** by deterministic stride over a 997-repository pool (`67-D5`), the pool asserted to contain **0** commerce members (negative control), and the **positive control asserted first** — a known commerce member's `LICENSE` md5'd to the target `9d578d4e…` before any zero was believed (`69-D2`). Measured **0 of 100**. 🔑 **7 of the 8 commerce templates are commerce-only; exactly one crosses, and it is the one whose holder is `AlphaPark Inc.` — the account's own namesake — at 5 inside and 9 outside.** |
| **72-P2** | ✅ **HIT — and the reverse side of the boundary is the larger finding** | Predicted **ZERO** of all 136 carrying no grant at any of 6 spellings on the measured `default_branch`. Floor cleared at **all 136**, not a sample; **0 UNREACHABLE**, so no absence was confused with a death (`66-D3`). Measured **0 of 136** — every member carries `LICENSE` at the **first** spelling, and **all 136 default to `main`**. 🥇🥇 **Against this, the 100 drawn outside the slice return 81 with NO grant at 6 spellings (81.0 %). The commerce slice is the only part of a 2,026-repository estate that licenses anything at all.** → `Pattern P72-1`. |
| **72-P3** | ✅ **HIT** | Predicted **≤ 10** distinct md5s across the 136 bodies. Floor ≥ 120 retrieved cleared at **136 of 136**; every md5 printed with its byte size and a named representative. Measured **8**: 643 B (52) · 827 B (30) · 1,113 B (30) · 1,138 B (12) · 1,071 B (5) · 1,214 B (5) · 695 B (1) · 1,088 B (1). **A 136-repository series is 8 files.** |
| **72-P4** | ✅ **HIT** | Predicted the 643-byte body the **single most frequent** of the 136. Measured **52 of 136 = 38.2 %**, against 30 for the next two. 🔑 **The modal licence of this series is an MIT grant with its entire final paragraph — warranty disclaimer and liability limitation — deleted.** |
| **72-P5** | ✅ **HIT, and by nearly 18 points** | Predicted the series-scale incomplete share **< 78.6 %** (pass 71's 11-of-14 sample rate). "Incomplete" was defined **before** the run and **not revised after seeing the distribution**: a body that is neither canonical MIT nor complete Apache-2.0 whose deficit is a **named deleted clause**. Measured **83 of 136 = 61.0 %** incomplete, **53 = 39.0 %** complete. **Three incompleteness species, each named:** 643 B = warranty + liability deleted (52); 827 B = the Apache *"how to apply"* header shipped as the licence, granting nothing (30); 695 B = disclaimer cut to one line, liability deleted (1). 🔑 **Pass 71's 14-row sample overstated the rate by 1.29× — the sample was not wrong about the defect, it was wrong about its prevalence.** |
| **72-P6** | ✅ **HIT — the species is unambiguous on both axes** | Predicted the modal `pushed_at` calendar date across the 136 holding **< 90 %**. Floor cleared: all 136 dates read from `search/repositories` **unsorted** (`71-D3`), query printed. Measured **30 of 136 = 22.1 %** on 2026-10-30, across **9 distinct dates**. **`71-R1` honoured — both axes reported:** Axis 1 (cross-account synchrony) is **inapplicable at 1 owner**; Axis 2 (intra-account volume) is **2,116 repositories, 2,026 on one naming grammar = 95.7 %**. 🔑 **This is a FACTORY — continuous, single-account, high-volume — and the fleet detector that caught the 88-account set would score it 22.1 % and call it clean. Neither detector degrades into the other** (`Pattern P71-6` confirmed out of sample). |
| **72-P7** | 🔴 **REFUTED — `66-R7`'s streak ends at six planes, and the mechanism is `70-R4`** | Predicted `MIT` the single most frequent bytes-read grant among on-plane artefacts outside `Alpha-Park`. Floor n ≥ 8 cleared at **22**, each grant read from the bytes on the **measured** branch. Measured **Apache-2.0 11 (50.0 %) · MIT 6 (27.3 %) · BSD-3 2 · LGPL 1 · GPL 1 · CC0 1.** 🥇 **The streak did not break randomly: it broke on the first plane whose artefacts are written by INSTITUTIONS.** Google (UCP, AP2, a2a-x402), OpenAI+Stripe (ACP), Anthropic, NVIDIA — **every protocol-tier artefact is Apache-2.0, the licence with an express patent grant** — while every MIT row is an individual or a startup. **`70-R4`'s institution/individual split is not merely confirmed a seventh time; it is the cause of this refutation.** 🆕 **A second anchor recorded: canonical Apache-2.0 = `633e88218309` @ 8,383, across 8 artefacts and 4 raw sizes.** |
| **72-P8** | ⚪ **UNSCORABLE — and the reason is a defect in the gap it was sealed against** | Sealed to ask whether **ZERO of the 12** search-invisible repositories had become search-visible. 🔴🔴 **`71-G4` recorded the CARDINALITY and named NOT ONE MEMBER**, so the identity of "the 12" cannot be tested by any later pass and the slot **cannot be scored on its sealed wording** (`72-D4`). **Scored UNSCORABLE rather than quietly re-interpreted as a count comparison**, which would have let a 12-vs-12 match read as a HIT it did not earn. ✅ **The debt is paid instead:** `invisible_census.sh` re-derived the population at `09ce785` and reproduces pass 71 **exactly** — **26** not returned by search, **12 live (search-invisible)**, **14 UNREACHABLE**, `veristack-tech` **4** / `Mattbusel` **3** — **and names all 12** in `intel/trends.md` §6 so pass 73 can score what pass 72 could not. 🔑 **`opening-hours/opening_hours.js` is among them: search-invisibility is not a quality signal.** |
| **72-P9** | ✅ **HIT — at 15.0× against a bar of 10×** | Predicted the marker-matched row count exceeding the genuinely condemned count by **≥ 10×**, both produced by committed code at `09ce785` with the marker set printed and the condemned count defined by a **polarity axis** rather than marker presence. Measured over **860** table rows carrying a slug: **165 marker-matched · 11 WARNED (an imperative addressed to the reader) · 157 field-value-only = 15.0×**. All 11 warned rows **named** (`69-R4`) and **audited by hand** — all four spot-checked are genuine imperatives (`do not vendor`, `do not import`), so the axis holds. 🔑 **But the audit found the unit is still wrong one layer down: polarity is a property of the (ROW, SLUG) PAIR, not of the row.** The row condemning `MoonWeaponsmith/r19-iannuttall-claude-agents-ecommerce` **cites `iannuttall/claude-agents` approvingly in the same sentence**, and the extractor emits both with one verdict. Measured: **9 of 860 rows (1.0 %) carry 2+ slugs, emitting 19 distinct slugs**; **1 of the 11 warned rows** is such a pair — *the most consequential subset*. |
| **72-P10** | ✅ **HIT — declared most likely to lose, and it won on the probe LANGUAGE** | Predicted **≥ 2 independent** sources giving a **2026/2027** agentic-commerce or retail-AI figure **specific to LATAM**, not to "emerging markets" or "global". Floor cleared: each figure quoted with year, unit and **observation-or-model** status; sources not republishing one another. Measured **≥ 4 independent houses**: **Visa** (five-country survey AR/BR/CO/DO/MX — 80–85 % would let an agent compare prices, 39–52 % would let it pay), **Global Payments** (21 % would let it pay), a **VTEX**-cited report (Brazil willingness 39 %→72 % YoY), **AMVO** (Mexican e-commerce MXN 941 bn, +19.2 %, 77.2 m buyers). Plus **two named first transactions** — Mexico's first agentic payment (**Getnet + Neivor + Mastercard, June 2026**) and **Visa's three Brazilian pilots** (Livelo, Getnet, Cluster) — and a **dated regulator position** (Banco Central do Brasil: no formal AI rules before end-2026). 🔑 **Pass 71 described this same region in English as "0 of 75 sites agent-transactable". The region did not change in six days; the instrument did** (`Pattern P72-5`). 🔴 **And the new data carries its own contradiction: Visa 39–52 % against Global Payments 21 % on the same act — a 2.5× spread between two 2026 vendor surveys, published as a range and left unreconciled (`72-G9`).** |

## What the scorecard says about the pass

**8 HIT · 1 REFUTED · 1 UNSCORABLE.** The hit rate is high because the plane was **measurable**: the
nomination arrived with its denominators intact (all three reproduced **exactly** — 2,116 / 2,026 / 136),
and seven of the ten slots are questions a census can answer. 🔑 **The two slots that did not hit are the
two worth reading.**

- **`72-P7`'s refutation is the pass's most transferable result.** A rule this KB had confirmed on six
  consecutive planes broke on the seventh, and it broke **for a reason the KB had already written down**:
  institutions publishing a standard that carries patent exposure choose the licence that grants patents.
  **A rule that fails predictably has become a better rule.**
- **`72-P8`'s unscorability is a finding about this KB's own bookkeeping, not about GitHub.** A gap recorded
  as a number cannot be closed. It would have been easy to score it HIT by silently re-reading it as a
  count comparison — **12 then, 12 now** — and the honest verdict costs a slot and buys a standing
  obligation.

⚠️ **Where a slot was helped by its wording, that is said plainly.** `72-P2` asked only whether *any* of the
136 lacked a grant; the **81.0 % unlicensed rate outside the slice** — the larger result by far — is
something the slot did not ask for and would not have caught. `72-P1` and `72-P2` together are a boundary
test only because a second, unsealed sample was drawn to give the first one something to be a boundary
*against*.

🔴 **Three of this pass's four defects are in code or commands it wrote itself** (`72-D1` case-sensitive
spelling set, `72-D2` exit code read through a pipe, `72-D3` header row parsed as data), **and all three
were caught by cross-reading two instruments over one object** — including `72-D1`, caught because the
pass's own pre-seal channel control and its census disagreed about `woocommerce/woocommerce`. **`70-R5`
has now paid for itself in four consecutive passes.** ✅ **`72-D1`'s containment was measured and published
before the headline figures, not after: 0 of 136 inside and 0 of 10 re-probed outside are affected.**
