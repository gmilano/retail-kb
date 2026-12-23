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

## §3 Adjudication of the six inherited predictions — written AFTER the searches

**Score: 4 CONFIRMED (one with a named correction) · 1 REFUTED · 1 VOID.** Full id-by-id evidence is in
`intel/trends.md` → `T63-8`. Summary, with the losses first because they are the informative part:

- ❌ **`63-P5` REFUTED.** No pass-64 candidate was rejected on the pass-heading index after clean free-text
  probes, nor the reverse. **Both gates agreed on every candidate considered.** `62-L1` did not pay this pass.
- ⬜ **`63-P6` VOID — its subject does not exist.** No `NOASSERTION` above 1,000★ appears anywhere in this
  census; every repository over 1,000★ measured here (UCP 3,570★, ACP 1,621★, CloddsBot 3,196★) carries a real
  grant. The directional claim behind `62-L2` is **supported at the two ends that do exist** —
  `visa/trusted-agent-protocol` at **229★ is a genuine restriction**, `jasiecky/niedziela-handlowa` at **0★ is a
  mere mis-format — but the prediction as written cannot be scored.** 🥇 **The envelope named `63-P6` in advance
  as the line most likely to fail and gave precisely this reason.**
- ✅ **`63-P1` CONFIRMED, with a correction that matters more than the confirmation.** `fe2a9817987f`/1020 on
  6 of 7 by **running** the committed instrument. The single deviation decomposed by controlled variant to
  **43 B yearless copyright line + 24 B markdown heading + 34 B blockquote markers, and ZERO bytes in the
  grant.** The prediction named the right dichotomy (*not the grant*) and the **wrong dominant cause**: markdown
  (58 B) beats the copyright line (43 B). **Recorded as confirmed-with-correction, not as a clean hit.**
- ✅✅ **`63-P2` CONFIRMED by 27× the required margin** — 55.8× divergence against a >2× wager, 14 of top 15
  securities. **And it reproduced on the web channel, which the prediction never named.**
- ✅ **`63-P3` CONFIRMED, both clauses** — 0 implementing repositories, 4 regions with binding law.
- ✅ **`63-P4` CONFIRMED as an axis**, both poles populated, quantifier correctly omitted.

🥇 **Laws established this pass**, each measured rather than argued:
`63-R1` strip MARKDOWN before semantics in any licence normaliser · `63-R2` a missing licence file carries **no
prior** (proved internally: `LGPL-3.0-only` and `ISC` in the same census) · `63-R3` open code appears where a
rule is a **volatile enumeration**, not where the prohibition is strong · `63-R4` star-rank is not a quality
filter on a phrase census — it promotes **corpus dumps**.
🥇 **`62-L3` CONFIRMED on first test and quantitatively** (§1): 100 % of the nominated plane's apparent heading
coverage was the nominating pass's own self-planting.

## §4 Sealed, falsifiable predictions for PASS 64

🔴 **Sealed now. Pass 64 must RE-MEASURE every count below rather than inherit it (`3047-R2`). Pass 61's
nomination failed precisely because it was trusted, and this pass's §1 shows why a close-measured probe lies.**

**Plane nominated for pass 64: AGE-RESTRICTED SALES — the retailer's duty to refuse a sale by the buyer's age.**
🔑 **Chosen because it is the structural TWIN of the two planes this KB has now measured: cash acceptance (pass
62) and trading hours (pass 63) both bind the TRANSACTION; age restriction binds the COUNTERPARTY — and it is
the only retail duty where an AI agent transacting on a shopper's behalf creates a legal question that did not
previously exist.** 🔴 **Gated per `62-L1` and measured against the repository as it stood at pass-63 START
(`6fde58d`), per `62-L3` — NOT at close:**

| Probe kind | Token | Files | Hits | Heading matches |
|---|---|---|---|---|
| LABEL | `age verification` | *to be measured by pass 64 against `6fde58d`* | — | — |
| LABEL | `age-restricted` | — | — | — |
| ADJACENT | `proof of age` / `Challenge 25` | — | — | — |
| DE | `Jugendschutzgesetz` | — | — | — |
| ES | `venta de alcohol a menores` | — | — | — |

📌 **The table is deliberately left UNMEASURED.** Pass 62 measured its nomination at its own close and planted a
false heading match doing so; this pass proved that contamination was 100 % of the signal. **The honest move is
to leave the measurement to the pass that can take it against an uncontaminated revision, and to say so.**

| # | Prediction | Falsified by |
|---|---|---|
| **64-P1** | MIT's normalised value will **again** be `fe2a9817987f`/1020 measured by **RUNNING both** `pass57_mitnorm.py` and `pass63_mdnorm.py`, and **the two will DISAGREE on at least one file, with every disagreement attributable to MARKDOWN** | Agreement on all files, or a disagreement not attributable to markdown |
| **64-P2** | 🥇 **`63-R3` tested out of sample:** age-restriction code will be **more plentiful** than trading-hours code (> 13 repositories on its core phrase), because the age rule is a **threshold plus an exemption list** that moves — a volatile enumeration | ≤ 13 repositories, or the plane proving as code-poor as trading hours |
| **64-P3** | 🔑 **Stated as an AXIS, quantifier left out:** the regions will divide on **WHERE THE DUTY LANDS** — at least one region placing it on the **individual seller** (criminal liability for the cashier) and at least one on the **licence holder / corporate entity** | No such divergence in who bears the duty |
| **64-P4** | At least one repository on the plane will carry a licence declared **outside any file named `LICENSE*`** — in `package.json`, `pom.xml`, `build.gradle` or `pyproject.toml` — reproducing this pass's 4-of-9 rate | Every licence on the plane declared in a conventional licence file |
| **64-P5** | 🔴 **`63-R4` tested:** ranking the plane's core phrase by stars will surface **at least one corpus-dump repository** (a movie script, ToS, or docs mirror) in the top 12 | A top-12 free of corpus dumps |
| **64-P6** | **The agent layer will be NON-EMPTY on this plane**, unlike trading hours — at least one repository will wrap an age check in an LLM tool, MCP server or planner | An agent layer as empty as this pass measured |

