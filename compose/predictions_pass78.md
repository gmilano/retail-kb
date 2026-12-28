---
industry: retail
region: Global
updated: 2026-12-28
---

# Sealed envelope — Pass 78 (2026-12-28)

> **Sealed BEFORE the first research search of this pass**, in its own commit, per standing obligation §5.1.
> This file is **never annotated**. Outcomes go to a separate `compose/predictions_pass78_scored.md`.
> Pass 77 **did** pre-declare this pass's plane, its probe set and its bar (`intel/trends.md` pass 77 §12),
> and **`78-P1` below is that nomination's bar transcribed verbatim** — it is not re-chosen here, so it
> cannot be moved. Every slot is written under `65-R8` (**the falsifier is the exact logical negation of
> the claim**), under `67-D1` (**ONE claim per slot — no conjunctions**), under `68-D7` (**the denominator
> of a prevalence claim is scoped and stated before the claim is written**), under `69-R0` (**the UNIT is
> printed beside every figure**), under `70-R0` (**a measurement whose denominator is THIS REPOSITORY is
> addressed BY REF**), under `72-D4` (**a population is NAMED, never recorded as a cardinality**), under
> `74-D1` (**no slot whose bar is ALREADY TRUE at seal time**) and under `77-D1` / `Pattern P77-5`
> (**every slot below states explicitly whether the bytes that decide it already exist**).

## §0 Seal metadata

- **Pass:** 78. Previous closed pass: 77 (2026-12-27), scored in `compose/predictions_pass77_scored.md`.
- **Plane:** **PROBE THE SUFFIXED DUAL-LICENCE FAMILY ACROSS THE WHOLE 1,418 AND COUNT HOW MANY PUBLISHED
  ROWS ARE HALVES OF A GRANT.** Nominated by `intel/trends.md` pass 77 §12 as the 🥇🥇 headline debt.
  Pass 77 measured the rate at **2 of 120 = 1.7 %** on the first 120 slugs in byte order and stopped there.

- **🔑 THE PLANE IS THIS REPOSITORY'S OWN CORPUS, SO `70-R0` BINDS EVERY PREVALENCE SLOT BELOW.**
  The denominator is pinned to **`619e921189409d158bbc49d10ab06fb873f1c9f3`** (pass-77 HEAD, recorded here
  before any probe, **verified on the remote by `git ls-remote origin HEAD` at seal time — exit 0 on its
  own line per `181-R1` — and equal to the local HEAD**), and it is **NAMED by its extraction rule, not by
  its size**: the rows of the **already-committed**
  `compose/code/p73-ellipsis-class/norm_final.tsv`, one row per licence body this KB could reach for its
  own published slugs, carrying `slug · branch · path · raw_len · norm_len · fingerprint12 · raw_md5`.

- **🔑 THE INPUT IS PINNED BY BLOB, NOT BY PATH.** `norm_final.tsv` is blob
  **`45a45e7653de9482d6cd2bfafe33de48c50c0179`** — **the exact blob the pass-77 nomination named**, verified
  by `git rev-parse HEAD:compose/code/p73-ellipsis-class/norm_final.tsv` at seal time. It holds **1,418
  rows** [unit = licence bodies]. The nomination's "whole 1,418" is therefore this blob and no other file;
  in particular it is **NOT** `compose/code/p77-fingerprint-republish/norm_final_v2.tsv`, which pass 77
  wrote *beside* it and which pass 77's own nomination 1 flags as the second spine.

- **Channels measured in THIS session at seal time, before any research search:**
  `raw.githubusercontent.com` **200** ✅ · `gh api search/repositories` ✅ ·
  `gh api repos/{slug}` **403** 🔴 (*"GitHub access to this repository is not enabled for this session"* —
  reproduces media `187-D3`) · **`curl -sI` returned `200`, NOT 403** — see `78-P6`, which exists because
  of it.

- **Noise series.** `rotation.json` carries `noise_series_by_industry.retail = 225`. The maximum
  `Noise series #NNN` **actually published in this repository's files** is **#366** (175 occurrences).
  The field is **141 ids BELOW the local maximum**, the same trap `gaming` recorded at 322 below and
  `media` at 568 below. **This pass publishes from `max(225, 366) + 1 = #367`.**

## §1 Slots

### `78-P1` — the transcribed bar (pass 77 §12), genuinely open

**Claim:** **at least 12 of the 1,418 rows carry a suffixed grant file this KB has never published**
[unit = repositories].

