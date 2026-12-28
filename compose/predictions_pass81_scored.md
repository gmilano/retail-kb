---
industry: retail
region: Global
updated: 2026-12-28
---

# Scorecard — Pass 81 (2026-12-28)

> Scores `compose/predictions_pass81.md`, which was committed in its own commit (`cd05a15`) and pushed
> **before the first research search**. The seal is never annotated; this file is the only place outcomes
> are recorded. Every slot is scored against **the falsifier as written**, not against a reading chosen
> afterwards.

| Slot | Bar as sealed | Measured | Verdict |
|---|---|---|---|
| **`81-P1`** | `agent-central-mcp`'s `package.json` `license` field is **not** `MIT` *(transcribed verbatim from pass 80 § 11)* | **`"license": "MIT"`** | 🔴 **REFUTED** |
| **`81-P2`** | **≥ 3** of D81's 41 name a covering noun other than *the Software* | **1** | 🔴 **REFUTED** |
| **`81-P3`** | **≥ 5** of G81's 165 rows are AGPL-3.0 bodies | **65** | 🟢 **HIT** (13×) |
| **`81-P4`** | **≥ 3** of D81's 41 have a dominant source extension absent from pass 80's six | **10** | 🟢 **HIT** |
| **`81-P5`** | **all 4** regions yield a 2026-dated retail-AI regulatory or adoption development | **4 of 4** | 🟢 **HIT** |

**3 HIT · 2 REFUTED.**

## `81-P1` — REFUTED, and the refutation is the pass's best result

The falsifier as sealed: *"the manifest says `MIT` (the substitution was then deliberate or at least
consistent)."* **It says `MIT`. The falsifier fired exactly as written, and its stated consequence holds.**

The seal recorded that the deciding bytes did not exist in this KB; they were fetched this pass (2,123 B,
HTTP 200, md5 `6a294d12ac77b2afc62bd6f68fc64818`, identical on `main` and `master`). **The same file
contains stronger evidence for the falsifier's own conclusion than the bar could have produced**:
`"check:metadata": "node scripts/check-metadata.mjs"` runs as the first step of `ci`, and that script is in
the tree. **The substitution is deliberate.** Two further facts the bar could not reach: `"private": true`,
and `registry.npmjs.org/agentcentral-mcp` returns `{"error":"Not found"}` on an **open** channel — the
`license` field the bar rested on is published to nobody.

⚠️ **Scored REFUTED without hedging.** The bar was pass 80's, transcribed verbatim and not moved, and it was
wrong. **That a refuted prediction produced the better finding does not convert it into a HIT.**

## `81-P2` — REFUTED at 1 against a bar of 3

Falsifier: *"2 or fewer do — in which case `agent-central-mcp` is close to unique in this KB and the
covering noun is a curiosity, not a class."* **Measured 1. The falsifier's reading is adopted: it is not a
class.**

⚠️ **The honest accounting of how 1 was reached.** The first run reported **2**. The second was
`Vortx-AI/eudr-plugin`, whose `(the "License")` is **Apache-2.0's own boilerplate defined term**
(`81-D2`) — a false positive in this pass's own reader. **Correcting a defect in this pass's instrument
moved the result further from the sealed bar, not closer**, and it is reported that way.

🔑 The publishable result is the **join** of the covering-noun axis with the extension census
(`Pattern P81-1`): of 41, **35 agree (grant says software, repo ships code), 1 agrees in the other
direction, and 5 disagree**. The two repositories that both decline to say *"the Software"* land on
opposite sides — `agent-central-mcp` **under-covers** its cargo, `PROGU223/repairbot-mcp` **covers it
exactly**. **Neither axis alone could have told them apart.**

## `81-P3` — HIT by 13×, and the exposure it was testing for is NOT there

Bar ≥ 5; measured **65 of 165 (39.4 %)**, with two independent axes agreeing **165 of 165**. The sealed
promise that `raw_len` would **not** be used to decide the slot was kept: every row was decided by
`agpl_test_v3.sh` on a fetched body.

🔑 **The slot HIT and the thesis behind it failed, and that is the more useful outcome.** `80-D4` warned
that *"every AGPL repository this KB has ever classified by that rule may be recorded as GPL."* Measured:
**all 65 appear in this KB's published content; 63 are described as AGPL on their own row; 1 carries no
licence token; 1 is wrong.** The phrase test was published as **advice** in `repos/foundations.md` and was
never the classifier of record. **Exposure 1 of 65, not 65 of 65.**

**The one real data defect, corrected this pass:** `vicente-da-silva/dcemv`, published as
`GPL-3.0 (34 519 B · d8de517917a5)`, is **AGPL-3.0**. **Also resolved:** `papyrussolution/OpenPapyrus`,
published as `NOASSERTION`, is **AGPL-3.0** (34,187 B).

## `81-P4` — HIT at 10 of 41

