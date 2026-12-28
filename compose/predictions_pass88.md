---
industry: retail
region: Global
updated: 2026-12-28
---

# Sealed predictions — Pass 88 (2026-12-28)

> **Committed in its own commit and pushed to `origin/main` BEFORE the first research search of this
> pass** (standing obligation §5.1). At seal time `compose/code/p88-multi-family/` contains three files —
> `enumerate88.sh`, `classify7.sh`, `fixture7.sh` — and one derived file, `corpus88.tsv`, produced by
> `find` over **bytes already committed**. **`classify7.sh` has NOT been run over the corpus. No
> `multi88.tsv` exists. No network call of any kind has been made.**
>
> **This file is never annotated.** Outcomes are recorded only in
> `compose/predictions_pass88_scored.md`, in a separate commit, after the measurement.
>
> **Every slot states its UNIT and its DENOMINATOR** (`83-D4`).

## Conventions measured in code from retail's own tree — NOT copied from the `media` handoff

`rotation.json` hands over `media`'s conventions in detail and warns, correctly, that they are not
retail's. Re-measured here before a byte was written, and they agree with pass 87's measured table:

| Convention | retail's value, measured | how |
|---|---|---|
| Language | **English** | reading the eight content files |
| Pass unit | **`pass NN`**, closed at **87** | `git log`, `predictions_pass87_scored.md` |
| Patterns | **`## Pattern P{NN}-{n}`, pass-scoped, NOT a global sequence** | `grep -nE '^## ' compose/patterns.md` → `P87-1..P87-7` |
| Trends | **append at EOF** as `## Added YYYY-MM-DD (pass NN) — …` | pass-87 block at line 19,518 of 19,758 |
| Market | **append at EOF**, `## Opportunities by region — pass NN (date): …`, **four** `###` regions in the order **North America, EMEA, APAC, LATAM**, **no `### Global`**, then `### 🔧 Hygiene of this pass` | `grep -nE '^### '` under the pass-87 block |
| `agents/top.md`, `repos/foundations.md`, `verticals/solutions.md`, `compose/patterns.md` | **append at EOF** | pass-87 text in the last 1 % of each file |
| `agents/trending.md`, `repos/trending.md` | **PREPEND**, `## YYYY-MM-DD (pass NN) — …` at line 14, after frontmatter + intro blockquote | pass-87 heading at line **14** in both |
| Ids | gaps **`NN-Gn`**, defects **`NN-Dn`**, predictions **`NN-Pn`**; **no `NN-Fn` and no `NN-Rn` ids exist in retail** | `grep -rhoE '\b8[0-9]-[GDFPR][0-9]+\b'` → `G`/`D`/`P` non-empty, `F`/`R` **zero** |
| Gates | **retail has NO `Makefile`.** `make gate`/`make accuse`/`make coverage180` are **media's**; invoking them here would be a fabricated control | `ls Makefile` → absent |
| Instruments | `compose/code/pNN-slug/` | 27 such folders, `p63`…`p87` |

🔴 **NOISE SERIES — read the field AND the tree, for the fifth industry running.** `rotation.json` records
`noise_series_by_industry.retail = 225`. The maximum actually published in retail's own files is **#498**
(`grep -rhoE 'Noise series #[0-9]+'`). **The field is 273 ids BELOW the local maximum** — after `gaming`
(322 below), `enterprise` (30 above), `media` (568 below) and retail's own pass 87 (265 below). **Pass 88
publishes from max(225, 498) + 1 = `#499`**, eight ids, `#499`–`#506`, one per content file.

## 🔴 THE DENOMINATOR IN THIS PASS'S OWN INHERITED NOMINATION IS WRONG, AND IT WAS WRONG ON ARRIVAL

Nomination 1 names *"the **376** bodies committed under `compose/code/*/bodies*`, enumerated by `find`
before any count is reported (`Pattern P84-6`)"*. Both halves of that phrase are traps, and `enumerate88.sh`
exists to print the denominator rather than inherit it:

1. **`-path '*bodies*'` is not a directory filter.** It also matches two files *named*
   `fetch_bodies.sh` (`p74-covering-noun`, `p81-extension-census`). Those are instruments. The naive glob
   returns **379**.
2. **376 was true at pass 87's PARENT commit and false in the commit that published it.**
   `git ls-tree -r --name-only 4e6629c | grep -cE '/(bodies|gnu_bodies|bodies_ctl)/'` → **376**.
   The same command at `HEAD` → **377**. Pass 87's own ingest commit (`37b3814`) added
   `p87-spelling45/bodies/woocommerce_woocommerce__license.txt`, **the 377th body**. 🔑 **The nomination
   demanded `Pattern P84-6` and was itself invalidated, in the same commit, by its own pass's write.**

