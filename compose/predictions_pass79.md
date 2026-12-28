---
industry: retail
region: Global
updated: 2026-12-28
---

# Sealed envelope — Pass 79 (2026-12-28)

> **Sealed BEFORE the first research search of this pass**, in its own commit, per standing obligation §5.1.
> This file is **never annotated**. Outcomes go to a separate `compose/predictions_pass79_scored.md`.
> Pass 78 **did** pre-declare this pass's plane, its probe set and its bar (`intel/trends.md` pass 78 §11),
> and **`79-P1` below is that nomination's bar transcribed verbatim** — it is not re-chosen here, so it
> cannot be moved. Every slot is written under `65-R8` (**the falsifier is the exact logical negation of
> the claim**), under `67-D1` (**ONE claim per slot — no conjunctions**), under `68-D7` (**the denominator
> of a prevalence claim is scoped and stated before the claim is written**), under `69-R0` (**the UNIT is
> printed beside every figure**), under `70-R0` (**a measurement whose denominator is THIS REPOSITORY is
> addressed BY REF**), under `72-D4` (**a population is NAMED, never recorded as a cardinality**), under
> `74-D1` (**no slot whose bar is ALREADY TRUE at seal time**) and under `77-D1` / `Pattern P77-5`
> (**every slot below states explicitly whether the bytes that decide it already exist**).

## §0 Seal metadata

- **Pass:** 79. Previous closed pass: 78 (2026-12-28), scored in `compose/predictions_pass78_scored.md`.
- **Plane:** **DIFF `meilisearch/meilisearch`'s `LICENSE` AGAINST ITS `LICENSE-MIT` AND SAY WHICH ONE
  GOVERNS.** Nominated by `intel/trends.md` pass 78 §11 as the 🥇🥇 headline debt. This KB recommends
  Meilisearch as a retail **retrieval foundation** in `repos/foundations.md` and wires it into patterns in
  `compose/patterns.md`; pass 78 established that it publishes **both** files and **read neither**.

- **🔑 THE INPUT IS PINNED BY BLOB, NOT BY PATH.** The population is **NAMED by its extraction rule**
  (`72-D4`): the rows of the already-committed
  `compose/code/p78-suffixed-family/newly_found.tsv`, one row per (slug, branch, primary, suffixed) tuple
  the pass-78 probe returned. That file is blob
  **`2bad09925ac9833be03c90f01c5dca49f8ccd8be`**, verified by
  `git rev-parse HEAD:compose/code/p78-suffixed-family/newly_found.tsv` at seal time. It holds **9 rows
  over 7 repositories** [unit = (repository, suffixed-file) tuples / repositories].
- **Denominator pinned to `525133a8db782b9de832a670c64b30c133d095f0`** (pass-78 HEAD), recorded here before
  any probe and **verified on the remote by `git ls-remote origin HEAD` at seal time — exit `0` printed on
  its own line per `181-R1` — and equal to the local HEAD.** `70-R0` therefore binds every slot below whose
  denominator is this repository, and those slots are addressed **BY REF**.

- **Channels measured in THIS session at seal time, before any research search:**
  `raw.githubusercontent.com` **200** ✅ (probed on a *neutral* path, `spruceid/isomdl`, deliberately **not**
  on `meilisearch` — fetching the deciding bytes at seal time would have voided `79-P1`) ·
  `gh api search/repositories` ✅ (returned a `total_count`) ·
  `gh api repos/{slug}` **403** 🔴 (*"GitHub access to this repository is not enabled for this session"* —
  reproduces media `187-D3` and retail pass 78, **third consecutive pass**) ·
  `curl -sI` → `www.apache.org` **200**, `www.odoo.com` **000**, `opensource.org` **000`**.
- 🔑 **THE 17-PASS SOURCE-LIMIT NOTE IS NOW RESOLVED TO A MECHANISM, NOT JUST CONTRADICTED.** Pass 78
  corrected *"`curl -sI` is 403 for everything"* by finding one host that answers 200. This pass can name
  **why**: the two failures above are **not HTTP 403 from the origin at all** — they are
  `connect_rejected` **at the agent proxy**, which printed `opensource.org:443 — connect_rejected, HTTP 403
  (this session's network settings don't allow this host)`. **The limit is a per-host allowlist, and the
  proxy names the host it refused.** The note blamed the *method*; the axis is the *host*
  (`Pattern P78-8`, the pattern that exists for exactly this error).

- **Noise series.** `rotation.json` carries `noise_series_by_industry.retail = 225`. The maximum
  `Noise series #NNN` **actually published in this repository's files** is **#377** (192 occurrences,
  counted by `grep -rhoiE 'noise (series )?#[0-9]+'` over `*.md`). The field is **152 ids BELOW the local
  maximum** — the same trap `gaming` recorded at 322 below, `media` at 568 below and `enterprise` at 30
  above, and **the fourth industry to meet it.** **This pass publishes from `max(225, 377) + 1 = #378`.**

