---
industry: retail
region: Global
updated: 2026-12-28
---

# Sealed predictions — Pass 89 (2026-12-28)

> **Committed in its own commit and pushed to `origin/main` BEFORE the first research search of
> this pass** (standing obligation §5.1). At seal time `compose/code/p89-unknown-cause/` holds
> `enumerate89.sh`, `cause89.sh`, `fixture89.sh` and ten synthetic fixture bodies;
> `compose/code/p89-role-key/` holds `role_key.sh`, `fixture_roles.sh` and two synthetic fixture
> TSVs. **`cause89.sh` has NOT been run over the 44 `UNKNOWN` bodies. `role_key.sh` has NOT been
> run over the tree — only over its two synthetic fixtures. No `cause89.tsv`, no `recorded3.tsv`
> and no `roles.tsv` exist.** No research query, no GitHub API search and no licence fetch of any
> kind has been made this pass; the only network traffic so far is the `git clone` of this
> repository and `add_repo`, both of which are access, not evidence.
>
> **This file is never annotated.** Outcomes are recorded only in
> `compose/predictions_pass89_scored.md`, in a separate commit, after the measurement.
>
> **Every slot states its UNIT and its DENOMINATOR** (`83-D4`).

## Conventions measured in code from retail's own tree — NOT copied from the `media` handoff

`rotation.json` hands over `media`'s conventions at length and warns, correctly, that they are
not retail's. Re-measured here before a byte was written:

| Convention | retail's value, measured | how |
|---|---|---|
| Language | **English** | reading the eight content files |
| Pass unit | **`pass NN`**, closed at **88** | `git log -1` → `955c8c0 score: pass 88`; `predictions_pass88_scored.md` |
| Patterns | **`## Pattern P{NN}-{n}`, pass-scoped, NOT a global sequence** | `grep -nE '^## ' compose/patterns.md` → `P88-1..P88-7` |
| Trends | **append at EOF** as `## Added YYYY-MM-DD (pass NN) — …`, then `## Nominations for pass NN+1` last | pass-88 block at line 19,760 of 20,025 |
| Market | **append at EOF**: `## Market size — pass NN addendum: …`, `## Opportunities by region — pass NN (date): …` with **four** `###` regions in the order **North America, EMEA, APAC, LATAM** and **no `### Global`**, then `## Pass NN (date) — cross-region reading:` and `### 🔧 Hygiene of this pass` | `grep -nE '^## \|^### ' intel/market.md` |
| `agents/top.md`, `repos/foundations.md`, `verticals/solutions.md`, `compose/patterns.md` | **append at EOF**, each closing with `**Noise series #NNN.**` | pass-88 text in the last 1 % of each file |
| `agents/trending.md`, `repos/trending.md` | **PREPEND**, `## YYYY-MM-DD (pass NN) — …` at line 14, after frontmatter + intro blockquote | pass-88 heading at line **14** in both |
| Ids | gaps **`NN-Gn`**, defects **`NN-Dn`**, predictions **`NN-Pn`**; **no `NN-Fn` and no `NN-Rn` ids exist in retail** | media uses `F`/`R`; retail does not |
| Gates | **retail has NO `Makefile`.** `make gate` / `make accuse` / `make coverage180` are **media's**; invoking them here would be a fabricated control | `ls Makefile` → absent |
| Instruments | `compose/code/pNN-slug/` | **37** such folders, `p63`…`p89` |

🔴 **NOISE SERIES — read the field AND the tree, for the sixth industry running.** `rotation.json`
records `noise_series_by_industry.retail = 225`. The maximum actually published in retail's own
files is **#506** (`grep -rhoE 'Noise series #[0-9]+'`). **The field is 281 ids BELOW the local
maximum** — after `gaming` (322 below), `enterprise` (30 above), `media` (568 below) and retail's
own passes 87 (265 below) and 88 (273 below). **Pass 89 publishes from max(225, 506) + 1 =
`#507`**, eight ids, **`#507`–`#514`**, one per content file. 🔑 **The field has now been wrong in
the same direction on five of six industries; it is not a counter, it is a rumour.**

## 🥇🥇 THE TAXONOMY WAS DERIVED FROM THE CODE, NOT FROM THE ANSWERS

Pass 88's scorecard says four of its five refuted bars were *"inherited from pass 87's nominations
and sealed verbatim because those nominations said they were ready to seal verbatim"*, and draws
the right lesson: **a bar inherited verbatim inherits its errors verbatim.** The matching failure
on the *instrument* side is a taxonomy fitted to the very answers it will be scored on.

**So: not one of the 44 `UNKNOWN` bodies was opened before this seal.** `cause89.sh`'s eight
causes were enumerated from `classify7.sh`'s control flow — `UNKNOWN` is returned iff the three
channels name zero families *and* the MIT, BSD and POINTER fallbacks all miss, and each of the
title channel's filters (the 24-non-empty-line window, the `<= 80` length rule, the `NOTTITLE`
exclusion, the `licen[cs]e|attribution|public domain|unencumbered` requirement) is a distinct way
for a family name that **is** in the file to be invisible. The residue cannot have taught the
taxonomy anything, because it was never read.

