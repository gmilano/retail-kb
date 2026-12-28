---
industry: retail
region: Global
updated: 2026-12-28
---

# Scorecard — Pass 89 (2026-12-28)

> Committed **after** the measurement, in its own commit. `compose/predictions_pass89.md` was
> **never annotated** — it stands as sealed and pushed to `origin/main` before the first research
> search of this pass (`f12191e`, verified `git ls-remote origin main` == local `HEAD` before any
> query ran).

## 🔴 Three HIT, two REFUTED, one HIT that measured nothing — and the vacuous HIT is the finding

**`89-P1` HIT (vacuously), `89-P3` HIT, `89-P4` HIT, `89-P6` HIT. `89-P2` and `89-P5` REFUTED.**

| Slot | Bar | Measured | Verdict |
|---|---|---|---|
| `89-P1` | ≥ 20 of 44 `UNKNOWN` bodies in ≤ 3 causes | **43 of 44 in 3 — but 38 in `C8_OTHER`, the catch-all** | **HIT, and worthless** |
| `89-P2` | ≥ 3 TSVs besides `divergence.tsv` with 2+ slug columns | **1** (`divergence86.tsv`) | **REFUTED** |
| `89-P3` | `pushed_at` resolves for ≥ 25 of 30 | **29 of 30** (README channel: 1 of 30) | **HIT** |
| `89-P4` | **0** regional tokens survive verification | **0 of 16; saturation 100.0 %** | **HIT** |
| `89-P5` | ≥ 3 new verified repos from the global queries | **2** — and neither is retail | **REFUTED** |
| `89-P6` | ≥ 4 of 7 `MULTI` bodies traceable to a slug | **6 of 7** | **HIT** |

🔑 **A 4-of-6 pass is not a good pass here, and `89-P1` is why.** It cleared its bar at better
than double and explained nothing, because **a taxonomy with a catch-all guarantees
concentration**. Pass 86 closed 6 of 6 HIT and called that a bad result — *"a slot whose falsifier
cannot plausibly fire is not a prediction."* **`89-P1`'s falsifier could not fire while
`C8_OTHER` existed.** The value of this pass came from reading the bucket the bar let it ignore,
and from `89-P2`'s refutation.

## `89-P1` — HIT at 43 of 44, and the hit is an artefact of the taxonomy's own residual class

**38 of the 44 landed in `C8_OTHER`.** The four causes that encode `classify7`'s tunable filters —
the 24-line window, the `<= 80` title rule, the `NOTTITLE` exclusion, the title-word requirement —
fired **0, 0, 0 and 0** times. `C2_BEYOND_WINDOW` fired once. 🔑 **Five passes of widening those
filters addressed one body in 44, and now there is a number for it.**

🥇 **The method half worked and is worth keeping.** The taxonomy was derived from `classify7.sh`'s
control flow and **not one of the 44 bodies was opened before the seal closed**, so the causes
cannot have been fitted to the answers. **What failed is the bar's shape, not its honesty.**
=> `Pattern P89-1`: score the catch-all separately and exclude it from any concentration bar.

**Reading the 38 answered the real question.** 21 of 38 (55.3 %) **are not licence grants at all**:
14 GitHub licence-**template parameter files** (`YEAR: 2026` / `COPYRIGHT HOLDER: …`, 43–64 bytes),
3 `NOTICE` files, 4 bare copyright notices. **The `UNKNOWN` residue is a corpus-membership
problem, not a classification problem.** Seven are explicitly proprietary or source-available —
including one in Spanish, which is how the LATAM blind spot in `intel/market.md` was found.

## `89-P2` — REFUTED at 1, and the refutation vindicates the narrow repair it doubted

Bar ≥ 3 besides `divergence.tsv`; measured **1**, `divergence86.tsv` — the same instrument's
earlier output. **The slot was sealed on the suspicion that nomination 2's one-file repair was
too narrow. It was not.** The repair is paid: `family_diff3.tsv` is committed beside p87's, which
is left exactly as published, and the `88-G2` regression control passes — `(frappe/hrms, MIT)`
appears **twice** in `family_diff2.tsv` and **zero** times in `family_diff3.tsv`, while
`frappe/frappe-ui` keeps its MIT.