## §1 Slots

### `79-P1` — the transcribed bar (pass 78 §11), genuinely open

**Claim:** `meilisearch/meilisearch`'s `LICENSE` and its `LICENSE-MIT`, both fetched at branch `main`, are
**NOT byte-identical** [unit = licence bodies; denominator = the 1 repository named in row 6 of the pinned
blob].
**Falsifier (exact negation, `65-R8`):** the two bodies **are** byte-identical.
**Rationale, stated with the bar so it can be scored separately (`Pattern P78-7`):** `hx711` and
`stateset-icommerce` each carry suffixed files that **contradict** their primary grant, so the prior that a
suffixed file merely duplicates the primary is **already refuted twice in this corpus** — but never tested
on a repository this KB actually **recommends**.
✅ **THE BYTES THAT DECIDE IT DO NOT YET EXIST IN THIS KB** (`77-D1`, `Pattern P77-5`): `LICENSE-MIT` has
never been fetched by any pass. **This is a prediction.**

### `79-P2` — which file governs, scored independently of whether they differ

**Claim:** after both bodies are read, **`LICENSE` is the governing grant for the Meilisearch *engine* and
it is NOT a bare MIT body** [unit = licence bodies; denominator = the same 1 repository].
**Falsifier:** `LICENSE` **is** a bare MIT body (i.e. the repository is plain MIT at its root grant).
**Rationale:** Meilisearch ships a commercial tier; a root `LICENSE` beside a separate `LICENSE-MIT` is the
shape a **relicence or a dual/tiered grant** leaves behind. **This rationale is scored separately from the
bar.**
✅ **Deciding bytes do not yet exist in this KB.** **This is a prediction.**

### `79-P3` — `aureuserp/aureuserp`, nomination 3 of pass 78

**Claim:** `aureuserp/aureuserp` carries **at least one grant file below its root directory** [unit = grant
files; denominator = the paths this pass probes, enumerated in the pass-79 instrument before any fetch].
**Falsifier:** every probed non-root path returns 404 — **no** sub-directory grant file exists.
**Rationale:** 12,556★, the vertical tier's first MIT ERP, root grant **unscoped**, subdirectories unread;
an unscoped root grant over a plugin tree is where `Pattern P78-2`'s directory-scoped carve-out lives.
✅ **Deciding bytes do not yet exist in this KB.** **This is a prediction.**

### `79-P4` — the regional mandate, sealed as a gap claim rather than a coverage claim

**Claim:** **at least one** of the four mandated regions (North America, EMEA, APAC, LATAM) yields **no
retail-specific AI-adoption figure from a citable source** this pass, where *citable* excludes vendor blogs,
single-sourced consultancy percentages and second-hand quotations [unit = regions; denominator = exactly 4].
**Falsifier:** **all four** regions yield at least one citable retail-specific adoption figure.
**Rationale:** pass 78 closed with *"no NA retail adoption data; no EMEA retail adoption survey"* as a
measured gap. **An informed gap is information; silence looks exactly like coverage.** The slot is written
so that the honest outcome is recordable either way.
✅ **Deciding bytes do not yet exist in this KB.** **This is a prediction.**

### `79-P5` — nomination 4, and it is THE WEAKER KIND OF SLOT, labelled as such

**Claim:** the difference between this KB's two MIT fingerprint classes, isolated by `cmp` over the bodies
already committed under `compose/code/p72-series-grants/bodies/`, is **a whitespace or line-ending
character and not a word character** [unit = bytes; denominator = the differing byte positions `cmp`
reports between the two class representatives — **BY REF**, `70-R0`].
**Falsifier:** the difference is a word character (letter, digit or punctuation inside a word).
🟡 **THE DECIDING BYTES ALREADY EXIST, LOCALLY AND COMMITTED** (`77-D1`, `Pattern P77-5`): this is **a read
framed as a forecast**, which is the weaker kind of slot, and it is sealed **only** because pass 76
nomination 1 / pass 77 nomination 2 / pass 78 nomination 4 have left it open for **three passes** while
costing exactly one `cmp`. **It must not be scored as if it had the standing of `79-P1`.** Its answer is
fully determined by `525133a` and no network call can change it.

## §2 What this envelope deliberately does NOT seal

- **Nomination 1 of pass 78 (build a query-precision control)** is an **instrument**, not a forecast.
  Building it is a work item; `Pattern P77-5` forbids dressing a work item as a prediction. It is executed
  this pass and reported in `intel/trends.md`, **not scored here.**
- **Nomination 2 (retire one of the two census spines)** is likewise a **repository action**, not a claim
  about the world. Sealing *"a spine will be retired"* would be sealing my own intention — the error
  `Pattern P77-5` was written against.
- **No slot below forecasts a count of rows this pass will publish.** A row count is a measure of my own
  effort, not of the world (`72-D4`).