**This pass's denominator is `377`, enumerated by `compose/code/p88-multi-family/enumerate88.sh` at every
run, and it is 377 because the enumeration says so and not because a handoff said 376.** The sealed bar
below is stated as a **count**, exactly as nomination 1 stated it, so the correction moves the *rate*
(3.2 % → 3.18 %) and not the bar.

## 🥇🥇 WHAT THE FIXTURE FOUND BEFORE THE CORPUS WAS EVER CLASSIFIED

`fixture7.sh` asserts **expected answers**, not that the scan ran (`86-D8`, and `87-D2` where pass 87
reproduced it). Run at seal time it **failed twice**, and both failures are findings that no amount of
reading the bodies had produced in 25 passes of licence sweeping:

- 🔴 **`88-D1` — a control of mine was wrong, not the classifier.** The hierarchy control selected its
  AGPL fixture with a **whole-body** `grep` for `AFFERO` and picked `AbianS/posandbox`, which is
  **GPL-3.0** — its **section 13** is headed *"Use with the GNU Affero General Public License"*
  (non-empty lines 552–559 of 35,150 bytes). `classify7` answered `GPL`, correctly, and the **fixture**
  was at fault. Quantified over `gnu_bodies`: **61 bodies name Affero in their first 5 lines (real AGPL)
  and 91 name it only deeper (the GPL-3.0 cross-reference)** — **a whole-body Affero detector mislabels
  91 of 165 bodies**, and the only reason that number exists is that a control failed.
- 🥇 **`88-G1` — the multi-licence declaration lives in a THIRD kind of line that neither channel can
  see.** `esphome/esphome` came back **`MIT`**, single-valued, because its one multi-licensing sentence —
  *"The ESPHome License is made up of two base licenses: MIT and the GNU GENERAL PUBLIC LICENSE."* — is
  **92 characters**, so the `<= 80` title rule rejects it, and it carries **no grant verb**, so `GRANT_RE`
  rejects it too. **classify6's two channels are both structurally blind to a COMPOSITION statement**,
  and a composition statement is long *because* it names two licences. `classify7` adds a third channel
  with **no length filter**. 🔑 **87-G1 said "no widening of any window fixes this." It was right for a
  reason it had not identified: the sentence is not a title and not a grant.**
- 🔴 **And the fix to that fix had its own trap, caught by the same fixture.** With the composition
  channel in, every real AGPL body returned **`MULTI:AGPL+GPL`** — because the AGPL-3.0 **preamble** says
  *"our General Public Licen**s**es"* three times (non-empty lines 12, 16, 21 of
  `AiSophical/FairCancel`). **The plural is the FSF's name for its own family of licences and is never a
  second grant.** `classify7` credits GPL only for a **singular** naming, and additionally suppresses GPL
  when the title channel names Affero or Lesser. **Five of five controls now pass; the corpus is still
  unclassified.**

## The slots

### `88-P1` — the `MULTI` family, sealed with nomination 1's bar verbatim

- **[unit = licence bodies; denominator = **377**, enumerated by `enumerate88.sh` before any rate is
  printed; instrument = `classify7.sh`; **zero network**]**
- 🔑 **Bar:** *"at least **12** bodies declare two or more distinct licence families across their title,
  grant and composition lines"* — nomination 1's count, unchanged.
- **Falsifier: 11 or fewer.** Then multi-licensing is a handful of special cases, `MULTI` is
  over-engineering, and the three known bodies should simply be hand-annotated.
- **Why it can lose:** the 3 known bodies were surfaced **incidentally**, as disagreements between two
  single-valued classifiers. A direct search should find strictly more — **but** the composition channel
  is new and untuned, and if the multi-licensed population is genuinely tiny, a corpus of 377 mostly-GNU
  full texts will not yield 12. **The 165 `gnu_bodies` are full licence texts, and a full text names
  exactly one licence.**

### `88-P2` — does the third channel actually reach the bodies nobody could classify?

- **[unit = licence bodies; denominator = the same 377; both `classify6.sh` and `classify7.sh` run over
  the identical enumerated list, diffed per body]**
- **Bar: at least **4** bodies move from `UNKNOWN` under `classify6` to a named family or `MULTI` under
  `classify7`.** **Falsifier: 3 or fewer.**
- **Why it can lose:** `classify7`'s zero-family fallback is `classify6`'s, byte for byte, so an
  `UNKNOWN` can only resolve if a **composition line** names a family. Nomination 1 warned the
  multi-licensed population may hide in the `UNKNOWN` residue; **this slot is the test of that warning,
  and the honest prior is that composition statements are rare.**

### `88-P3` — 🔴 nomination 2 may be the WRONG REPAIR, and this slot is sealed to say so before it is run

