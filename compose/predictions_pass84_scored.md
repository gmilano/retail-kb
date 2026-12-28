---
industry: retail
region: Global
updated: 2026-12-28
---

# Scorecard — Pass 84 (2026-12-28)

> Scores `compose/predictions_pass84.md`, which was committed in its own commit (`0e94617`) and **pushed to
> `origin/main` before the first research search of this pass** — verified: `git ls-remote origin main`
> returned `0e94617900b36cd22ef5a5c7742fca0625e04f76`, equal to local `HEAD`, before any search ran. The
> seal is never annotated; this file is the only place outcomes are recorded, and it is committed
> **separately, after** the measurements.
>
> **Every slot is scored against the falsifier as written, not against a reading chosen afterwards.**

| Slot | Bar as sealed | Measured | Verdict |
|---|---|---|---|
| **`84-P1`** | carbon's declared gated surface differs between `HEAD` and its **most recent release tag** by ≥ 1 file | **`crbnos/carbon` publishes 0 tags.** The second ref does not exist | ⚪ **NOT RUN** (by the seal's own declared fallback) |
| **`84-P2`** | the governance-role filter removes **exactly 4** of carbon's 738 marked paths, leaving **734** | removed **5**, left **733** | 🔴 **REFUTED** |
| **`84-P3`** | **≥ 8** of the 26 declared-but-unmarked files are non-source | **20 of 26** | 🟢 **HIT** at 2.5× |
| **`84-P4`** | `rotation.json` on `origin/<this session's branch>` reads `last_industry: retail` **and** the commit is ≥ 1 ahead of `origin/main` | reads **`retail`**; **1 ahead, 0 behind** | 🟢 **HIT** |
| **`84-P5`** | **≥ 3** of 4 regions yield no new 2026-dated placeable finding | **3 of 4** (EMEA, APAC, LATAM) | 🟢 **HIT**, exactly at the bar |
| **`84-P6`** | `HarshDubey23/SELLABLE` ships **≥ 1** file matching the declared test conventions | **114 test files** of 643 | 🟢 **HIT** |

**4 HIT · 1 REFUTED · 1 NOT RUN.** **The REFUTED and the NOT RUN both produced more than their bars would
have**, and that is now true of six consecutive refutations in this KB.

## `84-P1` — NOT RUN, and the slot's value is entirely in why

**[unit = files; denominator = the tree of `crbnos/carbon` at two refs. Only one ref exists.]**

The bar, transcribed verbatim from pass 83 §13, asked for the surface at `HEAD` **and at the most recent
release tag**. The seal declared the ref-resolution chain in advance and declared this outcome in advance:
*"if neither names a tag, `84-P1` scores NOT RUN and the reason is published; it is not re-specified onto
some other ref."*

| Channel | Result |
|---|---|
| `gh api repos/crbnos/carbon/releases` | **HTTP 403** — *"GitHub access to this repository is not enabled for this session."* Expected (`187-D3`, `82-D3`); **tried first on purpose so the expectation was measured, not assumed.** Now confirmed on a third industry |
| `git ls-remote --tags https://github.com/crbnos/carbon` | **OK, 0 tags** |

**The zero is a measurement, not a failure**, and the positive control proving that ran in the same command:

| Platform | Tags |
|---|---|
| `medusajs/medusa` | **14,949** |
| `twentyhq/twenty` | **748** |
| `pimcore/pimcore` | **364** |
| `vendurehq/vendure` | **299** |
| 🔴 **`crbnos/carbon`** | **0** |

🔑 **The finding is larger than the question.** This KB has published **672, 88, 760, 738 and 26** about
carbon's Enterprise surface across two passes. **Every one of those figures describes a branch that moves
with no version number, because the platform issues none.** A client's legal review approves a boundary
that can change overnight without any identifier changing. => `Pattern P84-1`.

⚠️ **A substitute measurement was run and is reported as a substitute, not as this slot.** Carbon at `HEAD`
today against pass 83's committed `HEAD` snapshot: **760 vs 760, 0 added, 0 removed, 13,874 paths both
times**, from a tarball byte-identical at **42,951,466 B**, with the tree file's md5 equal to pass 83's
(`7f259cf4…`), computed by a **differently-written instrument** (`surface.py` computes both declared
surfaces; pass 83 computed one and composed the other). **Pass 83's headline reproduces exactly.**

🔴 **It is NOT promoted to a HIT.** It answers a different question — *does the branch move between two
dates* — and `Pattern P83-5` exists because this KB has already paid for a bar measuring something other
than what it said.