🥇🥇 **And the decomposition of the refutation produced the pass's largest finding.**
`88-G2` measured the mis-attribution at **11 of 137 (8.0 %)** by reading rows. Asking instead
*"is the `recorded` value on the slug's own row in the file this table cites?"* gives
**67 of 137 (48.9 %)** — against **0 of 63** for the role-aware rebuild. **Pass 88 wrote 102 cells
back on that table.** Worked case: `LimeSurvey/LimeSurvey ⇥ LGPL ⇥ agpl_v3.tsv`, where that
headerless file's `LimeSurvey` row reads `LICENSE ⇥ BSD ⇥ 0 ⇥ AGREE` and contains no `LGPL`.
=> `Pattern P89-2`.

🔑 **Stated as a gap rather than a claim: 13 of the 56 retired pairs trace to the two multi-slug
tables; the other 43 come from single-slug tables and this pass did NOT establish why.**
Nominated for pass 90 rather than attributed to role binding.

## `89-P3` — HIT at 29 of 30, and scored at 29 because a control caught the thirtieth

`pushed_at` resolves for **29 of the first 30** foundations slugs; the README copyright-year
channel managed **1 of 30**. **A 29× difference settles `88-G3`: build the staleness detector on
`pushed_at`.** 26 of 29 pushed within 12 months; the stalest published foundation is
`journeyapps/zxing-android-embedded` at **28 months** (5,930★).

🔴 **`89-D8` — the first run reported 30 of 30, and that was the instrument counting its own
errors as successes.** `pytorch/torchrec`'s API **error object** (`{"message": …`) is neither empty
nor `"null"`, so the resolved-count filter accepted it and the staleness arithmetic printed
**"24324 months."** Same family as media's `187-D3`: a figure computed inside the success branch.
Fixed by requiring `^20[0-9][0-9]-[0-9][0-9]-[0-9][0-9]T`. **The slot is scored at 29.**

🥇 **The thirtieth explained a line this KB has carried unexplained.** `repos/foundations.md:42`
says *"`search/repositories` returns nothing for this live repo."* It is a **rename**: `raw`
follows one, `search` does not, so **`raw` 200 + `search` 422 is a rename signature**. Four of the
first 50 slugs fire it, confirmed by star carry-over — including
`great-expectations/great_expectations` → **`fivetran/great_expectations`** (12,011★), an
acquisition this KB's tables had not noticed. => `Pattern P89-3`.

## `89-P4` — HIT at 0 of 16, the seventh consecutive saturation, and this time it is paired

Bar **0**; measured **0 of 16**, saturation **100.0 %**, both positive controls `HELD` (`Odoo` 16
files, `medusajs` 20) and both negative controls `NEW` before the verdict was read. Word
boundaries throughout, because `grep -ri Grab` matches the verb and **over-reporting `HELD` is the
direction that flatters this slot**.

🔑 **The slot was sealed with the note that its falsifier costs nothing to lose. That is still
true, and pairing it with `89-P5` is what made it informative** — see below.

## `89-P5` — REFUTED at 2, and the two that verified were deliberately not published

Bar ≥ 3 new-and-verified; **2**: `usestrix/strix` (Apache-2.0, 82,891★) and `langchain-ai/openwiki`
(MIT, 18,488★). Both verify. **Neither is retail** — a penetration-testing agent and an
agent-documentation CLI, surfaced because a *retail* query returned general AI roundups.
**They are recorded in `intel/trends.md` and deliberately NOT written into `agents/top.md`:
fewer real rows beat padding, and a security agent in a retail agent table is padding with a
verified licence attached.**

🥇 **`89-P4` HIT at 0 and `89-P5` REFUTED at 2 is the separation no earlier pass measured.** Six
passes demoted "the mandated queries" as one channel. **They are two**: the regional queries are
saturated, and the global queries are not spent — they returned **six repositories published this
pass after their grant files were read**, plus the scoped-MIT and README-badge findings.

## `89-P6` — HIT at 6 of 7, after an instrument narrower than its own bar nearly lost it

Bar ≥ 4 of 7; measured **6**. The seventh, `meilisearch__LICENSE`, records the **owner only**.
Corpus-wide, slugs recover for **344 of 377 bodies (91.2 %)**, naming **311 distinct
repositories**. 🔑 **Four passes of narrative about licence cardinality were actionable all along;
the next pass can edit named rows.**

