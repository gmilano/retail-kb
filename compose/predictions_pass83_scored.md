---
industry: retail
region: Global
updated: 2026-12-28
---

# Scorecard — Pass 83 (2026-12-28)

> Scores `compose/predictions_pass83.md`, which was committed in its own commit (`b84975f`) and **pushed to
> `origin/main` before the first research search of this pass** (verified: `git ls-remote origin main`
> returned `b84975f…` equal to local `HEAD` before any search ran). The seal is never annotated; this file
> is the only place outcomes are recorded. **Every slot is scored against the falsifier as written, not
> against a reading chosen afterwards** — which this pass pays for twice, in `83-P2` and `83-P3`.

| Slot | Bar as sealed | Measured | Verdict |
|---|---|---|---|
| **`83-P1`** | **≥ 40** files in `crbnos/carbon` whose basename contains `.ee.` *(transcribed verbatim from pass 82 §15)* | **88** | 🟢 **HIT** |
| **`83-P2`** | `twenty`'s two marker counts differ by **more than 10×**; undefined ratio ⇒ REFUTED | **0** and **1,009** — ratio undefined | 🔴 **REFUTED** |
| **`83-P3`** | `pimcore`'s licence files state **no numeric value** for the Threshold | **€5 million**, `LICENSE.md:37` | 🔴 **REFUTED** |
| **`83-P4`** | **≥ 1** of the four "no grant file" slugs does not resolve to a repository | **1** (`deforestation/land-use`, HTTP 404) | 🟢 **HIT** |
| **`83-P5`** | **≥ 2** of 4 regions yield no NEW 2026-dated placeable finding | **3 of 4** | 🟢 **HIT** |
| **`83-P6`** | `globant-kb:rotation.json` reads `last_industry: retail` after this pass's push | ⏳ **NOT YET MEASURED** — the push has not happened at the time this row is written | ⏳ **PENDING** |

**3 HIT · 2 REFUTED · 1 PENDING.** Both refutations produced results worth more than the bars.

⚠️ **`83-P6` is left PENDING ON PURPOSE, and that is the point of the slot.** Pass 82 printed a ✅ beside
*"`gmilano/globant-kb:rotation.json` is advanced by this pass"* **in the same commit that published the
claim**, before the field had moved — and the field still read `media` when pass 83 opened it. **Writing
the verdict before the measurement is the exact defect `83-P6` exists to catch**, so this row stays
`PENDING` until the bytes are re-read from `origin/main` **after** the push. The outcome is recorded in
§`83-P6` at the foot of this file, in a **separate commit**, or it is not recorded at all.

## `83-P1` — HIT at 2.2×, and the HIT is the least useful thing in it

**[unit = files; denominator = the tree of `crbnos/carbon` at `HEAD`, 12,776 files of 13,874 paths,
enumerated from a 42,951,466 B tarball at HTTP 200]**

**88 files**, against a bar of 40. The bar was transcribed verbatim from pass 82 §15 and so could not be
moved; it was met, and it measured **one of the two surfaces its own quoted clause declares**.

`carbon`'s `LICENSE` clause 2 defines Enterprise files as **(a)** every file under `packages/ee/` **and
(b)** every basename containing `.ee.`. Surface (a) is **672 files**. The deduped union is **760**. **The
sealed probe under-measured the gated surface by 8.6×, from a clause pass 82 had already quoted in full.**

🔑 **Scored HIT, with the under-measurement recorded in the same breath.** Seal discipline protects against
*moving* a bar. It does nothing about *mis-specifying* one, and this is the cleanest instance this KB has
produced: a bar sealed a pass in advance, transcribed verbatim, met at 2.2×, and measuring the wrong half
of the sentence it came from. => `Pattern P83-5`.

## `83-P2` — REFUTED by the strongest possible version of its own claim

**[unit = files; denominator = the single tree of `twentyhq/twenty` at `HEAD`, 53,146 files of 64,733
paths — both counts over the SAME tree, so no stratum effect (`P78-5`)]**

Marker A (basename `.ee.`): **0**. Marker B (content `@license Enterprise`): **1,009** source files. The
ratio is undefined, and the slot's own falsifier reads *"a ratio is undefined — either count zero — scores
REFUTED, not NOT RUN."* **REFUTED, as instructed.**

