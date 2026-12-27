---
industry: retail
region: Global
updated: 2026-12-27
---

# Sealed envelope — Pass 74 (2026-12-27)

> **Sealed BEFORE the first research search of this pass**, in its own commit, per standing obligation §5.1.
> This file is **never annotated**. Outcomes go to a separate `compose/predictions_pass74_scored.md`.
> Pass 73 **did** pre-declare this pass's plane and its probe set (`intel/trends.md` pass 73 §12), and
> **`74-P1` below is that nomination's bar transcribed verbatim** — it is not re-chosen here, so it cannot
> be moved. Every slot is written under `65-R8` (**the falsifier is the exact logical negation of the
> claim**), under `67-D1` (**ONE claim per slot — no conjunctions**), under `68-D7` (**the denominator of a
> prevalence claim is scoped and stated before the claim is written**), under `69-R0` (**the UNIT is
> printed beside every figure**), under `70-R0` (**a measurement whose denominator is THIS REPOSITORY is
> addressed BY REF**) and under `72-D4` (**a population is NAMED, never recorded as a cardinality**).

## §0 Seal metadata

- **Pass:** 74. Previous closed pass: 73 (2026-12-27), scored in `compose/predictions_pass73_scored.md`.
- **Plane:** **THE COVERING-NOUN CLASS — DIFF-AND-CLASSIFY THE BODIES THAT SHARE A LENGTH AND NOT A
  FINGERPRINT.** Nominated by `intel/trends.md` pass 73 §12 as the single headline debt. Pass 73 found
  `agentcentral-to/agent-central-mcp`: an MIT licence in which **every occurrence of *Software* reads
  *Metadata***, normalising to **exactly** the canonical MIT grant length of **1,020 B** — so the badge,
  the filename, the existence check, the raw byte size **and the normalised grant length** all report
  canonical MIT and all five are wrong. It was found **by accident**, as the lone outlier when
  `false_split.py` grouped by length. **This KB owns no instrument that looks for it.** This pass builds
  the missing **diff-and-classify** step.