🔴 **`89-D5` — the first instrument read filenames only and returned 3 of 7, a REFUTED verdict
from an instrument narrower than its sealed rule** (*"from the filename **or from a sibling TSV in
the body's own instrument directory**"*). **Scoring that would have been scoring against a rule
this pass did not seal.**
🔴 **`89-D6`, nested inside the fix: `[^\n]` in a POSIX bracket expression is not "any character
but newline" — it is "not a backslash and not the letter `n`".** The lookup therefore forbade the
letter n, recovering `stateset/stateset-icommerce` (branch `master`) and silently missing
`elastic/elasticsearch` and `ejosterberg/opensalestax-medusa` (branch `main`). **1 of 3, and the
two misses looked exactly like absence.** Corpus recovery **80.4 % → 91.2 %**.

## Nine defects, and the controls printed seven of them before any data was touched

| Id | Defect | Caught by |
|---|---|---|
| `89-D1` | `grep -c` prints `0` **and** exits 1, so `$(grep -c … \|\| echo 0)` is `"00"` — and the damage was a **wrong cause**, not a crash: `C1_EMPTY` reported as `C7` | fixture, at seal time |
| `89-D2` | **Three negative assertions passed while the instrument read no file at all** | fixture, at seal time |
| `89-D3` | The residue taxonomy called the **OpenLDAP Public License proprietary** because BSD-style notices say *"All rights reserved"* | reading the class members |
| `89-D4` | A duplicate-content count read as a double-count — **35.5 % claimed, 2.1 % real, a 17× overstatement** | asking what the most-duplicated body was (the **GPL-3.0 text, in 45 repositories**) |
| `89-D5` | Instrument implemented half its own sealed rule; would have scored `89-P6` REFUTED | re-reading the seal before scoring |
| `89-D6` | `[^\n]` as "any character but newline" in a bracket expression | a 1-of-3 result where the 2 misses looked like absence |
| `89-D7` | **`87-D1` in a new costume**: `owner/repo` and `dir/file.tsv` are the same shape; 26 of 6,625 pairs keyed by a file path | `89-P2`'s third candidate table |
| `89-D8` | Channel test counted its own API errors as successes — `30 of 30` reported, `29 of 30` true | a staleness figure reading "24324 months" |
| `89-D9` | A **four-spelling** grant-file probe nearly published two Apache-2.0 repos as unlicensed — `gs1/…` ships **`LICENCE`**, `zxing-android-embedded` ships **`COPYING`** | re-probing published rows at 15 spellings |

🔑 **`89-D4` is the one worth carrying.** It was a *finding*, written in confident language, that
survived long enough to be nearly published: *"the denominator over-counts by 134."* **It is wrong
because 45 repositories shipping byte-identical GPL-3.0 are 45 real grant files.** The true
double-count — the same repository stored twice under this corpus's two competing filename
conventions — is **8 files (2.1 %)**. **Nothing caught it but looking at what the duplicate
actually was.**

## What this pass committed to and did

- ✅ **Role-aware pairs regenerated and committed as a file** — `compose/code/p89-role-key/`
  holds `recorded3.tsv` (6,643 pairs), `roles.tsv`, `family_diff3.tsv` (63 rows, 0 unresolvable
  citations), `retired.tsv` (56) and `provenance89.tsv`. **p87's table is left exactly as
  published.** Passes 87 and 88 published a diff over the broken key; this one re-derived it.
- ✅ **All eight mandated queries run once** — four global, four regional — **and every region's
  return written down, including the ones that returned nothing new.**
- 🔴 **`gmilano/retail-kb` still ships no licence file for its own ~23,000 table rows — 26th
  pass.** Blocker named; the owner's decision, not this pass's to take.
- ✅ **`dbt-snowplow-utils` not re-nominated** — `88-G4` closed it.

---

## 🔴 `89-D10` — a convention of this KB broken by the pass that re-measured it, in its own commit

**This scorecard was committed in the SAME commit as the ingest (`495b845`), not in its own.**
Retail's convention — measured from this tree at seal time and written into
`compose/predictions_pass89.md`'s own convention table — is *"scorecard in
`compose/predictions_passNN_scored.md`, **separate commit**, after the measurement"*, and pass 88
honoured it (`955c8c0 score: pass 88 …` stands alone).

**What still held, and is verifiable:** the seal was committed alone in `f12191e` **before the
first research search**, `git ls-remote origin main` was checked equal to local `HEAD` before any
query ran, and `git diff f12191e 495b845 -- compose/predictions_pass89.md` is **empty** — the seal
was never annotated. **The ordering guarantee that matters is intact; the packaging convention is
not.**

🔑 **Recorded here rather than fixed, because the commit is pushed and rewriting published history
is not a repair.** The note is in the file pass 90 will read. **This pass spent nine defect ids on
instruments and then broke a convention it had itself written down twelve hours earlier in the
same repository — which is the ordinary way conventions are lost: not by disagreement, but by a
curator who measured them and then did not re-read their own table before committing.**
