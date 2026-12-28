---
industry: retail
region: Global
updated: 2026-12-28
---

# Scorecard — Pass 78 (2026-12-28)

> Scores `compose/predictions_pass78.md`, which was sealed in its own commit (`db91e18`) **before the first
> research search of this pass**. The envelope is never annotated; this file is the only place outcomes are
> recorded. **4 HIT · 2 REFUTED** — and the single most important line in this file is that **two of the
> four HITs carry a REFUTED rationale**, which is the second consecutive pass that has happened.

## Summary

| slot | subject | bar | measured | verdict |
|---|---|---|---|---|
| `78-P1` | rows carrying an unpublished suffixed grant file | ≥ 12 repositories | **7** | 🔴 **REFUTED** |
| `78-P2` | genuinely-new retail/commerce agent repositories | ≥ 8 | **16** | ✅ **HIT** |
| `78-P3` | named, dated Brazilian AI instrument from a PT query | ≥ 1 | **1** | 🟡 **HIT, rationale REFUTED** |
| `78-P4` | distinct owners across the suffixed family | ≥ 3 | **7** | ✅ **HIT** |
| `78-P5` | source naming a changed AI Act transparency date | ≥ 1 | **several** | ✅ **HIT** |
| `78-P6` | non-GitHub host answering `curl -sI` with non-403 | ≥ 1 host | **1** (`www.apache.org`) | 🟡 **HIT, and it corrects a 17-pass note** |

## `78-P1` — REFUTED, 7 against a bar of 12, and the sample was enriched by construction

- **Bar:** ≥ 12 of the 1,418 rows carry a suffixed grant file this KB has never published.
  **Measured: 7 repositories / 9 grant files. Falsifier (11 or fewer) triggered.**
- **Channel integrity:** **7,090 requests, 12 × HTTP 200, 7,078 × HTTP 404, zero other statuses.** `C1`
  returned 200/200 on `spruceid/isomdl` and was re-verified **inside `probes.tsv`**; `C2` returned 404.
  **The probe was sound and the bar was simply wrong.**
- 🔴 **Why it was wrong, measured:** **2 of the 7 hits lie inside the first 120 rows pass 77 sampled, and
  they are exactly the 2 pass 77 found.** Sampled stratum **1.667 %** (2/120), unsampled stratum
  **0.385 %** (5/1,298), whole corpus **0.494 %** (7/1,418). **Stratum ratio 4.33×; point-estimate
  overshoot 3.38×** against the nomination's stated safety provision of **2×**.
- **The nomination named this exact risk** — *"survives the first-120 sample being unrepresentative in the
  favourable direction"* — **and under-provisioned for it by 1.7×.** ⇒ `Pattern P78-5`.
- 🔑 **A refuted bar that produced the pass's best finding.** Reading the 7 showed the family is **not what
  it was named**: `DaneSlattery/hx711` carries **GPL-3.0 + Apache + an unfilled-template MIT**, and
  `stateset/stateset-icommerce` carries three files too. ⇒ `Pattern P78-6`.
- **Also measured:** `LICENSE-BSD` and `LICENSE-MIT.md` returned **zero 200s over 2,836 requests** — **40 %
  of the sealed probe set is dead in this corpus.**

## `78-P2` — HIT, 16 against a bar of 8

- **Bar:** ≥ 8 new slugs against the **1,817** published at `619e921`. **Measured: 16 published to
  `agents/top.md`**, all absent from that set, all licences read at the bytes, all rows generated (`C4`).
- **The instrument that produced them is the finding** (⇒ `Pattern P78-1`): `topic:agentic-commerce`
  returns **1,701 repositories**, while the keyword sweep this KB has used since pass 64 returned **124
  rows, 34 already published, and a majority not retail** (`pyenv/pyenv`, `feralinteractive/gamemode`).
- **Not scored as a forecast of the world** — 8 was a low bar against a tier of 1,701. **The slot measured
  the KB's reach, and the reach improved because the query did.**

## `78-P3` — HIT on the bar, RATIONALE REFUTED in the same run

- **Bar:** ≥ 1 named, dated Brazilian AI-regulation instrument from a Portuguese-language search.
  **Measured: `PL 2338/2023`** — Senate Dec 2024, Chamber since Mar 2025, no article in force as of
  17 Aug 2026. **HIT.**