## `84-P2` — REFUTED, with errors pointing in opposite directions

**[unit = files; denominator = the 738 paths of `p83-gated-surface/trees/carbon.spdx_hits`, a committed
file frozen last pass, read as a path list with no bodies]**

Bar: removes **exactly 4**, leaving **734**. **Measured: removed 5, left 733. REFUTED.**

**Error one — pass 83's prose was wrong about its own four.** Recomputed by `comm`, the four
`marked_not_declared` files are:

```
.claude/rules/coding-conventions.md          <-- a coding-conventions DOC, not a CI check
ci/checks/src/conformance/licensing/spdx-license-header.ts
ci/checks/src/license-headers.ts
ci/checks/src/sources/license-files.test.ts
```

Pass 83 recorded all four as *"the CI checks that ENFORCE the marker"*. **Three are. The fourth is a
markdown rules file**, and the role filter correctly left it alone — a doc is not a grant, a notice or a
workflow. (`84-D4`, inherited.)

**Error two — the filter removed two files it had no business touching.**
`packages/ee/src/workflows/definition/notices.ts` and `notices.test.ts` are **ERP workflow source about
business notices**, caught by the pattern `(^|/)notice[^/]*$` written for the legal `NOTICE` file.

🔑 **`NOTICE` is a homograph inside the LICENCE-FILENAME vocabulary** — the vocabulary every grant probe in
this KB is built from. Prior homographs (`retail` pass 77, `checkout` and `inventory` pass 76) were all in
the *industry* vocabulary. **A 15-spelling grant probe is a list of ordinary English nouns, and three of
the four stems are also ordinary words in an ERP tree.** => `Pattern P84-5`, `84-D2`.

🔴 **Scored REFUTED and not re-scored.** The bar named a number; the number is different; **and the slot was
sealed knowing it could embarrass this pass** — the seal said so in writing, naming
`.claude/rules/coding-conventions.md` as visible and untested. It did embarrass it, in a direction the seal
did not anticipate.

## `84-P3` — HIT at 2.5×, and the content is worth more than the ratio