**Declared in advance: at least two of these six are expected to lose.** The line this pass most expects to lose
is **`64-P2`**, because `63-R3` was derived from a single plane and a law built on one observation usually fails
its first out-of-sample test — **which is exactly why it is worth spending a prediction on.**

## §5 Standing method obligations — status at pass 63 close

1. ✅ **Seal the envelope BEFORE the first search.** Honoured. §0–§2 committed at **04:36:29Z** (`6fde58d`),
   **6,830 B**, `sha256_12 d93b85faddc2`, off-repo copy taken at seal time and **re-verified byte-identical at
   close**. **The pointer was advanced and pushed to `origin/main` (`3090bcd`) before the first search.**
2. ✅ **Re-measure, never repair. RUN the committed instrument.** Honoured: `pass57_mitnorm.py` **run** on 7
   files, and its one deviation **decomposed by controlled variant rather than by reading**. 🥇 **The
   re-measurement produced a new instrument (`pass63_mdnorm.py`) rather than a patch to the old one, and the new
   instrument did NOT relabel everything green — its negative controls still reject an altered grant and an
   empty one.**
3. ✅ **Verify every published URL.** **34 of 34** added repository URLs verified LIVE by `git ls-remote`;
   **3 of 3 invented negative controls DEAD**, two of them plausible spellings of a REAL project
   (`NVIDIA/Retail-Agentic-Commerce`, `nvidia/retail-agentic-commerce` — both dead; the live path is
   `NVIDIA-AI-Blueprints/Retail-Agentic-Commerce`). 🔴 **`curl -sI` on github.com was NOT the channel used** —
   `gh api repos/{slug}` returned **403 on 5 of 5** naming `add_repo` (29th consecutive pass), so existence came
   from `ls-remote` and licences from `raw.githubusercontent.com`. **Declared, not disguised.**
4. ✅ **Read licences from the BYTES on the measured `default_branch`.** 21 artefacts; `default_branch` resolved
   per repository with `git ls-remote --symref`; **4 of 9 in the parser tier declared their licence outside any
   `LICENSE*` file** and were only found by probing package metadata.
5. ✅ **Word-anchor short probes; sense-check every non-zero.** Done, and it paid four times: `"trading hours"`
   (securities), `"sunday trading"` (1 hit, a homonym), `"horario comercial"` (39 hits, 10 of 10 off-plane **and
   7 of 10 in the wrong language**), and 🔴 **inside this pass's own licence detector, where unanchored
   case-insensitive `mit` scored 12 in Apache-2.0 text via `submitted` and `limited` — in LOWER case, refining
   `media` 126's prescription: the word boundary does the work, case-sensitivity does none.**
6. ✅ **All four regions written, gaps DECLARED not filled.** Four `#### Pass 63` blocks, **one at the end of
   each canonical `### <Region>` span, each verified inside its own span by gate `C5` with a negative control
   (`C6`).** **No LATAM-only section.** Gaps declared in all four. 🔴 **And a placement defect in the
   PREDECESSOR was found and is recorded rather than silently repaired: pass 62's LATAM block sits at line
   14852, inside `### Declared gaps` under the pass-58 addendum — NOT inside the `### LATAM` span. It is left
   where it is (append-only history) and reported here.**
7. ✅ **ZERO outward actions.** 31st consecutive pass. 0 issues, 0 PRs, 0 comments. 🔴 **And the case was real
   again: `opening_hours.js` ships `LGPL-3.0-only` with no licence file, so every downstream consumer's scanner
   is silent on a copyleft obligation. NOBODY WATCHED THIS PASS LIVE ⇒ DECLARED AND NOT DONE.**
8. ✅ **Inherited fleet debt DISCHARGED: "seal the AXIS, leave the QUANTIFIER OUT."** `64-P3` is written as an
   axis with no quantifier, and §4's nomination table is deliberately left unmeasured rather than
   self-contaminated.
9. 🔴 **DEBT CARRIED TO PASS 64:** pass 61's debt — re-attributing pass 60's *byte-identical files, different
   verdicts* case — was **NOT addressed this pass** and has now survived **three** passes untouched. **Pass 62
   directed that if pass 63 did not take it, it should be RETIRED as unreproducible. Pass 63 did not take it.
   ⇒ RETIRE IT.** Carrying it a fourth time would be bookkeeping, not research.
10. 🔴 **RESEARCH DEBT, STILL OPEN AND NOW MORE EXPENSIVE: the CJK/SEA phrase gate.** `th`, `vi`, `hi`, `tl`
    unprobed for a **FIFTH** consecutive fleet pass. **This pass paid a measurable price: Japan was recoverable
    only through an English translation, and Thailand and the Philippines returned securities hours and are
    declared EMPTY.** The three jurisdictions that returned nothing are exactly the three the debt covers.