- **🔑 THE PLANE IS THIS REPOSITORY'S OWN CORPUS, SO `70-R0` BINDS EVERY PREVALENCE SLOT BELOW.**
  The denominator is pinned to **`ece7ff3`** (pass-73 HEAD, `ece7ff3b2efa79a4525228074715a7c5404ea4bd`,
  recorded here before any probe, verified on the remote by `ls-remote origin HEAD` at seal time) and is
  **NAMED by its extraction rule, not by its size**: the rows of the **already-committed**
  `compose/code/p73-ellipsis-class/norm_final.tsv` — one row per licence body this KB could reach for its
  own published slugs at pass-73's pinned ref, carrying `slug · branch · path · raw_len · norm_len ·
  fingerprint12 · raw_md5`. **Measured at seal time, with zero network calls, by the instrument committed
  with this envelope** (`compose/code/p74-covering-noun/split_enum.py`):

  - **1,418 reachable grant bodies** (rows of `norm_final.tsv`).
  - **241 distinct normalised lengths.**
  - **9 lengths carry MORE THAN ONE fingerprint.**
  - **941 repositories sit on such a length** — this is the floor pass 73 named, reproduced exactly.
  - 🔑 **Those 941 repositories collapse to 22 DISTINCT NORMALISED BODIES**, because bodies sharing a
    fingerprint are **byte-identical after normalisation**. Diffing **one representative per fingerprint
    covers all 941**: that is a property of the fingerprint, **not a sample**, and it is stated here
    before the work so it cannot later be presented as full coverage of 941 hand-reads.
  - **9 of the 22 are a length's most common fingerprint (MAJORITY); 13 are MINORITY** — the candidates.

- **Noise series:** this KB's **local** counter. Pass 73 consumed **#297–#306**; **`#296` was burned
  out-of-band by pass 58** and pass 73 correctly skipped it. 🔴 **The stale-field trap is expected to
  REPRODUCE a SIXTH consecutive time:** `noise_series_by_industry.retail` in `globant-kb/rotation.json`
  reads **225** at seal time, **81 below** the sequential local maximum actually published in these files
  (**#306**, verified in code across all eight content files at pass-74 start). **This pass publishes from
  max(field, local maximum READ IN THE FILES) + 1 = #307**, per the fleet rule, and corrects the field at
  close.

- **Conventions:** measured in code from this repository at pass-74 start, **not** inherited from the fleet
  status line (which describes **media**'s conventions, closed at *pass 187*, and explicitly warns that
  retail's differ) and **not** copied from pass 73's reading of them. Measured identical to pass 73's:
  language **English**; unit **`pass NN`**; the six non-trending content files **APPEND AT EOF**; the two
  `trending.md` **PREPEND** a dated section after the frontmatter; `compose/patterns.md` appends as
  **`## Pattern PNN-n`** (closed at **P73-8**, verified in code); `intel/trends.md` appends as
  **`## Added YYYY-MM-DD (pass NN) — …`** with `### n.` sub-findings; `intel/market.md` takes a
  **`## Market size — pass NN addendum`**, an **`## Opportunities by region — pass NN (date): …`** with
  **FOUR `###` regions and NO `### Global`**, a **`## Pass NN (date) — cross-region reading`** and a
  **`## Citability & gaps — pass NN addendum`**. Ids: `NN-Rn` findings, `NN-Dn` defects, `NN-Gn` gaps,
  `NN-Pn` predictions. Instruments in `compose/code/pNN-slug/`. 🔴 **There is NO `Makefile` in this
  repository and therefore no `make gate` / `make accuse` / `make coverage180`** — those are another
  industry's gates and reporting them here would be reporting a command that was never run.

- **Channels re-probed at seal time, before any slot was written** (`181-R1`):
  `curl -sI https://github.com/microsoft/autogen` prints `HTTP/1.1 200 Connection Established` followed by
  **`HTTP/1.1 403 Forbidden`** — **the task brief's instruction to verify every URL with `curl -sI` is
  therefore again deliberately not followed**, because on this session it cannot distinguish a live
  repository from a dead one. Existence comes from `git ls-remote --symref` **exit codes**; licence bodies
  from `raw.githubusercontent.com` **200s** (probed live: `agent-central-mcp/LICENSE` → `http=200
  bytes=1069`); metadata from **batched `repo:` on `gh api search/repositories`** (probed live: returns
  `default_branch`, stars and `license.spdx_id`). 🔴 **REFUSED at seal time: `gh api repos/{slug}` → HTTP
  403, 23rd consecutive pass.** ⚠️ **`WebFetch` expected unavailable for every non-GitHub host (50th
  pass).**

## §1 The probe set, transcribed from pass 73 §12 and not re-chosen here

For every one of the **13 MINORITY bodies**, fetch the body from `raw.githubusercontent.com` at the
branch and path recorded in `norm_final.tsv`, normalise it with the **already-committed**
`compose/code/p65-right-to-repair/grant_fingerprint.py`, diff it **character-by-character** against its
length's **MAJORITY** body, and **classify the substitution** into exactly one of:

- **NOUN SWAP** — a covering noun is replaced throughout (*software* → *metadata*, *code*, *content*,
  *data*, *work*): **the grant's SUBJECT changes and the licence covers something else.**
- **TYPOGRAPHIC** — punctuation, bracket style, quotation marks, whitespace: **no normative clause moves.**
- **CLAUSE EDIT** — a sentence or clause is added, deleted or reworded.

Report the three counts. **Controls are asserted BEFORE the corpus is read** (`69-D2`):
`grant_fingerprint.py --self-test`, `pass57_mitnorm.py --self-test`, a **synthetic noun-swap positive
control** (canonical MIT with *Software* → *Metadata*, which MUST classify NOUN SWAP) and a **synthetic
typographic negative control** (canonical MIT with `[]` → `{}`, which MUST NOT).

## §2 Sealed slots

### `74-P1` — THE NOMINATED BAR, VERBATIM

> **Claim.** At least **3** of the **941** repositories sitting on a multi-fingerprint length (denominator
> BY REF `ece7ff3`, unit = repositories) carry a **NOUN SUBSTITUTION**, not a typographic variant — i.e.
> `agentcentral-to/agent-central-mcp` is a **CLASS** and not a **one-off**.

**Falsifier.** **2 or fewer** of the 941 carry a noun substitution.
**Note sealed in advance:** the known instance accounts for **1** repository. The claim therefore requires
**2 further repositories** to be found among the remaining 12 minority bodies, and the largest minority
cohort (**19 repositories at `e065c33824ef`**) is already believed typographic by `74-P2`. **The bar is
hostile to itself and that is deliberate.**

### `74-P2` — THE APPENDIX CLASS IS CONFINED TO THE APPENDIX

> **Claim.** The entire normalised difference between fingerprint **`e065c33824ef`** (19 repositories,
> representative `A11yance/aria-query`) and **`633e88218309`** (196 repositories, representative
> `Accio-org/CommerceAgentBench`) at normalised length **8,383 B** falls **inside the Apache-2.0
> *"APPENDIX: How to apply the Apache License to your work"*** (unit = differing characters).

**Falsifier.** **At least one** differing character falls outside that appendix.
**Why it matters:** pass 73 measured this on **2 files** and generalised to 215 by length-grouping
(`73-G5`). This slot closes that gap or exposes it.

### `74-P3` — THE GPL ANCHOR HAS NO CANDIDATES AT ALL

> **Claim.** The canonical **GPL-3.0** anchor length the nomination named, **29,003 B**, carries **exactly
> one** fingerprint across every repository at that length in the population (unit = distinct
> fingerprints; denominator BY REF `ece7ff3`).

**Falsifier.** **Two or more** distinct fingerprints are observed at normalised length 29,003.

### `74-P4` — AN EXACT-ANCHOR PROBE MISSES ITS OWN TARGET

> **Claim.** **At least one** of the 9 multi-fingerprint lengths lies **within 10 B** of a canonical anchor
> (1,020 · 8,383 · 29,003) **without equalling it** — so the nomination's own probe set, keyed on *"length
> matches a canonical anchor"*, **excludes a candidate cluster by construction** (unit = normalised
> lengths).

**Falsifier.** **No** multi-fingerprint length lies within 10 B of an anchor without equalling it.

### `74-P5` — THE ANCHOR LIST IS INCOMPLETE

> **Claim.** **At least one** of the 9 multi-fingerprint lengths belongs to a licence family **outside**
> the three the nomination named (MIT, Apache-2.0, GPL-3.0) (unit = normalised lengths).

**Falsifier.** All **9** multi-fingerprint lengths are MIT, Apache-2.0 or GPL-3.0.

### `74-P6` — "MINORITY" IS UNDEFINED AT A TIE

> **Claim.** **At least 4** of the **13** minority fingerprints sit at a length where the top two
> fingerprint counts are **equal**, so neither body is a majority, **no anchor exists**, and the direction
> of the diff is a free choice the method does not make (unit = minority fingerprints; denominator BY REF
> `ece7ff3`).

**Falsifier.** **3 or fewer** of the 13 sit at such a tie.

### `74-P7` — THE CENSUS STILL REPRODUCES

> **Claim.** All **22** representative bodies, re-fetched this pass from `raw.githubusercontent.com` at the
> branch and path recorded in `norm_final.tsv`, reproduce their **stored `raw_md5` exactly** (unit =
> bodies).

**Falsifier.** **At least one** of the 22 returns a body whose md5 differs from the stored value, or does
not return at all.

### `74-P8` — THE THREE-WAY CLASSIFICATION IS EXHAUSTIVE

> **Claim.** Every one of the **13** minority bodies falls into **exactly one** of NOUN SWAP / TYPOGRAPHIC
> / CLAUSE EDIT, with **no body requiring a fourth class** (unit = minority bodies).

**Falsifier.** **At least one** of the 13 cannot be placed in those three classes without distorting it.
**Sealed note:** this slot exists to be **honestly losable**. The nomination declared the three classes
before any body had been read, and a taxonomy written before its corpus is the KB's own recurring defect.

### `74-P9` — THE REGIONAL SWEEP STILL YIELDS

> **Claim.** **At least one** of the four mandated regional searches (North America · EMEA · APAC · LATAM)
> returns a **named** retail-AI legal or regulatory instrument dated **2026 or 2027** that is **not already
> named** in `intel/market.md` at `ece7ff3` (unit = instruments).

**Falsifier.** **None** of the four regions returns such an instrument.

### `74-P10` — THE SUPPLY SWEEP STILL YIELDS

> **Claim.** The GitHub sweep for retail AI agents returns **at least one** repository with **≥100 stars**
> and a last push within **30 days** that is **not already a published slug** in this KB's eight content
> files at `ece7ff3` (unit = repositories).

**Falsifier.** **Zero** such repositories are returned.

## §3 Standing obligations carried into this pass

- **`152-R0` — NO OUTWARD ACTION.** Nothing is filed, mailed, opened as an issue, posted or reported to any
  third party about any repository, licence defect or vendor named in this KB. **Declined for a 42nd
  consecutive pass**, recorded as a refusal and not an oversight — **including** on a licence whose MIT
  grant covers *"the Metadata"*, on five repositories this KB itself calls MIT whose licence files convey
  nothing, and on one payment network's protocol repository that is not open source at all.
- **`73-G9` / nomination 4 — `visa/trusted-agent-protocol` IS NOT OPEN SOURCE** and **31 matching lines across
  SEVEN of the eight content files do not say so** (`agents/top.md` 7 · `agents/trending.md` 3 ·
  `repos/foundations.md` 3 · `repos/trending.md` 1 · `verticals/solutions.md` **0** · `intel/market.md` 4 ·
  `intel/trends.md` 7 · `compose/patterns.md` 6; counted with `grep -c` at seal time, so these are
  **matching LINES, not table rows**). **This pass must say it in the rows**, not only in the trends prose.
- **`66-R9`** — no primary legal text is read; every regional instrument is sourced to trade press,
  law-firm alerts or consultancy reports and **marked accordingly**.
- **`70-R5`** — every generated table is cross-read against a hand-read before publication. Five
  consecutive passes of this habit have each caught a defect; **the sixth is expected to as well**.
- **`72-D2` / `Pattern P72-6`** — **never read an exit code through a pipe.** Pass 73 wrote this rule, then
  reproduced the anti-pattern one command later (`73-D5`). **Every `ls-remote` in this pass redirects to a
  file and reads `$?` on its own line.**
- **`73-D1`** — **no long job is launched with `nohup … &`.** A harness-reported `exit code 0` covered
  **8.6 %** of the work last pass. Every census runs in the foreground and prints its own final summary.
- **`73-D6`** — the `rotation.json` pointer advance will again land on this session's constrained branch
  in `gmilano/globant-kb` and **not** on the default branch the next runner reads. **This is reported, not
  worked around.**
- **The KB's own licence debt** — `gmilano/retail-kb` ships **no licence file for its own table rows**,
  **twenty-nine passes old** at this seal.
