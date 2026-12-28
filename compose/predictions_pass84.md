---
industry: retail
region: Global
updated: 2026-12-28
---

# Sealed predictions — Pass 84 (2026-12-28)

> **Committed in its own commit and pushed to `origin/main` BEFORE the first research search of this
> pass** (standing obligation §5.1). Nothing in `compose/code/p84-two-ref/` has been run against
> `crbnos/carbon`, `HarshDubey23/SELLABLE` or any other remote tree at seal time; the only bytes in that
> folder are the scripts, the inherited control fixtures and the new governance fixtures.
>
> **This file is never annotated.** Outcomes are recorded only in `compose/predictions_pass84_scored.md`,
> in a separate commit, after the measurement. Pass 82 printed a ✅ in the same commit that published the
> claim and `83-P6` was written to catch exactly that; it did.
>
> **Every slot below states its UNIT and its DENOMINATOR** (`83-D4`: a population recorded as a
> cardinality is this KB's most-reproduced seal defect — `72-D4` in a new costume three passes running).

## `84-P1` — the inherited 🥇🥇 bar, transcribed VERBATIM from pass 83 §13

**[unit = files; denominator = the tree of `crbnos/carbon` at two refs — the ref `HEAD` resolves to, and
its most recent release tag — each enumerated from a `codeload.github.com` tarball]**

> *"the declared gated surface of `crbnos/carbon` — `packages/ee/**` ∪ basename `.ee.` — differs between
> those two refs by **at least 1 file**."*

**Falsifier: the two refs give byte-identical path sets.**

- **Probe set, declared now (`67-R4`):** two tarballs → `tar -tzf` → strip the tarball root → `surface.py`
  computes **both** declared surfaces and their union → `comm` over sorted lists. **The in-file markers
  are NOT used**; pass 83 §3 is what happens when a marker is read as a population.
- **Ref resolution, with its fallback chain declared BEFORE the bytes** (`resolve_ref.sh`):
  1. `gh api repos/{slug}/releases` — **expected HTTP 403** (`187-D3` / `82-D3`, measured on two
     industries). Tried first anyway, so the expectation is itself measured rather than assumed.
  2. `git ls-remote --tags https://github.com/crbnos/carbon` — the channel this slot expects to answer.
  3. **If neither names a tag, `84-P1` scores NOT RUN** and the reason is published. It is **not**
     re-specified onto some other ref: `Pattern P83-5` is that a mis-specified bar is worse than a
     missing one, and this slot is the one that pattern was written about.
- **"Most recent" is defined as the last tag in `sort -V`**, `^{}` peels stripped, duplicates removed.
  Version sort and not commit date, because `ls-remote` reports no dates and inventing an ordering the
  channel cannot support is `83-D4`.
- ✅ **THE BYTES THAT DECIDE IT DO NOT YET EXIST IN THIS KB.** No release-tag tarball has ever been
  fetched by any pass. Pass 83 counted 760 files at `HEAD` alone, and pass 82 §5 had already found a
  carve-out present on `develop` and absent from `master` in another platform.

**Why this bar and not a prettier one:** it is the only standing retail nomination whose deciding bytes
are absent, cheap, and on a channel measured at HTTP 200 eleven times last pass.

## `84-P2` — nomination (1) PAID, and the fix measured against a number, not a fixture

**[unit = files; denominator = the **738** paths of `compose/code/p83-gated-surface/trees/carbon.spdx_hits`
— a committed file, frozen last pass, read as a path list with no bodies]**

`83-D1`: a content marker counts its own grant and its own CI check. Pass 83's eight controls could not
catch it because **every fixture was source code**. Controls 9–14 of this pass put a `LICENSE`, a
`.github/workflows/check-license.yml` and a `scripts/verify-license.ts` into the fixture corpus. That is
the cheap half.

**The bar, sealed:** applying `role_marker.sh`'s **governance-role filter** to those 738 marked paths
removes **exactly 4** files — the `marked_not_declared` count pass 83 attributed to *"the CI checks that
ENFORCE the marker"* — leaving **exactly 734**.

**Falsifier: any other number.** Removing 0 means the filter does nothing; removing 5 or more means pass
83's 738 carried governance bytes it never named, and the published figure is overstated by more than the
4 it admitted to.

- The filter is a **path predicate** (grant basenames, `.github/**`, licence-named scripts and configs),
  never a tighter string: `Pattern P82-8` — *a guard rail on a defect of ROLE cannot be a count of a
  STRING*.
- 🔴 **This slot can embarrass this pass and is sealed anyway.** `carbon.spdx_hits` line 1 is
  `.claude/rules/coding-conventions.md`. That is already visible, it is not source, and whether the
  declared filter catches it is **not** decided by looking at it — the filter has not been run.

## `84-P3` — nomination (2), `83-G3`: what the unmarked files in a gated surface actually EXPOSE

**[unit = files; denominator = the **26** paths that are in `crbnos__carbon.gated_union` (760) and absent
from `carbon.spdx_hits` (738), both committed last pass, recomputed by `comm` this pass rather than taken
from the summary line]**

**The bar:** **at least 8 of the 26** are **non-source** — manifest, doc, CI, asset or extensionless —
under the six-class role scheme declared in `classify26.py` at seal time.

**Falsifier: 7 or fewer.** Then the unmarked remainder is ordinary code, the nomination's stated reason
(*"manifests and `AGENTS.md` are what gets copied into a proposal"*) is wrong, and the gap closes as a
non-finding.

## `84-P4` — the corrected rotation bar, inherited VERBATIM from `predictions_pass83_scored.md` §`83-P6`

**[unit = one field of one file, BY REF]**

> *"`rotation.json` on `origin/<this session's branch>` reads `last_industry: retail`, and the commit is
> ≥1 ahead of `origin/main`."*

**Falsifier: either clause fails** — the field reads anything else, or the commit is not ahead of `main`.

🔴 **`83-P6` was sealed on `origin/main`, which this session cannot write, and was therefore unsatisfiable
as written** (`Pattern P83-6`). The corrected form was written into last pass's scorecard precisely so
this pass would inherit it. **This slot is checkable from inside the session and still catches the real
defect of passes 80–82, which made no rotation commit on any ref at all.**

- Measured with `git fetch` **after** the push, from re-read bytes — never from the local working tree.

## `84-P5` — the regional sweep, against a bar raised for the third consecutive pass

**[unit = regions; denominator = the 4 mandated regions. Every entity and numeral the sweep names is
tested for prior occurrence across the 8 content files before it counts as NEW]**

Pass 82: 3 of 4 nil against a bar of **1**. Pass 83: 3 of 4 nil against a bar of **2**.
**This pass's bar: at least 3 of 4 regions yield NO new 2026-dated placeable finding.**

**Falsifier: 2 or fewer regions come back nil** — the channel is productive after all and three passes of
calling it saturated were wrong.

- Raising the bar each pass is what makes saturation visible, instead of letting a standing nil return
  keep scoring as a win. **A region that returns nothing is written down as returning nothing**
  (`83-P5`): a blank cell and a researched nil look identical, and only one of them is coverage.

## `84-P6` — `73-G8`, eleventh pass, with a candidate instrument at last

**[unit = files; denominator = the tree of `HarshDubey23/SELLABLE` at `HEAD`, enumerated from a codeload
tarball]**

Pass 83 published `SELLABLE` as *"a **conformance** tool, the tier `73-G8` has wanted for ten passes"* on
the strength of its **description**. **The bar: it ships at least 1 file matching the test conventions
declared in `conformance_probe.sh`** (`tests?/`, `__tests__/`, `*_test.*`, `*.test.*`, `*.spec.*`,
`conftest.py`, `pytest.ini`, `jest|vitest|playwright.config.*`).

**Falsifier: zero such files** — it is a demo, the row that recommends it is over-claimed from its own
README, and `73-G8` stays open for a twelfth pass with that stated.

- This KB has published a **10,959★ "foundation" that ships one README** (pass 80) and a **29★
  conformance suite with 979 real tests** (pass 73). **The difference is decidable from a path list
  alone**, with no bodies and no judgement — which is why this slot is cheap enough to be worth a seal.

---

## Standing obligations this seal does not cover

Recorded here so the scorecard cannot claim them as wins:

1. 🔴 **`gmilano/retail-kb` ships no licence file for its own 23,000+ table rows** — inherited,
   nomination (6) of pass 83, and **not sealed as a prediction because an agent choosing a licence on the
   owner's behalf is a legal decision, not a measurement.** What this pass can do is state the question
   precisely enough to be answered in one minute.
2. 🔴 **Re-read every row classified by a published-but-broken instrument** — pass 81 nomination (1),
   **unpaid for a fourth pass**.
3. 🔴 **Brazil's urgency regime of 16 Dec 2026 is single-sourced for a seventh pass** (`83-G5`).
4. **`83-G1`** is what `84-P1` pays. **`83-G2`** (whether a Globant deliverable falls inside `twenty`'s
   §7 exception) is a legal question this KB cannot answer and is not sealed.

**Noise series #442.**