🔑 **The finding the bar was written to capture arrived in its limiting form and the bar rejected it.** The
two detectors are **perfectly disjoint** — each platform carries one marker and **literally zero** of the
other — so a scanner built on either alone returns a **clean zero** on the other platform, which is
indistinguishable from "no carve-out." The zero case was written into the falsifier to stop a *broken*
measurement scoring as a win; it caught a measurement that succeeded completely. => `Pattern P83-1`.

**Not re-scored as a HIT.** The falsifier fired on its letter and the letter is what this KB scores.

## `83-P3` — REFUTED, and `82-G1` closes with it

**[unit = numeric values; denominator = every licence-bearing file in `pimcore/pimcore`'s 3,293-path tree,
**enumerated** from the tarball rather than probed at a spelling list — the enumeration returns exactly
**one** file, `LICENSE.md`, so the search is provably complete]**

The bar said no number exists. **The number is `€5 million (€5M)`, at `LICENSE.md:37`**, in the first
sentence the word *Threshold* appears in — group-aggregated across subsidiaries, affiliates and company
groups, self-certified, subject to audit, with fees chargeable *"retroactively from the date on which
Customer exceeded the Threshold"* and, at `:41`, *"legal recourse is excluded"* as to whether it was
exceeded.

🔴 **Pass 82 published this Threshold as *"named and never valued"* and the value was in the file it read.**
This pass's slot inherited that reading and sealed it, so the refutation lands on **both** passes.
=> `Pattern P83-4`: *"named but never valued" is a claim about your reading, not about the document.*
**The client-facing consequence is larger than the slot:** `pimcore` moves from *"agree a Threshold in
writing"* to **"assume paid"** in every region.

## `83-P4` — HIT, with the credit going to pass 82 for declaring the suspicion

**[unit = slugs; denominator = the four slugs of `p82-census-carveout/noassert_probe.tsv` BY REF]**

**`deforestation/land-use` returns HTTP 404 at `codeload.github.com/.../tar.gz/HEAD`: it is not a
repository.** The other three resolve (7, 80 and 3 paths). **1 of 4; the bar asked for 1. HIT.**

`82-D5` is confirmed on the bytes — a slug-shaped string extracted by a regex over prose was carried into a
published table and given a licence verdict. **Pass 82 declared that suspicion and recorded that its bar
held at 3 without it**, which is why this is a correction and not a retraction.

⚠️ **`83-D4`, a defect in THIS pass's seal.** §4 of `predictions_pass83.md` names the population as the two
`awesome-agentic-commerce` lists *"and the two further slugs `82-P2` resolved"* — but pass 82's four
no-grant slugs are a **different, disjoint** set. The seal described a population it had not opened.
**All six slugs were probed** and the slot is scored on the four from `noassert_probe.tsv`; both awesome
lists resolve (7 and 39 paths), so their "no grant at 10 spellings" verdicts stand. This is `72-D4` — a
population recorded as a cardinality — **in a new costume, inside the file written to prevent it.**

## `83-P5` — HIT at 3 of 4, against a bar deliberately raised above pass 82's result

**[unit = regions; denominator = the 4 mandated regions; every entity and numeral the sweep named was
tested for prior occurrence across the 8 content files, counts in `intel/trends.md` pass 83 §10]**

**North America, APAC and LATAM yielded nothing absent from this KB. EMEA yielded one** — McKinsey's
*Rewiring retail in Europe* and its **1–2 % / 2–4 %** function-level EBITDA deltas, both at 0 prior
occurrences. **3 of 4; the bar asked for 2. HIT.**

⚠️ **The one new figure is not verified at its source.** `www.mckinsey.com` returns **`ENOTFOUND`** — a DNS
failure, not a 403 — so it is published as **single-sourced and unverified** (`83-G6`) everywhere it
appears. **Pass 82 measured 3 of 4 against a bar of 1; this pass measured 3 of 4 against a bar of 2. The
sweep is saturating, and raising the bar each pass is what makes that visible** rather than letting a
standing nil return keep scoring as a win.