- **[unit = disagreement rows; denominator = the **137** rows of
  `compose/code/p87-tsv-repair/family_diff2.tsv` (138 lines less a header), across **20** distinct source
  TSVs; classification by reading the HEADER and the producing script of each source TSV]**
- **Bar: at least **60 of 137 (43.8 %)** disagreements sit in a column that records a THIRD-PARTY
  assertion — the GitHub API `license` field — rather than this KB's own classifier output.**
  **Falsifier: 59 or fewer.**
- 🔑 **Why this matters more than the repair.** `code/p73-ellipsis-class/branches.tsv` contributes **43 of
  the 137** and its columns are `slug,branch,stars,pushed,license` — **`search/repositories` output**. A
  cell reading `NOASSERTION` there is a **true record of what the API answered**. Overwriting it with
  `MIT` does not repair a false value; it **destroys a correct one** and silently converts a provenance
  record into a classifier output. **45 of the 137 recorded values are `NOASSERTION` and 4 are the string
  `LICENSE`** — a filename, `87-D1` leaking into the repair instrument itself.
- **If the bar is met, the repair is additive — a `family_read` column beside the recorded one — and
  nomination 2 as written ("rewrite the TSVs") is retired as harmful.** If it is not met, the TSVs are
  mostly this KB's own output and the straight write-back is correct. **Either answer is actionable;
  that is the point of sealing it.**

### `88-P4` — the copyright-year staleness detector, and its unmeasured false-positive rate

- **[unit = repository slugs; denominator = the first **12** slugs appearing in `repos/foundations.md`
  tables whose `LICENSE` **and** `README.md` both return HTTP 200 on `raw.githubusercontent.com`;
  reachability is a precondition, counted and reported]**
- **Bar: at least **2** of the 12 show a latest copyright year in `LICENSE` strictly OLDER than the latest
  copyright year in `README.md`.** **Falsifier: 1 or 0.**
- **Declared NOT RUN condition (`67-R4`):** if fewer than 12 slugs return 200 on both files, the slot is
  scored **NOT RUN** at the reached denominator rather than rescaled. **`snowplow/snowplow` is the one
  known positive (`87-G2`) and is excluded from the 12**, so the slot measures the *rate in the
  population* and not the known case.
- **Why it can lose:** one positive found by reading one repository is a sample of one. **Pass 87's own
  unusable-token list includes "a prior of 1/1 as a rate."**

### `88-P5` — a SIXTH consecutive saturation, sealed so that the falsifier is the good news

- **[unit = verified novel tokens; denominator = the four mandated regional queries, run **once**, as
  nomination 4 asks — a currency control, not research]**
- **Bar: **0** tokens from the four regional queries survive verification**, where verification means a
  GitHub repository whose licence this KB reads, **or** a named market player carrying a dated primary
  source that resolves. **Falsifier: 1 or more survives.**
- **Why it is sealed this way:** five consecutive saturations (`87-P5` and four before it). **A slot whose
  falsifier is "the channel produced something" costs this KB nothing to lose and tells it to stop
  demoting the channel.** If it HITs, the queries are a currency control for good.

### `88-P6` — nomination 5, generalised from the instance to the class

- **[unit = recommendation rows; denominator = every repository row in `repos/foundations.md` whose
  licence cell names a licence, re-read against the committed corpus and the grant files this KB already
  holds]**
- **Bar: at least **2** rows BESIDES `snowplow/dbt-snowplow-utils` are non-commercial or
  source-available while the surrounding prose recommends them.** **Falsifier: 1 or 0.**
- 🔑 **Why the instance is not the fix.** Pass 86 measured `dbt-snowplow-utils`, pass 87 confirmed the
  superproject cannot save it, and **no pass has edited the recommendation** — three passes of narrative
  over one row. **If the class is bigger than the row, editing the row is the same mistake a fourth
  time.** `repos/foundations.md` already carries `OSL-3.0` and `AGPL-3.0` rows flagged in prose as traps;
  the bar asks whether any are *recommended* rather than *flagged*.

## What this pass commits to doing regardless of any outcome

- **Repair `repos/foundations.md`'s `snowplow/dbt-snowplow-utils` recommendation** (nomination 5) —
  **an edit to the file, not a sentence about the file**, whatever `88-P6` returns.
- **Act on `88-P3`'s answer in the TSVs themselves**, additively or by write-back as the measurement
  directs. **Pass 87 published the diff and rewrote nothing; that is the debt.**
- **Run the four mandated regional queries once**, and **write down what each region returned, including
  nothing** — an informed gap is information; silence is indistinguishable from coverage.
- **Report `gmilano/retail-kb`'s missing licence file for a twenty-fifth pass** (nomination 6), which
  remains the owner's decision and not this pass's to take.