## 🔴 WHAT THE TWO FIXTURES CAUGHT BEFORE EITHER INSTRUMENT SAW REAL DATA

- 🔴 **`89-D1` — `grep -c` prints `0` *and* exits `1`, so `$(grep -c … || echo 0)` is the
  two-line string `"0\n0"` → `00`.** Not an integer and not zero. **The damage was not a crash: it
  was a WRONG CAUSE.** The `C1_EMPTY` fixture came back **`C7_NO_LICENCE_LANGUAGE`** and the
  `C2_BEYOND_WINDOW` fixture came back **`C8_OTHER`** — the first branch in priority order never
  fired at all, and the misreport landed in the two buckets a reader would least question. Three
  call sites fixed; `grep -c` always prints a count and needs no fallback. **18 of 18 assertions
  now pass.**
- 🔴 **`89-D2` — three NEGATIVE assertions passed while the instrument was reading no file at
  all.** `role_key.sh --one` resolved its argument *after* `cd "$(git rev-parse --show-toplevel)"`,
  so `awk` opened nothing and emitted nothing — and *"`(frappe/hrms, MIT)` must not appear"`,
  *"`valhalla/valhalla` must not be given `BSD`"* and *"`medusajs/medusa` must not be given
  `AGPL`"* were all **satisfied vacuously**. 🔑 **A negative control is only a control if
  something positive passes beside it.** This is the exact assertion shape pass 88's `88-G2`
  repair most needed, and on its own it would have certified a silent instrument. Handler moved
  above the `cd`; **11 of 11 assertions now pass, 8 positive and 3 negative.**

## The slots

### `89-P1` — nomination 1, and the bar is sealed as nomination 1 stated it

- **[unit = licence bodies classified `UNKNOWN` by `classify7.sh`; denominator = **44**, which is
  the `UNKNOWN` count over the **377** bodies enumerated by `enumerate89.sh` from the tree at
  `HEAD` this run — both figures re-derived here and not inherited, because pass 88 inherited a
  376 that was already 377; instrument = `cause89.sh`; **zero network**]**
- 🔑 **Bar:** *"at least **20** of the 44 fall into the **three** largest structural causes"* —
  nomination 1's count and its cause budget, unchanged.
- **Falsifier: it takes **four or more** causes to reach 20.** Then the residue is not a handful
  of formatting misses with a common repair; it is a long tail, and the correct response is to
  stop widening `classify7` and annotate instead.
- **Why it can genuinely lose:** eight causes are available and the corpus is heterogeneous —
  `p72`/`p73` bodies are md5-named full licence texts, `p87-spelling45` bodies are
  `owner_repo__license.txt` grant files, and `gnu_bodies` are full GNU texts. **Three of the
  eight causes (`C3`, `C4`, `C5`) are filter misses that can only fire on a body that names a
  family classify7 already knows, and a full licence text names its family in its first line** —
  so the bodies most likely to be `UNKNOWN` are the ones naming a family classify7 has **no
  pattern for** (`C6`) or naming none at all (`C7`), and those two alone may not reach 20.

### `89-P2` — nomination 2 (🔴 red), generalised from the one file to the class of tables

- **[unit = committed `.tsv` files under `compose/code/`, excluding `p87-tsv-repair` and
  `p89-role-key` themselves; denominator = every such file in which `role_key.sh` detects at
  least one family column by VALUE (never by header — `87-D1`); instrument = `role_key.sh`]**
- **Bar: at least **3** TSVs BESIDES `p86-submodule-grants/divergence.tsv` carry **two or more**
  slug-shaped columns**, and are therefore exposed to exactly the mis-attribution `88-G2` named.
  **Falsifier: 2 or fewer.**
- 🔑 **Why the file is not the fix.** `88-G2` is still asserted in the tree: `family_diff2.tsv`
  says *"`frappe/hrms` MIT → GPL"* when `frappe/hrms` is already `GPL` there and the `MIT` belongs
  to `frappe/frappe-ui`; **11 of 137 (8.0 %)** are that error, and pass 88's repair **overwrote 5
  cells of other repositories' correct licences** before an audit caught it. Pass 88 nominated
  *"regenerate `family_diff2.tsv` with a role-aware key"* — **one file.** If three or more other
  tables have the same shape, the bug is in `diff_families2.sh`'s rule and regenerating one
  output repairs one symptom. **If the bar fails, the edge table is a genuine one-off and the
  narrow repair is correct** — which is also worth knowing, and is why it is sealed.
- **Committed regardless of outcome:** regenerate the pairs on the role-aware key and **write the
  corrected `family_diff2` to a file**, additively, beside the one it corrects. Pass 88 published
  a diff and pass 87 published a diff; **neither re-derived the key.**

### `89-P3` — nomination 3: is `pushed_at` even a CHANNEL, where the README channel was 1 in 30?

- **[unit = repository slugs; denominator = the first **30** distinct GitHub slugs appearing in
  `repos/foundations.md` tables, enumerated by script at run time; channel = `gh api
  search/repositories`, which `rotation.json` records as WORKING where `gh api repos/{slug}` is
  HTTP 403 in these sessions]**
- **Bar: `pushed_at` resolves for at least **25 of the 30**.** **Falsifier: 24 or fewer.**
- **Declared NOT RUN condition (`67-R4`):** if `search/repositories` is refused in this session,
  the slot is scored **NOT RUN** and the refusal recorded as a source limit — **not** rescaled to
  whatever channel happens to answer.
- 🔑 **Why this is the right re-specification.** `88-P4` asked whether a `LICENSE` copyright year
  is older than a `README` one and was **REFUTED at 0 — and 0 of 30 computable**, because
  *"READMEs do not carry copyright years."* `88-G3` nominated re-specifying against `git` dates or
  `pushed_at`. **This slot tests the CHANNEL before any detector is built on it**, which is the
  step pass 88 skipped. **If `pushed_at` resolves for 25+, the staleness question is answerable
  and the README channel should be abandoned; if it does not, two channels are dead and the
  question should be retired rather than re-specified a third time.**
- **Note on comparability, stated before the measurement:** pass 88's 30 and this pass's 30 are
  both *"the first 30 slugs in `repos/foundations.md`"*, but this file **grows every pass**. If
  the two sets differ, the comparison is between **rates on different sets** and the scorecard
  will say so rather than quietly treat `1/30` and `n/30` as the same denominator.

### `89-P4` — the regional queries as a currency control, for a SEVENTH consecutive pass

- **[unit = verified novel tokens; denominator = the four mandated regional queries (North
  America, EMEA, APAC, LATAM), run **once** each, as nomination 4 asks]**
- **Bar: **0** tokens from the four regional queries survive verification**, where verification
  means a GitHub repository whose licence this KB reads, **or** a named market player carrying a
  dated primary source that resolves. **Falsifier: 1 or more survives.**
- **Why it is sealed this way:** six consecutive saturations (`88-P5` at 0 of 16, and five
  before it). **A slot whose falsifier is "the channel produced something" costs this KB nothing
  to lose.** Nomination 4 adds the real instruction — *"pick the replacement instrument from the
  question, not the channel"* — and `89-P1` and `89-P2` are that replacement: both are zero-network
  and both come from a question.
- **Committed regardless of outcome: write down what EACH region returned, including nothing.**
  An informed gap is information; silence is indistinguishable from coverage.

### `89-P5` — and the global queries, which are a different question from the regional ones

- **[unit = GitHub repositories; denominator = the results of the four mandated global queries
  (open-source agents, GitHub trending, vertical platforms, industry trends), de-duplicated
  against the **1,012 distinct slugs** `repos/foundations.md` already names]**
- **Bar: at least **3** repositories surfaced by the global queries are **new** to that catalogue
  **and** verify — existence confirmed and licence read, not inferred.** **Falsifier: 2 or fewer.**
- 🔑 **Why both query families are sealed separately.** Six passes have demoted "the regional
  queries" and the KB has slid toward treating *all* mandated search as spent. **These are not
  the same channel:** the regional queries ask for *players and regulation* and keep returning
  tokens this KB already holds; the global queries ask for *repositories*, and `agents/trending.md`
  takes new rows from them every pass. **If `89-P4` HITs and `89-P5` HITs, the right conclusion is
  that one half of the mandate is spent and the other half is not** — which no pass has yet stated
  separately, because no pass has measured them separately.

### `89-P6` — can the `MULTI` finding name the repositories it is about?

- **[unit = licence bodies; denominator = the **7** bodies `classify7.sh` returns `MULTI:` for,
  re-enumerated from `multi88.tsv` at run time; a slug counts as recovered only if it comes from
  the body's filename or from a sibling TSV in the body's own instrument directory]**
- **Bar: at least **4 of the 7** `MULTI` bodies can be traced to a GitHub slug at all.**
  **Falsifier: 3 or fewer.**
- 🔑 **Why this is the question and not the licence cardinality itself.** Pass 88's headline is
  that **three of seven layers declare more than one licence and the boundary is a path or an
  extension**, and `agents/top.md` closes with *"seven rows in this KB's corpus cannot be
  expressed in one licence cell."* **But `p72`/`p73` bodies are named by md5 hash.** If most
  `MULTI` bodies cannot be traced back to a repository, then the cardinality finding — true as it
  is — **cannot be applied to a single published row**, and four passes of narrative about it have
  been unactionable by construction. **That is a harsher result than a low cardinality count, and
  it is the one that decides whether the next pass edits tables or writes more prose.**

## What this pass commits to doing regardless of any outcome

- **Regenerate the role-aware pairs and commit the corrected diff as a file** (nomination 2) —
  **an artefact, not a sentence about one.** Passes 87 and 88 both published a diff over the
  broken key.
- **Run the four mandated regional queries and the four mandated global queries once each, and
  record what every one returned, including nothing**, region by region.
- **Report `gmilano/retail-kb`'s missing licence file for a twenty-sixth pass** (nomination 5).
  The repository publishes 23,000-odd table rows under no grant of any kind. It remains the
  owner's decision and not this pass's to take.
- **Do not re-nominate `dbt-snowplow-utils`** without a file and a line number: `88-G4` closed it.
