---
industry: retail
region: Global
updated: 2026-12-28
---

# Scorecard — Pass 86 (2026-12-28)

> Written **after** the measurement, in a **separate commit** from both the seal
> (`compose/predictions_pass86.md`, `6869595`) and the ingest (`007b192`). `83-P6` was written to catch
> a pass that printed its verdict in the same commit as its claim; passes 83, 84, 85 and 86 all hold.
>
> **The seal is never annotated.** Every figure below is read from a committed file in
> `compose/code/p86-submodule-grants/`; none is typed from memory. Where a figure was typed by hand it
> was **wrong**, and that is recorded as `86-D9`.

| Slot | Bar as sealed | Measured | Verdict |
|---|---|---|---|
| **`86-P1`** A | ≥ 1 of 133 submodules non-permissive | **56 of 128 distinct (43.8 %)** | 🟢 **HIT** |
| **`86-P1`** B | ≥ 100 of 133 stanzas resolve to a GitHub slug | **130 of 133 (97.7 %)** | 🟢 **HIT** |
| **`86-P2`** | ≥ 2 corpus spellings absent from the 26-list | **24** (of 37 strictly file-shaped) | 🟢 **HIT** |
| **`86-P3`** A | ≥ 4 of 5 `?` rows reproduce `NONE` | **4 of 5**, and all four **exist** with live refs | 🟢 **HIT** |
| **`86-P3`** B | `qmark_reread_corrected.tsv` still reads LGPL | **it does** | 🟢 **HIT** |
| **`86-P4`** | `last_industry: retail` on the branch **and** ≥ 1 ahead | **`retail`**; **1 ahead, 0 behind** | 🟢 **HIT** |
| **`86-P5`** | ≥ 2 of 4 regions yield a new 2026-dated placeable finding | **2 of 4** (EMEA, LATAM) | 🟢 **HIT** |
| **`86-P6`** | ≥ 1 permissive bearer vendoring a restricted submodule | **3 bearers, 17 edges** | 🟢 **HIT** |

## 🔴 Six of six HIT — and that is a finding about the BARS, not about the pass

**This is the first all-HIT pass in retail's recorded history, and it should not be read as a good
result.** Two of the eight clauses HIT by margins that say the bar was not a real test:

- **`86-P1` clause A** asked for **≥ 1** and got **56**. A bar met **56×** over was never going to lose.
  The honest version was a **rate** — *"≥ 20 % of resolvable submodules are non-permissive"* — which
  would still have HIT (43.8 %) but would have been capable of losing.
- **`86-P2`** asked for **≥ 2** and got **24**.

**Only `86-P5` HIT at its bar exactly (2 of 4), and only `86-P1` clause B was a genuine coin-toss** — it
was sealed at 75.2 % against a real prior about relative paths and self-hosted remotes, and came in at
97.7 %, so even that one was looser than it read at seal time.

🔑 **Nomination for pass 87's seal discipline: a slot whose falsifier cannot plausibly fire is not a
prediction, it is a measurement wearing a prediction's clothes.** `86-P1` clause A was inherited
**verbatim** from pass 85's §12 — and inheriting a bar verbatim inherits its weakness too. **Pass 85
wrote `≥ 1` because it had no prior; pass 86 had no such excuse once the first ten probes had returned.**

## `86-P1` — HIT on both clauses, and clause B was the one with a real prior

**[unit = submodules; denominator = 133 stanzas / 128 distinct GitHub slugs]**

**Clause A.** 56 of 128 distinct submodule slugs are non-permissive or carry no grant: 16 GPL, 16 AGPL,
13 Snowplow Limited Use, 5 no-grant-file-at-45-spellings, 2 Elastic License 2.0, 2 CC, 1 Snowplow
Personal & Academic (**non-commercial only**), 1 ODbL. Raw: `census86.tsv`.

**Clause B.** 130 of 133 stanzas resolve to `owner/repo`. The three that do not are
`gitlab.com/libeigen/eigen`, `framagit.org/PanierAvide/YoHours`, and
`git@innoshop.work:shopplugins/PartnerLink.git` — the last **SSH-only on the vendor's own host and
unauditable from this session** (`86-G3`).

🔴 **The seal's pre-emptive correction was the most valuable thing in it.** The inherited nomination
stated its denominator as *"the 133 stanzas **already committed** in `gitmodules.tsv`, whose `url =`
lines resolve to slugs."* **The `url =` lines were never committed** — `gitmodules.tsv` records
`slug status bytes submodules first_path`, and `grep -rn 'url = ' compose/code/` returned nothing.
**The inherited probe set had no input.** Verified at seal time, with no network, and the 29 bearer
bodies were re-fetched as step 1 instead. **A denominator asserted before the probe is written is
`Pattern P84-6` arriving one step earlier than it ever has.**