- 🔴 **The rationale sealed with it is false.** The slot's stated premise was that *"the language of the
  query, not the availability of the fact, produced [pass 77's] gap."* **This pass's ENGLISH LATAM search
  returned `PL 2.338/2023` as well, in the same run.** And the LATAM open-source artefact
  (`codespar/mcp-dev-latam`, MIT, 280★, Pix + NF-e) was found by an **English topic query**, not by
  Portuguese at all.
- **What Portuguese did add, honestly:** depth, not existence — that **LGPD, the CDC and CONAR** are what
  bind a Brazilian retailer *today*, and a **contested** report of an urgency regime approved
  **16 Dec 2026** (one source against two reporting committee stage; **recorded as contested**).
- 🔑 **The transferable correction:** pass 77's gap was not linguistic. **The variable that changed is that
  the search was run again.** ⇒ `Pattern P78-7`. **Marked 🟡 rather than ✅ for that reason alone** —
  the bar is met and the model behind it is not validated.

## `78-P4` — HIT, 7 against a bar of 3, with perfect dispersion

- **Bar:** ≥ 3 distinct owners across the `78-P1` numerator. **Measured: 7 owners over 7 repositories —
  no owner contributes two.**
- **The two readings hold simultaneously, which is unusual and is the point:** the suffixed family is
  **corpus-wide** (not one house's convention — the falsifier would have shown ≤ 2 owners) **and rare**
  (0.494 %). Written as a separate slot from `78-P1` under `67-D1` precisely so that "how many" and "how
  spread" could not be fused into one verdict — **and they resolved in opposite directions.**

## `78-P5` — HIT, and the KB's standing date was wrong in a way that matters today

- **Bar:** ≥ 1 source dated 2025/2026 naming a proposed change to an AI Act transparency obligation date.
  **Measured: several, in agreement.**
- **The substance:** Art. 50 transparency duties took effect **2 Aug 2026 and were NOT delayed**. The
  Digital Omnibus delayed **high-risk** to **2 Dec 2027** (Annex III) / **2 Aug 2028** (Annex I), and
  granted one carve-out — **machine-readable marking of AI-generated content under Art. 50(2), to
  2 Dec 2026, for systems placed on the market before 2 Aug 2026**.
- 🔴 **That grace period expired 26 days before this pass.** `intel/market.md` had carried Article 50 at
  "August 2026" since pass 14. **Corrected.** An EMEA retail client generating AI marketing content is
  **past a deadline today**, not approaching one. Closes pass 77 nomination 6.

## `78-P6` — HIT, and it retires a source-limit note repeated for 17 consecutive passes

- **Bar:** ≥ 1 **non-GitHub** host returning a non-403 status to `curl -sI`.
  **Measured: `https://www.apache.org` → 200.**
- **Measured beside it:** `raw.githubusercontent.com` → 200; `odoo.com`, `erpnext.com`, `medusajs.com` →
  **403 `connect_rejected`, "this session's network settings don't allow this host"**.
- 🔑 **The standing note blamed the wrong axis.** *"`curl -sI` is 403 for everything"* has been carried
  since pass 62 and was logged by pass 77 for the 16th time. **The refusal is a host allowlist applied at
  connect time, for any method.** ⇒ `Pattern P78-8`. **Cost of the misattribution: seventeen passes of not
  using `-sI` on the hosts where it works.**
- **Marked 🟡 only because the slot was designed to be winnable** — the seal recorded the 200 on
  `raw.githubusercontent.com` at seal time and therefore scoped the bar to a *non-GitHub* host to keep it
  genuinely open under `74-D1`. **The bar was honest; the finding is larger than the bar.**

## §2 Controls — all five held

| control | assertion | outcome |
|---|---|---|
| `C1` | `spruceid/isomdl` returns 200 for both halves | ✅ 200/200, re-verified inside `probes.tsv` |
| `C2` | an impossible path 404s | ✅ 404 |
| `C3` | figures computed after the loop, from disk | ✅ `count.sh`, outside every success branch |
| `C4` | no published row typed from memory | ✅ all rows from `verified_rows.tsv` |
| `C5` | status read from the **last** `HTTP/` line | ✅ `awk '/^HTTP\//{c=$2} END{print c}'` |

**`C2` earned its place this pass:** 7,078 of 7,090 probes returned 404, and without a negative control a
proxy answering 200 to everything would have been indistinguishable from a corpus-wide finding.

## §3 Work items paid (struck from §1 as reads, per `77-D1`)

1. 🔴 **The two-spine debt — NOT paid, and now 2 passes open.** This pass pinned `norm_final.tsv` because
   the sealed bar named it, which **deepens** the problem: `norm_final_v2.tsv` still sits beside it.
   Re-nominated as pass 79 nomination 2. **Declared in the envelope as `78-D0` before the fact.**
2. 🔴 **The one byte between the two MIT fingerprints — NOT paid, 3 passes open.** The bodies are already
   committed; it costs one `cmp`. Re-nominated.
3. ✅ **`gh api repos/{slug}` 403** — confirmed and recorded as a bound on every absence claim this pass.

## §4 Defects — three, all declared or caught before publication

- **`78-D1`** — an 8-spelling licence probe omitting **`license.md`** reported **4** repositories with no
  grant file; the true figure is **3** (`bagisto/nextjs-commerce` carries `license.md`, holder
  *Vercel, Inc.*). **A 33 % overstatement of an absence claim, corrected before publication.** Second
  consecutive pass in which a spelling list was the defect.
- **`78-D2`** — GitHub's search tokeniser broke three multi-word queries (`demand forecasting` → `on-demand`;
  `inventory management` → `version management`); `OR` did not restrict. **Caught by eye, not by a control.
  No query-precision control exists in this KB.** ⇒ pass 79 nomination 1.
- **`78-D3`** — the background launcher reported **exit 1 while the sweep ran correctly** (a progress
  `wc -l` against a reset cwd). 7,090/7,090 rows were written. **A false failure costs as much as a false
  success**: recorded so the next pass does not re-run 7,090 requests on a healthy instrument.
