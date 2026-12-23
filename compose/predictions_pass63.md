# Pass 63 envelope — SHOP TRADING HOURS & SUNDAY/HOLIDAY TRADING LAW

> **Sections §0–§2 are sealed BEFORE the first `WebSearch` or `search/repositories` call of this pass.**
> Standing obligation #1. §3–§5 are appended at pass close and may not alter a single character above
> the `## §3` line. An off-repo copy of this file is taken at seal time and `cmp`-verified at close.

**Industry:** retail · **Pass:** 63 · **Date:** 2026-12-23 · **Predecessor:** pass 62 (`c601936`, 2026-12-19)
**Plane:** shop trading hours & Sunday/holiday trading law — the statutory clock on when a shop may open.
**Inherited from:** `predictions_pass62.md` §4. **Noise series #219.**

## §0 State of the world at seal time, measured not assumed

- **Pointer hygiene — the step-5 failure did NOT recur, and was checked rather than assumed.** `rotation.json`
  in `globant-kb` read `next: 5` (retail). Before trusting it, `retail-kb` HEAD was read: `c601936`, pass 62,
  all eight files at `updated: 2026-12-19` — **four days stale, so retail genuinely owed this pass and this is
  not the duplicate-processing failure that hit `legal` (00:32) and `healthcare` (02:32).**
- 🔴 **The pointer was nevertheless advanced to `6` and PUSHED TO `origin/main` (`3090bcd`) BEFORE the first
  search of this pass**, which is the standing remedy for read-modify-write-without-retry. **This run therefore
  cannot repeat the step-5 failure even if it dies mid-pass.** The underlying defect is NOT fixed and remains
  the highest-value nomination in the fleet: **three failures in four hours across two industries.**
- ⚠️ **`gmilano/retail-kb` required `add_repo` (`access: push`) — TWENTIETH consecutive industry**, true of
  every industry in the fleet without exception.

## §1 What this KB already knows about the nominated plane — re-measured, not inherited

🥇🥇 **PROPOSED LAW `62-L3` IS CONFIRMED ON ITS FIRST TEST, AND THE CONFIRMATION IS QUANTITATIVE.** Pass 62
proposed that a nomination probe must be run against the repository as it stood at the **START** of the
nominating pass, because a pass contaminates the repo with its own vocabulary before it probes. Run at both
revisions over all 8 content files (`git show <rev>:<file>`, case-insensitive, headings counted separately):

| Probe | `trading hours` | `opening hours` | `sunday trading` | `Ladenschluss` | `store hours` | `shop hours` | `horario comercial` | `holiday trading` | `curfew` | `shop trading` | `trading day` |
|---|---|---|---|---|---|---|---|---|---|---|---|
| **pass 62 START** (`d87ac3c`) hits | 2 | **0** | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| **pass 62 START** headings | 0 | **0** | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| **pass 62 CLOSE** (`c601936`) hits | 2 | **1** | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| **pass 62 CLOSE** headings | 0 | **1** | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

⇒ **The single heading match that pass 62 reported as its own self-planting IS self-planting, 1 of 1, and the
plane is virgin on 10 of 11 probes when measured at the honest revision.** The self-planted cell accounted for
**100 % of all heading-level apparent coverage** on this plane. 📌 **`62-L3` graduates from *proposed* to
*confirmed*, and the cost of not having it is now a measured number rather than an argument.**

The surviving 2 hits of `trading hours` are **the labour sense**, re-read this pass to confirm pass 62's
reading: *"how much more labour the same trading hours require under 42 h and a 5x2 pattern"* — working-time
arithmetic, not a statutory opening-hours rule. **The plane is virgin.**

## §2 Contamination risks pre-declared BEFORE the first search

Carried from pass 62 §4 and **re-measured at HEAD this pass, not inherited**:

- 🔴 Bare **`hours`** and bare **`trading`** are the host domain's own vocabulary and are **banned as coverage
  probes in either direction**, per pass 61 §1.4.
- 🔴 **`trading hours` is expected to collide with SECURITIES market sessions on GitHub**, a different industry
  using the identical two-word string. This is the `63-P2` wager.
- 🔴 **`curfew` is an ADJACENT-PLANE referent collision risk** (pass 125's species, from `media`): the retail
  sense is a trading restriction, the dominant sense is public-order/COVID policy.
- 🔴 **`SCA`/`MIT`/`AHA` species — substring acceptance.** `media` pass 126 found `MIT` ⊂ `LIMITED` inside
  MIT's own warranty clause, firing only in upper case. **Every probe token and every licence token this pass
  is word-boundary anchored and case-sensitive where the register allows it.**
- 🔴 **`probe_log_self_contamination` (media pass 126):** this KB's own published honest zeros become the
  successor's false positives. **Probe-record lines are excluded from the probe predicate this pass.**
- 🔴 **Sunday-trading vocabulary is expected to be LEGAL-REGISTER, not code-register**, so a GitHub census is
  expected to measure near-zero regardless of how rich the law is. A zero on GitHub is **not** evidence that
  the plane is unregulated, and will not be written as one.

## §2.1 The six inherited predictions, restated verbatim for adjudication at close

| # | Prediction (as sealed by pass 62) |
|---|---|
| **63-P1** | MIT's normalised value will **again** be `fe2a9817987f` / 1020 B / 162 words, measured by **RUNNING** `compose/pass57_mitnorm.py`, and at least one file will deviate for a reason traceable to the COPYRIGHT LINE rather than the grant |
| **63-P2** | `trading hours` on GitHub will be **dominated by securities market-session code**, and the quoted/unquoted phrase gate will diverge by **more than 2×** |
| **63-P3** | The plane will be **statutorily rich and code-poor**: **fewer than 5** repositories implementing any national shop-opening-hours rule, while **at least 3 regions** have binding law |
| **63-P4** | Stated as an AXIS, quantifier deliberately left out: the regions will divide on **WHO SETS THE HOURS** — at least one region sets them **sub-nationally**, at least one **nationally** |
| **63-P5** | `62-L1` will pay again: at least one pass-64 candidate plane will be rejected on the **pass-heading index** after its free-text probes looked clean, or vice versa |
| **63-P6** | `62-L2` will be **tested, not assumed**: a `NOASSERTION` above **1,000★** will prove CORRECT at least as often as one below 100★ proves a mere mis-format |

**Declared in advance: at least two of these six are expected to lose.** Naming the line expected to lose does
not localise the loss — that is now a property of the method, reproduced three times in `media`. The line this
pass most expects to lose is **`63-P6`**, because it depends on finding a high-star `NOASSERTION` at all on a
plane predicted to be code-poor, and a prediction that cannot find its own subject is not confirmed, it is void.