## `86-P2` — HIT at 24, and the slot found the defect that was costing the pass its own answers

🔑 **`LICENSE-2.0.txt` occurs 6 times in this KB's prose and 0 times in its sealed probe — and it cost
this pass 11 false "no grant" readings out of 16** before the expanded sweep caught it. **This is
`85-D1` reproducing inside the instrument written to fix `85-D1`.**

Also absent from the 26-list: `LICENSE.TXT` (21 occurrences), `LICENSE-EE` (11), `NOTICE.md` (8),
`LICENSE-APACHE-2.0` (7), `COPYING.LGPL` (6), `LICENSE.AGPL.txt` (6), `LICENSE_SOURCE` (6),
`LICENSE_RELEASE` (6), `LICENSE-AGPL-3.0` (6), `LICENSE.rst` (5), `LICENSE-BSD` (5).

🟢 **The pre-registered embarrassment did its job.** The seal named this slot as the one that could make
the pass look bad and said what result would indict the instrument: *"a count above ~60 distinct tokens
indicts the regex, not the probe list."* **The loose filter returned 123.** It was read as a broken
instrument within one command instead of being published as a finding. => `Pattern P85-8`, holding for
a second consecutive pass.

## `86-P3` — HIT on both clauses, and clause B is about this KB's own data

**Clause A:** 4 of 5 reproduce `NONE` at **45** spellings, and `existence.sh` confirms all four **exist**
with live refs (2, 2, 4,333, 2). They are **unlicensed, not absent** — the relabel is published.

**Clause B:** `qmark_reread_corrected.tsv` still records `woocommerce/woocommerce` as **LGPL**.
🔑 **Pass 85 found that defect, wrote it up in two files, and left the wrong value in the
machine-readable artefact a later pass would read.** => `Pattern P86-5`, and nomination (2) for pass 87.

## `86-P4` — HIT, and the `85-D3` procedure held

`git show origin/claude/ecstatic-mccarthy-rw9hhi:rotation.json` → **`last_industry: retail`**, `next: 6`.
`git rev-list --left-right --count origin/main...origin/<branch>` → **0 behind, 1 ahead.**

🟢 **Each ref was fetched in its own command and each exit status was read**, per `85-D3` — where a
malformed `git fetch origin <branch> origin main` printed `fatal:`, left `origin/main` stale, and
produced a confident `ahead=5` for a branch that was 1 ahead. **Both fetches were clean this pass.**
`Pattern P83-6` holds: the bar's success condition is inside this session's write scope, and it has now
**HIT three times running** in its corrected form.

## `86-P5` — HIT at exactly its bar, and the reversal is the result

**2 of 4** regions yielded a new 2026-dated placeable finding. **EMEA**: Art. 50 **deployer** duties for
emotion recognition and biometric categorisation (both **0** prior occurrences), **€15 M / 3 %** penalties
(**0**), the **European Data Protection Supervisor** as enforcer (**0**). **LATAM**: `Abes` naming
**retail** as an unanalysed sector of PL 2338 (**0**), fines at **2 % of global group revenue** (**0**),
Mexico's **mandatory certification** for high-risk systems (**0**). **NA** and **APAC** returned 100 %
held tokens and are published as researched nils with their grep counts attached.

🔑 **The mandated query returned 100 % already-held tokens in all four regions.** Both findings came from
a **second, regulation-specific probe**. **The channel was never saturated; the sampling was** — and the
figure that said otherwise described the sampling (`Pattern P85-6`, confirmed from the other side).

🟢 **Reversing the bar changed what the pass did.** Pass 85's bar HIT when the sweep found nothing, so a
lazy sweep and an empty channel scored identically. This one can only HIT if something is found, so the
instrument's failure and the prediction's failure point the same way. => `Pattern P86-6`.

## `86-P6` — HIT, and it is the slot that answers the engagement question

**3 bearers, 17 divergent edges.** `snowplow/snowplow` (Apache-2.0) over 15 restricted submodules;
`python-escpos/python-escpos` (MIT) over `escpos-printer-db` (**CC**); `momotech/LinkWork` (Apache-2.0)
over `linkwork-backend` (**no grant file, no README grant**).

🔴 **The scope limit sealed in advance is kept in the published text.** Vendoring is not automatically a
derivative work; build coupling decides; **no probe this pass read a build file.** Published as
*"a grant divergence exists and must be reviewed"*, **not** as infringement. `86-G1` is open, it is legal
rather than measurable, and resolving it is **nomination (1) for pass 87** with its bar, falsifier, probe
set and four controls already written verbatim in `intel/trends.md` §12.

## Defects, and which were printed by a control