- **Denominator:** the 1,418 rows of `compose/code/p73-ellipsis-class/norm_final.tsv` at blob
  `45a45e7653de9482d6cd2bfafe33de48c50c0179`, **BY REF** (`70-R0`).
- **"Never published"** is fixed here, before the probe, as: *a suffixed grant file exists at the row's own
  `branch` whose path is **not** the path already recorded in that row's `path` column.* The census
  records **3** rows whose `path` is already `LICENSE-MIT`; those three are **published** and are
  **excluded from the numerator by construction**, not by later judgement.
- **Probe set, transcribed verbatim from the pass-77 nomination (`67-R4`):** `LICENSE-APACHE`,
  `LICENSE-MIT`, `LICENSE-BSD`, `LICENSE-APACHE-2.0`, `LICENSE-MIT.md`, at each row's **own** `branch`
  (read from the blob, never guessed), over `raw.githubusercontent.com`.
- **Bar:** ≥ 12 rows [unit = repositories]. **Falsifier (exact negation):** 11 or fewer rows.
- ✅ **THE BYTES THAT DECIDE IT DO NOT YET EXIST** (`77-D1`, `Pattern P77-5`): the probe results for rows
  121–1,418 have never been fetched by any pass. **This is a forecast.**

### `78-P2` — the agent tier, genuinely open

**Claim:** **at least 8 retail/commerce AI-agent repositories never before published in this KB's tables**
are found this pass with a licence read at the bytes [unit = repositories].

- **Denominator:** the union of slugs already appearing in `agents/top.md`, `agents/trending.md`,
  `repos/foundations.md`, `repos/trending.md` and `verticals/solutions.md` at `619e921` — the
  "already published" set, extracted by `grep -o 'github\.com/[A-Za-z0-9._-]\+/[A-Za-z0-9._-]\+'`,
  lower-cased and `sort -u`'d, **generated, never typed**. It holds **1,817 slugs** at seal time.
- **Bar:** ≥ 8 new slugs [unit = repositories]. **Falsifier (exact negation):** 7 or fewer new slugs.
- ✅ **The bytes that decide it do not yet exist:** no search has run this pass.

### `78-P3` — Brazil, asked in Portuguese (pass 77 nomination 5), genuinely open

**Claim:** **a Portuguese-language search returns at least one named, dated Brazilian AI-regulation
instrument** [unit = instruments].

- **Denominator:** the instruments named in `intel/market.md`'s LATAM subsections at `619e921`. Pass 77
  recorded, in its own §11, that **no Brazilian AI instrument and no Brazilian retail-AI datum was returned
  by its LATAM searches** — an English-only sweep. The claim is that the *language of the query*, not the
  availability of the fact, produced that gap.
- **"Named and dated"** is fixed here as: *the instrument has a number or proper name AND a year.*
- **Bar:** ≥ 1 instrument. **Falsifier (exact negation):** 0 instruments — i.e. Portuguese returns the same
  nothing English returned, and the gap is real rather than linguistic.
- ✅ **The bytes that decide it do not yet exist:** no search has run this pass.

### `78-P4` — the owner spread of the suffixed family, genuinely open

**Claim:** **the rows that carry a newly-found suffixed grant file span at least 3 distinct owners**
[unit = GitHub owners].

- **Denominator:** the numerator of `78-P1` — i.e. whichever rows that probe returns. The claim is about
  **concentration**, and it is written separately from `78-P1` under `67-D1` because "how many" and "how
  spread" are two claims, and pass 77's `77-P1` is the standing lesson about fusing a count to a mechanism.
- **Bar:** ≥ 3 distinct owners. **Falsifier (exact negation):** 2 or fewer distinct owners — which would
  make the suffixed family **one or two houses' convention**, not a retail-corpus-wide shape.
- ✅ **The bytes that decide it do not yet exist.**

### `78-P5` — the EU Digital Omnibus against the AI Act's Article 50 dates (pass 77 nomination 6), genuinely open

**Claim:** **at least one source dated 2025 or 2026 names a proposed change to an AI Act transparency
obligation date** [unit = sources].

- **Denominator:** the EMEA regulatory calendar as recorded in `intel/market.md` at `619e921`, which carries
  the Article 50 transparency obligations at **August 2026** and records the Omnibus as *"in force and under
  revision at once, and this pass did not settle it."*
