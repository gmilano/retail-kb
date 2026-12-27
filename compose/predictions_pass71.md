---
industry: retail
region: Global
updated: 2026-12-27
---

# Sealed envelope — Pass 71 (2026-12-27)

> **Sealed BEFORE the first research search of this pass**, in its own commit, per standing obligation §5.1.
> This file is **never annotated**. Outcomes go to a separate `compose/predictions_pass71_scored.md`.
> Pass 70 did not pre-seal pass 71's slots, so **all ten below are written by this pass**. Every slot is
> written under `65-R8` (**the falsifier is the exact logical negation of the claim**), under `67-D1`
> (**ONE claim per slot — no conjunctions**), under `68-D7` (**the denominator of a prevalence claim is
> scoped and stated before the claim is written**), under `69-R0` (**the UNIT is printed beside every
> figure**) and under `70-R0` (**a measurement whose denominator is THIS REPOSITORY is addressed BY REF**).

## §0 Seal metadata

- **Pass:** 71. Previous closed pass: 70 (2026-12-27), scored in `compose/predictions_pass70_scored.md`.
- **Plane:** **THE SHARDED-FARM DETECTOR, BUILT AND TURNED ON THIS KB'S OWN PUBLISHED CORPUS.** Nominated by
  `intel/trends.md` pass 70 §9 as the pass's single headline debt: `owner_concentration.sh` **cannot** see a
  farm that shards, the signature it misses is a **shared `pushed_at` date across unrelated accounts**
  (88/88 on one date, 1.00 repos/owner, 2.3 % top-2), and **`farm_census.sh` exists but has never been run
  over this KB's own corpus — only over the factory.** The probe set was declared in advance there and is
  carried verbatim into §1.