| Id | What | Caught by |
|---|---|---|
| **`86-D1`** | A case-sensitive bash glob `*url*=*` on a **case-INSENSITIVE** git config key. `ZoneMinder/zoneminder` writes `Url =`; the stanza was dropped and the parse returned **132 of 133** | 🟢 **a control** — the C3 denominator assertion |
| **`86-D2`** | Relative `url = ../x.git` resolves against the **superproject** remote (`o/r` → `o/x`); the normaliser filed **2 live GitHub slugs as NONGITHUB** | 🔴 the data |
| **`86-D3`** | `NONE_AT_26_SPELLINGS` is 26 consecutive 404s — **which is also exactly what a deleted repository returns.** Re-probed: **15 of 16 exist** with live refs; 1 does not | 🔴 the data |
| **`86-D4`** | The **corrected** 26-spelling list still missed `LICENSE-2.0.txt`: **11 false "no grant" readings in 16** | 🔴 the data (a suspicion about a well-known project) |
| **`86-D5`** | A grant can live in **prose in a README and in no file at all** (`snowplow-rdb-loader`, 1,660 refs) | 🔴 the data |
| **`86-D6`** | The loose spelling regex returned **123 tokens**, above the **~60** bar the seal pre-registered as indicting the regex | 🟢 **a control** — the seal's pre-registered embarrassment |
| **`86-D7`** | The strict regex then returned **ZERO** over a denominator known non-empty: `$` anchored **end-of-LINE** on rows whose token ends at a **TAB** | 🟢 **a control** — `Pattern P84-6` forbids a zero before the denominator is asserted |
| **`86-D8`** | **`85-D2`'s own prescribed fix reproduced `85-D2`.** "Title block" over 24 non-empty lines still catches GPL-2.0's preamble recommending the LGPL **by name** at line 15 | 🟢 **a control** — the C4 classifier fixture, because it asserted the **expected family** |
| **`86-D9`** | **2 of 3 hand-typed example cells were wrong against this pass's own census** (`VROOM-Project/vroom` as MIT when it is **BSD**; `ariakit/ariakit` as MIT when it has **no grant file**) | 🟢 **the publication gate**, before the commit; correction published |

🔴 **`168-R1` does not hold, for the THIRD consecutive pass.** **Five of nine** defects were printed by a
control (`86-D1`, `86-D6`, `86-D7`, `86-D8`, `86-D9`); **four** were found by reading the data
(`86-D2`–`86-D5`). The four that escaped share one shape: **each is a case where the probe returned a
well-formed answer that was wrong**, not a crash — `NONGITHUB`, `NONE_AT_26_SPELLINGS`, a 404 that means
"deleted", a filename sweep that cannot see a README. **A control proves the matcher; only a prior about
the world catches a plausible wrong answer.**

🟢 **The single cheapest control was again a sentence.** The seal named `86-P2` as the slot that could
embarrass the pass and said what result would indict the instrument. **`86-D6` and `86-D7` were both
found inside that one slot, within two commands of each other** — exactly as `85-D1`/`85-D2` were last
pass. `Pattern P85-8` is now the highest-yield control this KB has.

⚠️ **`84-D5`'s publication-gate over-reach reproduced again.** The gate flagged **7** header-shaped rows
in this pass's additions; **all 7 are legitimate** — markdown headers with `|---|` separators and real
data beneath, plus deliberate em-dash continuation cells in two-column tables. **Checked rather than
assumed, and recorded as a non-defect.** 🔑 **But the same check found `86-D9`, which was real.** The
gate's false-positive rate is 7/8 and it is still worth running.

## What this pass did not do

- 🔴 **Did not read a single build file.** The grant divergence is proven; the licence consequence is
  not. `86-G1`, **nomination (1) for pass 87**.
- 🔴 **Did not fetch one primary source.** `WebFetch` on non-GitHub hosts has returned `ENOTFOUND` for
  48 passes and was **not attempted**; this is the **49th**. **Every market figure published this pass
  is a search snippet, attributed and not adopted**, stated in `intel/market.md`'s own addendum.
- 🔴 **Did not re-probe the 1,146-slug published tier at 45 spellings.** This pass proved the 26-list was
  wrong **11 times in 16** on a 16-slug sample; the published tier has only ever been swept at 15 and 26.
  **An unknown number of published `?` and `NONE` cells are false.** Nomination (3).
- 🔴 **Did not repair `qmark_reread_corrected.tsv`.** `86-P3` clause B was sealed to *detect* it, and
  detecting is not repairing. **A pass that measures a wrong value and leaves it committed has done
  what it criticised pass 85 for.** Nomination (2) — and it is owed by the pass that wrote this line.
- 🔴 **Did not add a licence file to `gmilano/retail-kb`** — **23rd** pass. The blocker is named in
  `intel/trends.md` §13 and the decision remains the owner's.
