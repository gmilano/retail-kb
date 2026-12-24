---
industry: retail
region: Global
updated: 2026-12-24
---

# Scorecard — Pass 65 (2026-12-24), right to repair

> Scored against `compose/predictions_pass65.md`, which was sealed in its own commit **before the first search**
> and **has not been annotated** (`git log` shows exactly one commit touching it; a copy taken off-repo at seal
> time is `cmp`-identical at close). `65-P1`–`65-P6` were inherited verbatim from `compose/predictions_pass64.md`;
> `65-P7`–`65-P10`, the population floors and the probe vocabulary were added by this pass before searching.

## 🎯 3 HIT · 1 HIT (floor unmet) · 3 REFUTED · 2 UNSCORABLE · 1 NOT COMPARABLE

| # | Verdict | Measured |
|---|---|---|
| **65-P1** | 🔴 **REFUTED, 0 of 8** | Predicted ≥6 of 8 pre-pass-57 licence files off by exactly +1 B. **All 8 matched EXACTLY (+0 B) and all 8 end in a newline.** No correction is owed by this repository. |
| **65-P2** | ✅ **HIT, both limbs** | Manufacturer-primary in **3 of 4** regions (NA, EMEA, APAC; LATAM places it in the CDC, reaching the chain). Retailer-facing open artefacts: **1** (`papeclem/Rifa-public`), floor ≤ 2 satisfied. Floor of ≥1 instrument in ≥3 regions cleared. |
| **65-P3** | ✅ **HIT, over-delivered** | Floor n ≥ 6 cleared at **28**. Split by audience is real **and the licence family tracks it** (AGPL/GPL → repairer; Apache-2.0 → obligated manufacturer; MIT → the shop). **A fourth audience appeared that the prediction did not name: the DESIGNER** (`WOAION/ise`). |
| **65-P4** | ⚪ **UNSCORABLE** | Four declared names returned **74 / 52,286 / 6,037 / 599**. **No name at 0 hits** ⇒ claim false. **Not within one order of magnitude** ⇒ falsifier also false. **Both halves false at once** — see `65-R8`. |
| **65-P5** | 🔴 **REFUTED under both instruments** | Floor of ≥5 ranked results cleared. Quoted: **5 of 5** in the top 5 are genuine. Unquoted: **3 of 5** genuine. The prediction needed ≤2; **both forms refute it.** Pass 64's 588★ Steam unlocker does reproduce (593★) — **on the unquoted form only.** |
| **65-P6** | ⚠️ **HIT on its claim, FLOOR UNMET** | **`heaversm/electronics-repairability-scores` has NO licence file and declares `"license": "ISC"` in `package.json` alone** — exactly the predicted artefact. 🔴 **But the sealed floor (n ≥ 3 artefacts in a package ecosystem) was NOT cleared**: only 2 of the 7 repos checked carry any manifest. **One instance is not a rate, and the floor is doing its job by refusing to let this be published as one.** |
| **65-P7** | ⚪ **NOT COMPARABLE, by its own floor** | The sealed floor required the pass-31 baseline query to be reconstructable. **It is not** — 272/275 was published without recording the quoted-vs-unquoted form, and this pass measured those at **74 and 282**, a 3.8× fork. The 282 suggests a near-flat four years; **this KB will not score it.** |
| **65-P8** | ⚪ **UNSCORABLE** | Claim: Tier C "EMPTY or a single dormant claimant" — **false** (`"repair shop" management` = **625**, with live MIT and live AGPL systems). Falsifier: "≥2 live permissively licensed" — **did not trigger** (only 1: `ChanMeng666`, MIT). **Claim false, falsifier silent** — see `65-R8`. |
| **65-P9** | ✅ **HIT, with a sharper mechanism than predicted** | Floor of ≥2 named EU instruments cleared (Directive (EU) 2024/1799; ESPR repairability consultation, 3 Nov 2026 – 9 Feb 2027). **No open implementation of a statutory repairability score exists** — `"indice de réparabilité"` returns **1**. 🥇 **The mechanism was not predicted: the open world implemented iFixit's PRIVATE score instead** (`ifixit-repairability-scores` WTFPL 2013, `iFixit-Repairability-Dashboard` MIT 2021, `ifixit-mcp` 2026). **The published score got the code; the statutory one got none.** |
| **65-P10** | 🔴 **REFUTED** | Predicted a Spanish/Portuguese rights tier on pass 64's recruitment model. **`reparabilidade` 0 · `"derecho a reparar"` 0 · `"direito de reparar"` 0 · `reparabilidad` 1**, and that one (`WOAION/ise`, CC BY-SA 4.0, 0★) is a **design-phase ecodesign index**, not a repair artefact. 🔑 **LATAM is empty of the RIGHT and full of the REPAIR: 524 shop-management repos against one.** |

## What the scorecard says about the pass

🥇🥇🥇 **The three refutations and the two unscorables were the yield; the three hits confirmed structure already
suspected.** This reproduces pass 128's meta-conclusion exactly, on a different industry.

🥇🥇 **`65-R8` is the pass's methodological result and it was produced by the scoring, not by the research.** Two
of six inherited slots could not be scored **because their falsifiers were not the logical negations of their
claims** — `65-P4` paired a conjunction with an "all four within one order of magnitude" tripwire, `65-P8` paired
"empty" with "≥2". 🔑 **A population floor (`128-R3`) is necessary and not sufficient. The falsifier must NEGATE
the claim, or the slot is dead on arrival. 20 % of this pass's inherited envelope was lost to writing, not to
the world.**

🥇 **"Expect at least two to lose" MET for the sixth consecutive pass** (3 refuted + 2 unscorable + 1 not
comparable = **6 of 10 did not hit cleanly**).

⚠️ **"Naming the likely loser does not localise the loss" — reproduced a SIXTH time, and this pass is the
cleanest instance yet.** Two slots were declared most likely to lose: **`65-P6` HELD on its claim** and
**`65-P10` LOST**. One of two. 📌 **Meanwhile the slot that lost hardest — `65-P1`, refuted 0-of-8 — was the one
the sealing pass said it "most wants tested" and plainly expected to hold.**

🥇 **And `65-P1` is the second consecutive pass in which THIS KB'S OWN CARRIED-FORWARD NUMBER was the suspect and
the suspicion was WRONG.** Pass 128 filed the inverse rule — *flip the prior, treat a carried-forward count as
probably meaningful until read* — and pass 65 is its confirmation on a second KB: **the stored byte counts were
right, and the instrument that doubted them was wrong.**