- **Bar:** ≥ 1 source. **Falsifier (exact negation):** 0 sources.
- ✅ **The bytes that decide it do not yet exist:** no search has run this pass.

### `78-P6` — the `curl -sI` channel note, 17 passes old, genuinely open

**Claim:** **`curl -sI` returns a status other than 403 for at least one non-GitHub host this pass**
[unit = hosts].

- **Denominator:** the standing source-limit note carried in every pass's §11 since pass 62 —
  *"`curl -sI` is 403 for everything"* — which pass 77 recorded for the **16th** consecutive pass.
- **Why this slot exists:** at seal time, `curl -sI` against `raw.githubusercontent.com` returned **200**,
  not 403. That is **one GitHub host**, so it does **not** settle the standing note, and the slot is
  written to be decided on a **non-GitHub** host specifically — the population the note is actually about.
  Under `74-D1` the bar is therefore **not** already true: no non-GitHub host has been tried this pass.
- **Bar:** ≥ 1 non-GitHub host returning a non-403 status to `curl -sI`.
  **Falsifier (exact negation):** every non-GitHub host tried returns 403.
- ✅ **The bytes that decide it do not yet exist.**

## §2 Controls asserted before any corpus read

- **`C1` — positive control on the probe.** `spruceid/isomdl` is known from pass 77 to carry **both**
  `LICENSE-MIT` and `LICENSE-APACHE`. The probe MUST return both for that slug. **If it does not, the probe
  is broken and no figure from it may be published** — this is `187-D4`'s lesson (a stem anchored on the
  wrong side rejected every plural and produced a 2.8× undercount that only a positive control caught).
- **`C2` — negative control on the probe.** A path that cannot exist
  (`LICENSE-THIS-FILE-DOES-NOT-EXIST-p78`) MUST return 404 for the same slug. A probe that returns 200 for
  everything measures the proxy, not the repository.
- **`C3` — the figure is computed OUTSIDE the success branch.** `187-D3` recorded an instrument that
  computed its count inside the branch taken only on success and printed *"0 new"* when the channel was
  403. Every count this pass is computed from a file on disk after the fetch loop ends, never inside it.
- **`C4` — no row is typed from memory.** `187-D5` measured **4 of 9 (44.4 %)** hand-typed rows wrong
  against **0 %** on generated rows in the same pass. Every table row published this pass is generated
  from a probe output file.
- **`C5` — `curl -D -`, last status line.** Per `181-R1`, status is read from the **last** status line, so
  a redirect chain cannot be mistaken for the final answer.

## §3 Struck from §1 because the bar was ALREADY TRUE or ALREADY DETERMINED at seal time (`74-D1`, `77-D1`)

Three candidate slots were struck. They are recorded here **as measured facts, not as predictions** —
pass 77's own headline 2 is that a nomination whose bytes already exist is a read, and reads do not belong
in §1.

1. **The two-spine debt (pass 77 nomination 1).** `compose/code/p73-ellipsis-class/norm_final.tsv` (1,418
   rows) and `compose/code/p77-fingerprint-republish/norm_final_v2.tsv` **both exist in this repository at
   `619e921`** — verified at seal time. The nomination is **a work item, not a forecast**: nothing is
   predicted by observing bytes already committed. It is paid in §4 of the scorecard, not scored here.
2. **The one byte between the two MIT fingerprints (pass 77 nomination 2, pass 76 nomination 1).**
   Whether `56959050891f` @ 1,020 B and `d35ebc01e61c` @ 1,019 B differ by whitespace or by a word
   character is **decided by bodies already committed** under `compose/code/p72-series-grants/bodies/`.
   **A read.** Struck, and paid as a work item.
3. **`gh api repos/{slug}` is 403 in this session.** Measured at seal time. Not a prediction.

## §4 Defects declared at seal time

- **`78-D0`** — this envelope pins its denominator to `norm_final.tsv` while the repository holds **two**
  census spines. The pass-77 nomination says "the whole 1,418", which names the **older** file — the one
  carrying 169 retired fingerprints. **The transcribed bar is therefore measured against the spine this KB
  has already said is stale.** Transcribing it verbatim is the correct choice under "a sealed bar cannot be
  moved", but the cost is stated here, in advance: **`78-P1`'s denominator is a file pass 77 nominated for
  retirement.** Resolving which spine wins is a work item of this pass, and it must not be allowed to
  change `78-P1`'s denominator after the fact.