- **🔑 THIS PASS'S PLANE IS THIS REPOSITORY.** Every prevalence slot below whose denominator is the KB's own
  corpus is measured **at the pinned ref `97097b6`** (pass 70's HEAD, recorded here), never against the
  working tree, because **the publishing pass is inside its own population** (`70-R0`).
- **Noise series:** this KB's **local** counter. Last consumed **#275** (pass 70, which took #266–#275).
  This pass takes **#276** onward. ⚠️ **`#296` remains BURNED** — issued out-of-band by pass 57 across four
  files, verified still present in code this pass; a future pass incrementing into the 290s **must not
  re-issue it**, and this pass does not reach it. 🔴 **The stale-field trap DID reproduce again:**
  `noise_series_by_industry.retail` in `globant-kb/rotation.json` reads **225**, **50 BELOW** the local
  sequential maximum actually published in these files (**#275**, verified in code across all eight content
  files). **Published from max(field, local maximum READ IN THE FILES) + 1 = 276**, per the fleet rule, and
  the field is corrected to this pass's close. **This is the third consecutive retail pass to find the field
  below the files.**
- **Conventions:** measured in code from this repository at pass-71 start, **not** inherited from the fleet
  status line (which describes **media**'s conventions and explicitly warns that retail's differ) and
  **not** copied from pass 70's reading of them. Measured identical to pass 70's: language **English**;
  unit **`pass NN`**; the six non-trending content files **APPEND AT EOF**; the two `trending.md`
  **PREPEND** a dated section after the frontmatter; `compose/patterns.md` appends as **`## Pattern PNN-n`**
  (closed at **P70-8**, verified in code); `intel/trends.md` appends as
  **`## Added YYYY-MM-DD (pass NN) — …`** with `### n. NN-Rn` sub-findings; `intel/market.md` takes a
  **`## Market size — pass NN addendum`**, an **`## Opportunities by region — pass NN (date): …`** with
  **FOUR `###` regions and NO `### Global`**, a **`## Pass NN (date) — cross-region reading`** and a
  **`## Citability & gaps — pass NN addendum`**. Ids: `NN-Rn` findings, `NN-Dn` defects, `NN-Gn` gaps,
  `NN-Pn` predictions. Instruments in `compose/code/pNN-slug/`. 🔴 **There is NO `Makefile` in this
  repository and therefore no `make gate` / `make accuse` / `make coverage180`** — those are another
  industry's gates, and a pass that reports them here would be reporting a command it never ran.
- **Channels, probed in code before sealing (method, not research):** ✅ `gh api search/repositories`
  (`topic:ai-agent retail` → 316), ✅ `gh api search/users` (`type:org retail` → 2,249),
  ✅ `git ls-remote --symref` (`woocommerce` → `refs/heads/trunk`), ✅ `raw.githubusercontent.com`
  (200, 19,288 B), ✅ `git clone --filter=blob:none --no-checkout --depth 1`.
  🔴 **REFUSED: `gh api repos/{slug}`** ("GitHub access to this repository is not enabled for this
  session") — **20th consecutive pass without a per-repository metadata call.** 🔴 **`curl -sI` reproduced
  as USELESS, not merely 403:** it returns `HTTP/1.1 200 Connection Established`, the **proxy's CONNECT
  reply**, while `curl -s -D -` returns the origin's **403** for `github.com`. **A pass that reads
  `curl -sI`'s 200 as existence is reading the proxy** (`181-R1`). ⚠️ **The task brief's instruction to
  "verify every URL with `curl -sI`" is therefore WRONG ON THIS SESSION and is deliberately not followed:**
  existence is taken from `git ls-remote --symref` exit codes and licence bytes from
  `raw.githubusercontent.com`.

## §0.1 Pre-seal re-measurement, run and declared per `70-R0` — the nomination's denominator is ALREADY STALE, and pass 70 staled it itself

Pass 70 §9 nominates this plane over **"this KB's 814 published slugs in `agents/top.md` alone"**. Re-run at
pass-71 start with **pass 70's own committed instrument** (`compose/code/p70-owner-axis/sample_published.sh`,
unit = distinct `github.com/<owner>/<repo>` slugs):

| Ref | Population printed | Note |
|---|---|---|
| `99787c6` (pass-69 HEAD, the ref pass 70 measured at) | **814** | ✅ **reproduced EXACTLY** — the instrument is sound |
| `97097b6` (pass-70 HEAD, this pass's pinned ref) | **839** | **+25**, every one of them inside pass 70's own appended section |

🔴 **`70-R0` REPRODUCES ON THE VERY NEXT PASS, in the nomination that pass wrote.** Pass 70 identified the
defect — *"the figures were correct when measured and false when published"* — stated the rule, enforced it
in code for `70-P1`, **and then published a nomination carrying a figure made stale by its own commit.**

📌 **Declared before sealing:** every slot below whose denominator is this corpus reads **839**, pinned to
`97097b6`, and **not 814**. ✅ **The instrument reproducing 814 exactly at the old ref is the control that
proves the drift is the corpus moving and not the measurer** (`69-D2`: verify the instrument before
believing its number).

## §1 Declared probe vocabulary — fixed before the first research query

Carried verbatim from pass 70 §9's declaration, extended under `67-R4` (**probe hyphenated sibling forms**)
and `70-R3` (**a plane's ceiling must be sought by NAME as well as by topic, because topics are voluntary**):

- **Naming-series / factory probes, as nominated:** `"derived from"` crossed with `awesome`, `skill-suite`,
  `agent-skills`; plus the literal `"skill suite derived from"` that found the 88-account factory, re-run to
  test persistence.
- **The date axis (unit = repositories):** for every owner behind a published row in the sample, the modal
  `pushed_at` **calendar date** and its share, from `search/repositories?q=user:<login>`. 🔑 **A baseline is
  required before any share is called a signature** — see `71-P3`, which exists only to supply it.
- **The grant axis (unit = repositories):** share of a set carrying **no grant file at 6 spellings**
  (`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE`, `COPYING`, `LICENSE-MIT`) on the **measured**
  `default_branch`, never a hardcoded `/main/`.
- **The archive axis, new this pass** (pass 70 nomination 1): a tree containing `.zip`, `.tar`, `.tar.gz`,
  `.tgz`, `.7z` or `.rar` is reported as **ARCHIVE-BEARING**, not as zero-source, because `YucongDuan`'s 106
  source files are inside a ZIP and `manifest_probe.sh` called that repository empty of source.
- **LATAM (Spanish/Portuguese), word-anchored:** `"agente de compras"`, `"tienda inteligente"`,
  `"gestão de estoque"`, `"carrinho de compras" IA`, `"ponto de venda" agente`, `"atendimento" varejo IA`,
  with **positive controls asserted before any zero is believed** (`69-D2`).
- **🔴 Explicitly BANNED from this pass, declared now:** bare **`agent`**, bare **`skill`**, bare **`retail`**
  (matches retail *investing* and retail *banking*), bare **`store`** (data stores, Redux stores) — carried
  from pass 70 — and newly **`farm`** (server farms, wind farms, agriculture) and bare **`series`**. **Any
  count published from a bare form of these six is a defect, not a finding.**

## §2 Sealed predictions

| # | Prediction | Falsified by (exact negation) |
|---|---|---|
| **71-P1** | **THE FACTORY'S GRAMMAR IS NOT IN THIS KB.** Of the **839** distinct slugs in `agents/top.md` at `97097b6`, **ZERO** will match the factory's naming grammar `r<NN>-<owner>-<repo>-<vertical>`, tested in code with a positive control from the 88-account set | **≥ 1** of the 839 published slugs matches the factory's naming grammar |
| **71-P2** | 🔑 **THE DETECTOR FINDS SOMETHING IN THIS KB'S OWN CORPUS.** **≥ 1** owner behind a published row will hold **≥ 3** repositories sharing a **single `pushed_at` calendar date**, at a date-share **≥ 90 %** of that owner's sampled repositories | **No** owner behind a published row holds ≥ 3 repositories at a single-date share ≥ 90 % |
| **71-P3** | **THE DATE AXIS HAS A NULL DISTRIBUTION AND IT IS FLAT.** Over the drawn sample of published slugs, the single modal `pushed_at` **calendar date** will account for **< 10 %** of the sample | The modal `pushed_at` calendar date accounts for **≥ 10 %** of the sampled published slugs |
| **71-P4** | **THE GRANT AXIS SEPARATES THIS KB FROM THE FACTORY.** Over the drawn sample of published slugs probed at **6 spellings** on the **measured** `default_branch`, the share carrying **NO grant file** will be **< 50 %** (the factory measured 100.0 %) | **≥ 50 %** of the sampled published slugs carry no grant file at 6 spellings |
| **71-P5** | 🔴 **Declared most likely to lose, slot 1:** **THE ARCHIVE AXIS IS NOT A ONE-OFF.** Among sampled published slugs whose tree reports **zero source files**, **≥ 1** will be **ARCHIVE-BEARING** — holding a `.zip`/`.tar`/`.tgz`/`.7z`/`.rar` in its tree — other than `YucongDuan`'s already-known case | **Zero** sampled zero-source published slugs are archive-bearing beyond the known case |
| **71-P6** | **THE DECAY AUDIT AT SCALE FINDS WHAT THE 31-SLUG SAMPLE COULD NOT.** Run over **≥ 300** published slugs with the three-state classifier, **≥ 1** will be **UNREACHABLE** (pass 70 measured 0 of 31) | **Zero** of the ≥ 300 re-checked published slugs is UNREACHABLE |
| **71-P7** | **THE FACTORY IS STILL STANDING AND STILL HAS ONE DATE.** Re-probed this pass, `"skill suite derived from"` will still return a set whose **single modal `pushed_at` calendar date** holds **≥ 90 %** of the repositories retrieved | The modal `pushed_at` calendar date holds **< 90 %** of the set retrieved this pass |
| **71-P8** | **THE 2026 ADOPTION FIGURE IS A UNITED-STATES ARTEFACT.** **At least one** of the four regions will have **no 2026 retail-AI-agent adoption or transaction figure** locatable on this session, and will be written as a **declared gap** | **All four** regions have a locatable 2026 retail-AI-agent adoption or transaction figure |
| **71-P9** | **MIT IS THE MODAL GRANT BY COUNT ON THIS PLANE**, tested on a **SIXTH** consecutive plane after `66-R7`. Among on-plane artefacts with a grant **read from the bytes** on the **measured** `default_branch`, `MIT` will be the **single most frequent** grant | `MIT` is **not** the single most frequent bytes-read grant, **a tie included** |
| **71-P10** | 🔴 **Declared most likely to lose, slot 2 — the web layer, where this KB keeps failing.** **≥ 2 independent sources** — not republishing one another — will give a **2026** retail-AI figure for a market **outside the United States**, closing `70-G4` | **Fewer than 2** independent sources give a 2026 retail-AI figure outside the United States |

### §2.1 Population floors, sealed now per `128-R3`

- **`71-P1` floor:** all **839** slugs tested in code against the grammar, at `97097b6`; the regex printed;
  and **≥ 1 positive control** from the 88-account factory set asserted to MATCH before any zero is
  believed (`69-D2`). Without the positive control the slot is **NOT MEASURABLE**.
- **`71-P2` floor:** **≥ 12** distinct owners behind published rows measured on the date axis, each owner's
  repository `total_count` and sampled date-share quoted with the query that produced it. Below 12,
  **NOT MEASURABLE**.
- **`71-P3` floor:** **≥ 40** published slugs with a readable `pushed_at`, drawn **in code** by
  `sample_published.sh` (`67-D5`), never hand-picked. A slug whose date cannot be read is excluded from the
  denominator **and counted separately**.
- **`71-P4` floor:** **≥ 25** published slugs probed at all **6** spellings, each named, each probe's HTTP
  status read from `curl -s -D -` and **not** from `curl -sI`.
- **`71-P5` floor:** every sampled zero-source slug's **full tree listed**, not merely counted; the archive
  extension set printed before the run.
- **`71-P6` floor:** **≥ 300** slugs classified by `existence.sh`, with **one positive control of each of
  the three states** asserted pre-run (3/3), and `66-D3` applied to every `UNREACHABLE` — absent, private,
  renamed and mistyped remain indistinguishable on this channel.
- **`71-P7` floor:** the probe re-run and its `total_count` quoted; **all** retrieved repositories' dates
  read, not the top 20. If the probe returns **0**, the slot is **NOT MEASURABLE**, not hit (`68-D6`).
- **`71-P8` floor:** all **four** regions searched and each either given a figure **with its source** or
  **declared a gap in writing**. A region left blank scores the slot **NOT MEASURABLE** (`70-P8`'s floor,
  carried).
- **`71-P9` floor:** **n ≥ 8** on-plane artefacts with a grant read from the **bytes** on the **measured**
  `default_branch`. Below 8, **NOT MEASURABLE**.
- **`71-P10` floor:** **2** sources that are **not** republishing one another; one figure echoed by its own
  author and paraphrased by a third party is **one** source (`69-P7`, `70-P10`, both scored exactly this
  way).

**Expectation declared in advance, per this KB's eleven-pass record: at least two of these ten will lose, and
naming `71-P5` and `71-P10` as the likely losers has historically NOT localised the loss (eleven for eleven —
and pass 70 produced the strongest form yet, with BOTH named slots surviving and the loss landing on three
nobody named).**

## §3 Method obligations this pass accepts

1. Envelope sealed before the first research search, own commit, never annotated. ✅ (this file)
2. Pointer advanced and pushed before the first search — **30th consecutive**.
3. **Existence by `git ls-remote --symref` exit code, never `curl -sI`** (20th consecutive pass), with the
   three-state classifier (`EXISTS` / `EXISTS-EMPTY` / `UNREACHABLE`) and `66-D3` applied to `UNREACHABLE`
   only.
4. Licences read from the **bytes** on the **measured** `default_branch`, never a hardcoded `/main/`.
5. **RUN** the committed instruments (`sample_published.sh`, `existence.sh`, `manifest_probe.sh`,
   `farm_census.sh`, `owner_concentration.sh`, `grant_fingerprint.py`, `pass57_mitnorm.py`,
   `pass63_mdnorm.py`). **Re-measure, never repair** — except the defects **recorded by pass 70**, which §5
   permits this pass to fix: **nomination 1**, giving `manifest_probe.sh` an **archive axis** (`71-P5` is
   sealed so that the new axis is scored, not merely added), and **nomination 2**, unifying the two spine
   axes' anchoring (`70-D2`).
6. All four regions written; gaps **DECLARED, not filled**. No LATAM-only section. No `### Global`.
7. Zero outward actions (issues, PRs, comments) — **39th consecutive pass**. 🔴 This is a **standing
   DECLINE** of `152-R0`, now in its **42nd** pass, recorded as a refusal and not an oversight — including
   on the 88 repositories that strip their upstream's licence.
8. `68-R1` standing: every shelf, virginity or novelty claim probed over the **body**, denominator
   constructed in code and stated.
9. **`69-R0`:** the **denominator AND the unit** printed beside every figure this pass publishes,
   nominations included.
10. **`69-R4`:** **a defect entry MUST name the two artefacts it was observed on.** Any `71-Dn` below that
    names none is itself a defect.
11. **`70-R0` as a standing rule, now that it has reproduced on consecutive passes:** any figure whose
    denominator is this repository is published **with the ref it was taken at**, and a nomination carrying
    such a figure must say which ref.
12. **Inherited debts accepted:** run `farm_census.sh` over this KB's **own** corpus (**`71-P1`/`71-P2`,
    sealed rather than nominated — `the method generalises: a debt in a nomination is carried; a debt in the
    envelope is paid`**); re-run `existence.sh` over the **whole** published population, not a sample
    (**`71-P6`, sealed**); give `manifest_probe.sh` an archive axis (**`71-P5`, sealed**). 🔴 **And
    `gmilano/retail-kb` still ships no licence file for its own table rows — twenty-five passes old, and
    this pass does not fix it either.**