**[unit = files; denominator = the 26 paths in carbon's 760-file declared union and absent from its 738
marked files, **recomputed by `comm` this pass** rather than taken from pass 83's summary line]**

**20 of 26 non-source**, against a bar of 8. The six-class scheme was declared in `classify26.py` at seal
time and not adjusted afterwards.

| Class | Count |
|---|---|
| doc | **17** — **13 of them `AGENTS.md`** |
| manifest | 2 |
| other | 1 — 🔴 **`packages/ee/LICENSE` itself** |
| source | 6 — four of them `.generated.ts` |

🔑 **The nomination's stated reason was right and under-stated.** It predicted *"manifests and `AGENTS.md`
are what gets copied into a proposal."* **Thirteen `AGENTS.md` files — the root one plus twelve per-module
— sit inside a commercial gated surface with no marker.** Those are the files an agent reads to learn the
repository and a consultant copies to show they understand it.

🔴 **And the second grant file is inside the surface it defines, unmarked** — `83-D1` from the other
direction: last pass a marker counted its own grant; this pass the grant sits in the surface and the
marker misses it.

## `84-P4` — HIT, and it is the same work `83-P6` scored REFUTED

**[unit = one field of one file, BY REF: `gmilano/globant-kb:rotation.json` at
`origin/claude/ecstatic-mccarthy-oehtxy`, re-read with `git fetch` AFTER this pass's push — never from the
local working tree]**

| Clause | Measured | |
|---|---|---|
| `last_industry` on `origin/<this session's branch>` | **`retail`** (`next` 6, `last_updated` 2026-12-28, retail noise 455) | 🟢 |
| commit ≥ 1 ahead of `origin/main` | **1 ahead, 0 behind** (`cf390af`) | 🟢 |

**For contrast, `origin/main` still reads `next: 5`, `last_industry: media`, `last_updated: 2026-12-27`** —
precisely what `83-P6` measured and was REFUTED by.

🔑 **The work is identical; only the bar changed.** Last pass sealed the condition on `origin/main`, which
this session cannot write, so no amount of correct work could satisfy it. This pass inherited the
corrected form from `predictions_pass83_scored.md` §`83-P6` and it **HIT on both clauses**. => `Pattern
P83-6` validated: *never seal a bar whose success condition lies outside your write scope* — and a
correction written into a scorecard **does** reach the next pass.

⚠️ **The standing caveat is unchanged and is not a defect of this pass:** `main` advances by a merge
performed outside the session. **That is now measured rather than assumed** — `origin/main` contains prior
rotation commits from earlier sessions' `claude/*` branches.

## `84-P5` — HIT at exactly its bar, against a bar raised for the third consecutive pass

**[unit = regions; denominator = the 4 mandated regions. Every entity and numeral the sweep named was
tested for prior occurrence across all eight content files — `novelty.tsv`, generated, with a positive and
a negative control]**

**3 of 4 nil** (EMEA, APAC, LATAM), against a bar of **3**. Pass 82 measured 3 of 4 against 1; pass 83, 3
of 4 against 2. **Raising the bar each pass is what makes saturation visible instead of letting a standing
nil keep scoring as a win** — and this is the pass where it finally bites, because the bar is now equal to
the result.

**30 of 32 tokens were already held — 93.8 % saturation.** Two were new:

- **`6.43 billion`** (Mordor, America AI Retail Market 2026) — 🔴 **`www.mordorintelligence.com` returns
  `ENOTFOUND`**, so **single-sourced and unverified** (`84-G4`), and **contradicted at $5.90 bn / 39.4 %**
  by a low-authority second source. **Both published, neither adopted.** This is the **second consecutive
  pass** whose only new market figure came from a host that does not resolve (`83-G6` was McKinsey).
- **a named individual at a payments company** — **not published as a finding.** A person's name is not a
  placeable market fact, and counting it would have turned LATAM from nil into a false positive.

🔴 **The slot was nearly scored on a broken probe.** `84-D1`: the first run of `novelty_probe.sh` reported
**32 of 32 NEW**, which would have made this slot REFUTED and published the best web-sweep result in this
KB's history. **All eight denominator files were missing** (`KB=../..` resolves to `compose/`) and
`grep`'s stderr was swallowed. **Caught by the data, not by the fourteen controls** — `Rewiring retail in
Europe` is a phrase pass 83 published itself. => `Pattern P84-6`.

## `84-P6` — HIT, and `73-G8` closes after eleven passes

**[unit = files; denominator = the 643-file / 732-path tarball of `HarshDubey23/SELLABLE` at `HEAD`,
HTTP 200, directory entries excluded]**

**114 test files**, against a bar of ≥ 1. Pass 83 recommended this repository from its **description**;
the recommendation survives contact with its tree.

`A28-2001/larkhaven-agent-go-live-gate` independently ships **53 test files of 192**, plus `PREREG.md`,
`SPEC.md` and `DEVIATIONS.md` — a pre-registered acceptance bar and a deviations log, which is this KB's
own discipline found in an outside repository for the first time.

🥇 **And the benchmark both sit on, `sierra-research/tau2-bench` (MIT, 1,072 B, 6/6 clauses, 2,703★, 0
prior occurrences), was found in the appended paragraph of a licence file** — not by any of the eight
mandated searches, and not by eleven passes of asking. => `Pattern P84-3`.

---

## Defects, and which were printed by a control

| id | Defect | Printed by |
|---|---|---|
| **`84-D1`** | `novelty_probe.sh` ran with a denominator of **zero existing files** and reported **32/32 tokens NEW** | 🔴 **the data** — not the controls |
| **`84-D2`** | the governance filter removed `notices.ts` / `notices.test.ts`, ERP source caught by the legal `NOTICE` stem | 🔴 the data (via `84-P2`'s count) |
| **`84-D3`** | the LATAM repo sweep used **4-term AND queries**, returning `total_count=0` over a field of 523 | 🟢 **a control**, in the same command |
| **`84-D4`** | pass 83's prose called all four `marked_not_declared` files *"the CI checks"*; one is a doc | 🟢 the `comm` recomputation |
| **`84-D5`** | the publication gate over-reached **three times** — 410 legitimate headers, 11 rows discussing placeholders, 33 cells reading `n/a` / `NA` / `?`. 🔴 **`NA` is NORTH AMERICA, a finding this KB had already published** | 🟢 the corpus it was gating |

🔴 **`168-R1` did not hold this pass.** Pass 83 had every defect printed by a control; **two of this pass's
five were found by the data**, and both are the shape `83-D1` taught — *a zero that only a control can
distinguish from a failure*. **The pass that paid nomination (1) to fix `83-D1` reproduced it twice in its
own instruments.** Fixture controls prove the matcher; **only a control run against the real corpus proves
the corpus was read**, and that distinction is now `Pattern P84-6`.

**Final: 4 HIT · 1 REFUTED · 1 NOT RUN.**