Bar ≥ 3; measured **10**. *"Dominant source extension"* was defined in the seal before the census and was
not redefined. **41 of 41 tarballs enumerated, 0 NOT-REACHABLE, 18,239 files after stripping vendored
trees** — the declared enumeration budget was met in full and no member was dropped to make the census
cheap.

🔑 **The strongest case is stronger than the nomination's own:** `chakra-ui/chakra-ui`'s dominant extension
is **`.tsx`, 2,083 files**, while pass 80's list contained `.ts`. **A typed list can be wrong inside a
single language**, which is a harder failure than forgetting a language.

## `81-P5` — HIT, 4 of 4

| Region | 2026-dated development found | Searched |
|---|---|---|
| North America | Colorado AI Act **30 Jun 2026**; California SB 942 and Texas HB 149 **1 Jan 2026** | `AI retail North America 2026 adoption regulation players` |
| EMEA | AI Act Art. 50 transparency **2 Aug 2026**; legacy marking deadline **2 Dec 2026**; Digital Omnibus postponement | `AI retail EMEA Europe 2026 adoption regulation EU AI Act retail` |
| APAC | Singapore **Model AI Governance Framework for Agentic AI, Jan 2026 (rev. May 2026)**; Australia ADM disclosure **10 Dec 2026**; Vietnam PDPL **Jan 2026** | `AI retail APAC Asia Pacific 2026 adoption regulation ecommerce players` |
| LATAM | Mexico **National AI Plan, Sep 2026**; Clara AI Monitor **Nov 2026** retail AI spend **30.9 %**; Brazil's AI bill **deferred, window closed Aug 2026** | `AI retail LATAM Latin America 2026 adoption regulation comercio electrónico Brasil México` |

⚠️ **Scored honestly where it is weakest:** LATAM's *regulatory* item is a **dated non-event** (a bill that
did not pass) plus a **plan**, not a statute. The slot as sealed said *"regulatory **or adoption**
development"*, and LATAM's adoption figure is the best-based of the four regions — so it is a HIT on the
bar as written, and the weakness is stated rather than smoothed over.
⚠️ **Channel bound: `WebSearch` is US-only in this harness**, so no null regional result in this pass is
evidence of absence.

## Work items from seal § 6 — status

| # | Item | Status |
|---|---|---|
| 1 | `git rm compose/code/p73-ellipsis-class/norm_final.tsv` | 🟢 **DONE.** Three passes of nomination discharged by deletion. |
| 2 | EU AI Act date — **pre-committed**: mark NOT CITABLE if no reachable primary source | 🟢 **RULE HONOURED.** All four candidate primary sources **403**. The **13 claim lines** are marked NOT CITABLE in `intel/market.md`. 🔑 **And the measurement refuted the nomination:** 265 lines match the date string, **127 are this KB's own provenance stamps** — the naive grep remedy would have corrupted the audit trail. This KB publishes **both** dates correctly and always has. |
| 3 | `152-R0` | 🪦 DECLINED, 49th pass. |
| 4 | No licence file for this KB's own table rows | 🪦 **UNPAID, 36th pass.** Not fixed this pass either. |

## Defects recorded against this pass — seven, four in its own code

| ID | Defect | Printed by |
|---|---|---|
| **`81-D1`** | self-name matched anywhere in the first 40 lines → **every MPL-2.0 body called AGPL**; this KB's own documented trap, in new code | control `C7`, **before any measurement; declared in the seal** |
| **`81-D2`** | Apache-2.0's `(the "License")` read as a covering-noun swap | reading the body |
| **`81-D3`** | `(the Software)` **unquoted** reported as having no defined term | the family cross-tab |
| **`81-D4`** | the axis join **silently dropped 3 of 41 rows**; cells summed to 38 | **summing the cells** |
| **`81-D5`** | *"does the grant say software"* satisfied by **BSD-2-Clause's warranty disclaimer** | reading the family first |
| **`81-D6`** | the `81-D1` patch anchored to the first line → **8 of 65 AGPL bodies missed** | the second axis **disagreeing** |
| 🔴 **`81-D7`** | an unanchored `str.replace()` in a tidy-up **rewrote a row in pass 80's closed channel table** — an edit to history in an append-only file. Pass 80's row restored verbatim. | **the rule that deletions across the eight content files must be 0** |

✅ **Controls 21/21 at seal time**, including `C8`: **`agent-central-mcp` is a MEMBER of D81, not its seed** —
this pass's answer to `P78-5`, the defect that refuted `80-P1`.

## What this pass refused to claim

- **No tier claim from a stratum.** Both populations were emitted by committed rules over a pinned blob.
  Pass 82's bar is deliberately set **below** this pass's stratum rate (12 of 722, where 3.0 % of 722 is 22)
  for the same reason.
- **No "the gate reports 0" claim.** None was made.
- **No claim that the byte count identifies a licence**, despite length correlating strongly in the GNU band
  — the correlation is published as a **measurement with its error rate** (2 of 131 in-band AGPL would be
  mis-called), never as a method.
