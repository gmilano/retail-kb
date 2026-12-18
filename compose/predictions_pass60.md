---
industry: retail
region: Global
updated: 2026-12-18
---

# Sealed predictions — pass 60

## §0 ✅ SEAL HONESTY, AND THE ORDER DECLARED RATHER THAN CLAIMED

**§0, §1 and §2 of this file were written and committed to disk BEFORE the first `WebSearch` or
`search/repositories` call of pass 60.** §3 (scorecard) and §4–§5 were written after results existed and are
marked as such.

🔴 **Order declared, not flattered.** Pass 59 §0 claimed its pointer was written *"before this repository was
even cloned."* Pass 60 cannot claim that and does not: **the `retail-kb` clone and the `rotation.json` read were
issued in the same batch.** What is true, and is the thing the obligation actually protects, is that
**`rotation.json` was advanced to `next: 6` (travel) and VERIFIED on `origin/main` by `ls-remote` (`d73606e`)
before the first search of any kind.** A weaker claim that is true beats a stronger one that is decorative.

📌 **And the pointer this pass inherited was NOT the one pass 59 left.** Pass 59 advanced to `next: 6`; this pass
read `next: 5`. The intervening `media` pass 124 reset it to 5 on its own close. **Retail was therefore due, the
rotation is working, and pass 58's "stuck rotation" defect has not recurred — but the pointer is a SHARED mutable
cell and no pass's write to it survives the fleet's next lap.** Recorded so no future pass reads its predecessor's
`next:` as evidence of what actually ran.

## §1 Pre-search state, measured in this repository before any search

Measured over the **eight content files only** (`agents/top.md`, `agents/trending.md`, `repos/foundations.md`,
`repos/trending.md`, `verticals/solutions.md`, `intel/market.md`, `intel/trends.md`, `compose/patterns.md`).
**`compose/predictions_pass*.md` are EXCLUDED** — media pass 123's `v10` envelope-exclusion rule, composed with
its `123-O2` (*exclude the envelopes, THEN READ what remains*).

### 1.1 ✅ THE INHERITED NOMINATION SURVIVES THE TRIPLE PROBE — THE FIRST TIME IN THREE PASSES

Pass 59 invented the **TRIPLE PROBE** (statutory/common LABEL + PRACTITIONER vocabulary + REGULATOR/BODY acronym,
take the MAXIMUM) precisely because its own inherited nomination was censused 42 passes deep. Run here on
**mystery shopping / retail audit**, over 20 tokens in three languages:

| Probe kind | Token | Files | Hits | | Probe kind | Token | Files | Hits |
|---|---|---|---|---|---|---|---|
| LABEL | `mystery shop` | **0** | **0** | | PRACTITIONER | `store visit` | **0** | **0** |
| LABEL | `mystery shopper` | **0** | **0** | | PRACTITIONER | `store check` | **0** | **0** |
| PRACTITIONER | `secret shopper` | **0** | **0** | | PRACTITIONER | `on-shelf availability` | **0** | **0** |
| PRACTITIONER | `retail audit` | **0** | **0** | | ES | `comprador misterioso` | **0** | **0** |
| PRACTITIONER | `field marketing` | **0** | **0** | | ES | `cliente misterioso` | **0** | **0** |
| PRACTITIONER | `merchandising audit` | **0** | **0** | | ES | `cliente oculto` | **0** | **0** |
| BODY | `MSPA` | **0** | **0** | | ⚠️ ADJACENT | `store audit` | 3 | 3 |
| ⚠️ ADJACENT | `shelf audit` | 2 | 2 | | ⚠️ ADJACENT | `field audit` | 3 | 3 |
| 🔴 ADJACENT | `planogram` | **6** | **23** | | 🔴 ADJACENT | `auditor` | **7** | **62** |

**The three `store audit` hits pass 59 ordered read were READ, and they are the SAME STRING THREE TIMES** —
`retail execution store audit mobile stars:>=5` → 0 results, quoted into `agents/top.md:164`,
`agents/trending.md:2723` and `compose/patterns.md:371`. 📌 **A recorded EMPTY MEASUREMENT is not a census.** The
KB's own note that the plane was searched and found empty is the strongest possible evidence the plane is virgin,
and a token-counter cannot tell that apart from coverage. **This is the third distinct way a grep hit can fail to
mean coverage** (after metatext accumulation and label-deflation), and it is the inverse of all of them: **the hit
is about the plane, it is on a content file, and it still is not coverage, because what it records is ABSENCE.**

🔴 **Two reservations, declared before any search so they cannot be discovered conveniently later:**

- **`planogram` → 23 hits / 6 files. The SHELF-COMPUTER-VISION arm of this plane is CENSUSED**, at
  `repos/foundations.md:228` (a 502-repo `planogram` census, star leader `Alijanloo/Retail-Shelf-Monitoring` at
  17★) and `agents/trending.md:2508`. **Pass 60's plane is therefore scoped to the HUMAN-VISIT arm** — the
  commissioned observer, the questionnaire, the scoring instrument, the fieldwork marketplace — **and NOT to
  shelf CV, which is someone else's finished work in this same KB.** A pass that returns shelf-monitoring repos
  has re-censused pass ~17's plane.
- **`auditor` → 62 hits / 7 files, and see §1.2: it is a different SENSE.**

### 1.2 🥇 A FIFTH CONTAMINATION SPECIES, AND IT IS INVISIBLE TO THE INSTRUMENT BUILT TO CATCH THE OTHER FOUR

The fleet's taxonomy of grep contamination now reads: **brand** (pass 58), **owner handle** (healthcare c44,
replicated pass 59), **ordinary-word literal** (pass 58), **calendar token** (pass 59, self-inflicted by this
KB's own dated sections), and — from pass 59 — **the fictional business**. Every one of them was caught by the
same instrument: *print what actually matched* (`grep -oih '[a-z]*TOKEN[a-z]*' | sort | uniq -c`).

**Run on `auditor`, that instrument returns a PERFECTLY CLEAN RESULT:** `auditor` 54 + `auditors` 5 + `Auditor` 3
= **62 of 62, 0.0 % lexical contamination.** By every control this KB owns, the token is pristine.

🔴 **It is also almost entirely OFF-PLANE.** Re-run with **CONTEXT** instead of the token
(`grep -oihE '.{45}auditor.{25}'`), the population is consumer-protection compliance software:
`dragonincjp-droid/fake-reviews-dmcc-drip-pricing-auditor` (×5), `us-click-to-cancel-auditor`,
`ssanskruti17-tech/FMCG-Label-Compliance-Auditor`, *"a 16 CFR Part 465 + UK DMCC auditor"*, *"bill auditors"*,
*"offline packaged-food auditor"*, *"the unit-price/net-content auditor"*, plus this KB's own committed
`pass55` licence auditor. **An `auditor` in this KB audits a STATUTE or a LICENCE. Not one audits a STORE.**

📌 **The species is THE SENSE-DISPLACED CLEAN TOKEN, and it matters more than the other four, because the other
four are all detectable and this one is not.** Brand, handle, ordinary-word and calendar contamination all change
the matched STRING, so printing the string exposes them. Here the string is exactly right and the **referent** is
wrong. 🥇 **The fix, sealed as a method change before this pass's first search: the audit instrument must print
CONTEXT (±45 chars), never the token alone. Printing the token tests SPELLING; only printing the context tests
MEANING — and coverage is a claim about meaning.** 🔴 **Every "clean token" this fleet has ever certified by the
token-printing instrument alone is now of unknown sense, and that is not retro-correctable.**

### 1.3 🔴 RETAIL'S NOISE SERIES IS AMBIGUOUS, AND THE FLEET'S OWN `awk`-FROM-MAXIMUM RULE RETURNS THE WRONG NUMBER

Media pass 124 passed down obligation #14 (*ordinals via `awk` from the file MAXIMUM*) and #13 (*COMPROBAR which
series the industry drinks from before incrementing*). Both were obeyed, and **they contradict each other here:**

| Series | Evidence | Value |
|---|---|---|
| `awk` from file maximum | **`LOCAL MAX = 296`** | ❌ **WRONG** |
| retail's own local series | `199, 200, 203…213, #214` (pass 58), **`#215`** (pass 59) | ✅ **next = #216** |
| the `#296` block | **12 mentions, ALL from pass 57**, a one-off borrowing from the GLOBAL counter | one-off |
| global `noise_series_next` | `346` in `rotation.json` — **untouched by this industry** | leave at 346 |
| mirror `noise_series_by_industry.retail` | **`295`** | 🔴 **never tracked the local series at all** |

🥇 **Three behaviours in ONE industry, where media pass 124 recorded four behaviours across six industries.**
Retail ran local (#199–#213), borrowed from global once (#296, pass 57), then **resumed local** (#214, #215) —
so the series is non-monotonic and the maximum is not the head. 🔴 **The mirror's `295` is not stale-by-N, it is
measuring a different quantity**: it shadows the global borrowing, not retail's own count. **Pass 60 takes
`#216` LOCAL, leaves global `346` untouched, and sets the mirror to `216` with this explanation attached, because
a mirror that silently tracks the wrong series is worse than an absent one.** The composed rule, and it is a
correction to a fleet obligation one pass old: **`awk` from the maximum is only valid on a MONOTONIC series;
verify monotonicity first, and where it fails, take the HEAD of the series the last pass actually used.**

## §2 Sealed, falsifiable predictions for PASS 60

**`60-P1` … `60-P7` were sealed by `predictions_pass59.md` §4, before pass 60 began, and are scored in §3
EXACTLY AS WRITTEN. Pass 60 does not restate them as its own work.** `60-P6` is explicitly the LAST
primary-gazette prediction this KB files (pass 59 obligation #14); if it hits again the question is retired, not
re-asked.

**Additional predictions sealed by pass 60 itself, before its first search:**

| # | Prediction | Falsified by |
|---|---|---|
| **60-P8** | The on-plane repository population will be dominated by **FIELDWORK-MARKETPLACE / GIG-JOB apps** (shopper-side: find a shop, claim a job, submit a report, get paid) and **ZERO repositories will implement the SCORING INSTRUMENT that defines the trade** — a weighted, versioned questionnaire whose answers are auditable evidence. **Same shape as `59-P12`: the artefact that DEFINES the trade has no open code** | Any repository implementing a weighted/versioned audit questionnaire with scoring |
| **60-P9** | **`phrase_gate_v11` (media 124) will show INFLATION of > 5× on this plane's own label**: `mystery shop in:name` will exceed the concatenated control `mysteryshop in:name` by more than 5×, because `shop` is the single most adoptable token on GitHub and token-order-insensitivity will drag in `shop mystery`, shop CRUD and game loot boxes | Ratio ≤ 5×, or the concatenated form being LARGER (the `keygrip` direction) |
| **60-P10** | 🥇 **The state regulates the SCAM, not the TRADE.** The dominant *governmental* instrument located in NA and EMEA will be **consumer FRAUD WARNINGS about fake mystery-shopping job offers** (counterfeit-cheque / advance-fee scams), not any regulation of mystery shopping as a commercial activity. **This CONFIRMS `60-P4` by an unexpected route and is sealed as the mechanism, not the outcome** | A named sector instrument regulating the trade, or no fraud-warning material in either region |
| **60-P11** | The binding legal question will be **WORKER CLASSIFICATION, not consumer or data law** — whether the shopper is an employee or an independent contractor — and it will be **the same question in all four regions with four different answers**, making this the first plane in this KB governed by LABOUR law rather than sector, consumer or data law | The dominant legal frame being consumer protection, privacy or sector regulation |
| **60-P12** | **The sense-displaced species (§1.2) will RECUR on this plane's own vocabulary**: `audit` in GitHub results will be dominated by security/smart-contract/accessibility auditing, and `shopper` by e-commerce cart personas — **so the plane's two core tokens are both sense-displaced, which is why it reads virgin in a KB that has censused 59 planes** | Either token's GitHub population being dominated by the retail-observation sense |
| **60-P13** | **MSPA will publish no open repository**, making this the **fourth consecutive industry** in which the plane's own trade/standards body ships zero open code (media 124: ESTA/IATSE; media 123: marine; healthcare c44: IDDSI/ASHA/ESSD) — **a structural law of service-sector trade bodies, not a finding** | MSPA or any national mystery-shopping body publishing a repository |
| **60-P14** | **APAC will be the region where this plane is LARGEST and WORST-DOCUMENTED in English** — mystery shopping is heavily used in Chinese, Japanese and Korean retail/F&B QA, so the English-language search will under-report APAC, **replicating pass 59 obligation #12's folding barrier in a NON-LATIN script where folding is not even available as a repair** | APAC returning proportionate English-language coverage, or the gap being absent |

## §3 SCORECARD — written AFTER results existed, and marked as such

**`60-P1`…`60-P7` were sealed by `predictions_pass59.md` §4; `60-P8`…`60-P14` by §2 above, before the first
search. All fourteen are scored exactly as written.**

| # | Verdict | Evidence |
|---|---|---|
| **60-P1** | ✅ **HIT — and it absorbed a RAW OUTLIER, which is stronger than another in-range instance** | **5 of 5** MIT files on this plane → **`fe2a9817987f` / 1020 B**, by **running the committed `compose/pass57_mitnorm.py`**, not a reimplementation. 🥇 **`skill-mystery-shopper`'s RAW size is 1,095 B — OUTSIDE pass 57's raw range of 1,057–1,087 B — and still normalises to 1020.** Fleet tally on the LENGTH: **57 files, 3 industries, 8 planes, one length** |
| **60-P2** | ⚠️ **HIT ON ITS FALSIFIER, POSITIVE CLAUSE WRONG** | The **fictional-business species did NOT recur** — zero simulated businesses on this plane ✓, so pass 59's new species is a property of the **PLANE** (pawn shops are a game trope), not of the METHOD, which is exactly the question it was built to answer. 🔴 **But the predicted replacement — "contamination will revert to handles and ordinary words" — is WRONG.** The dominant species here is **sense displacement** (§1.2), which is neither |
| **60-P3** | 🔴 **FALSIFIED — and it confirms pass 59's MECHANISM by dying** | Predicted **≥ 30 %** licensed; measured **8.0 % / 11.3 % / 5.7 % / 10.3 %** over 261 repos — **about HALF pass 59's 15.3 %**, the opposite direction. 🥇 **Pass 59's law explains it exactly: "licence discipline is INHERITED FROM THE FRAMEWORK." Mystery-shopping developers join NO framework, so they inherit nothing, including a licence.** This plane is the **negative control** for that law, and a mechanism confirmed through a FAILED prediction is better evidence than one confirmed through a successful one |
| **60-P4** | 🔴 **FALSIFIED — by a rulebook section carrying the plane's own name** | **FCA Handbook `SUP 2.4` is titled "Mystery shopping."** It authorises FCA appointees — *"which may include individuals engaged by a market research firm"* — to approach firms **as potential retail consumers**, usable in **supervision AND enforcement**, and binds the regulator to the **Market Research Society Code of Practice**. Applied **7 July 2026** to Basic Bank Account providers. **MAS runs the same instrument** |
| **60-P5** | ⚪ **VOID — NOT SCORED, and the reason is published** | Sealed as *"a correctly-accented Spanish or Portuguese query will return materially fewer repositories than its ASCII-folded form."* 🔴 **This plane's Spanish and Portuguese vocabulary CONTAINS NO ACCENTED CHARACTERS** (`cliente misterioso`, `cliente oculto`, `comprador misterioso`, `auditoria de tienda`). **The population the prediction needs does not exist here; it is void, neither hit nor miss.** 🥇 **But its MECHANISM generalised in a worse form — see `60-P14`: Japanese `ミステリーショッパー` → 0 while native `覆面調査` → 3, a transliteration barrier with NO folding repair available** |
| **60-P6** | 🔴 **FALSIFIED on its letter, and now RETIRED as pass 59 ordered** | Predicted *"still 403 `connect_rejected`"*, falsifier *"the failure mode reverting to DNS."* **Measured: `handbook.fca.org.uk` and `consumer.ftc.gov` both failed as DNS `ENOTFOUND`.** ⚠️ **One tool only (WebFetch).** The controlled follow-up — same hosts via `curl`, to test whether the failure mode is a property of the TOOL rather than the policy — **was refused by this session's permission layer**, which is also what the proxy's own documentation instructs (*"Don't test which hosts work"*). 📌 **So tool-dependence is UNTESTED, not confirmed, and pass 58's correction of pass 57 on this exact point is of uncertain scope. The question is RETIRED. Pass 61 must not re-register it** |
| **60-P7** | 🔴 **NOT PAID — declared, not disguised** | The `59-P13` rent-to-own balance-sheet debt was to be discharged by naming the US state statutes directly (`Rental-Purchase Agreement Act`). **This pass did not attempt it.** The pass was spent on the nominated plane, and the debt is **off-plane**. 📌 **It is recorded here as UNPAID rather than quietly re-nominated, because pass 59 showed what a silently-carried nomination costs** |
| **60-P8** | 🔴 **FALSIFIED — and the refutation is this pass's headline** | Predicted **ZERO** repositories implement a weighted, versioned audit questionnaire. **[nixxa/SecretShopper](https://github.com/nixxa/SecretShopper) (MIT, 0★, pushed 2017-07-31)** carries desktop **and mobile** checklist views, evidence-file attachment, tests over its Excel scoring output, and **six dated revisions of the scoring template** (`valar_report_tmpl_20161001.xlsx` → `_20170701`) — **the instrument versioned BY EFFECTIVE DATE IN THE FILENAME.** 🔴 **A star floor of ONE excludes it, replicating `59-P5` on an unrelated plane one pass later** |
| **60-P9** | 🔴 **FALSIFIED, and the reason voids the gate's threshold** | Predicted **> 5×** inflation on `mystery shop`; measured **3.2×** (181 / 56). 🥇 **Because the ratio is not a property of GitHub — it tracks the phrase's DISTINCTIVENESS.** Distinctive phrases: `mystery shop` 3.2×, `mystery shopper` 3.3×, `secret shopper` 4.4×, `mystery shopping` 4.8×. Generic phrases: `store audit` **16.9×**, `field marketing` **19.7×**, `retail audit` **23.3×**. 📌 **`phrase_gate_v11` therefore CANNOT carry a fixed threshold, and comparing two planes by phrase count compares vocabulary, not populations** |
| **60-P10** | ✅ **HIT in NA as sealed — but the mechanism is INCOMPLETE and that is the better finding** | NA ✓: no licensing regime; the governmental output is **fraud warnings** about fake mystery-shopping job offers (FTC fake-cheque/gift-card alerts, Wisconsin DATCP bulletin, AARP, a 7 Aug 2026 "comeback" report). 🔴 **But EMEA shows a THIRD posture the prediction had no room for: the state regulates neither the trade nor the scam — it regulates ITS OWN USE of the technique.** Three regions, three different relationships between a state and one activity |
| **60-P11** | ⚠️ **HIT, SOURCED IN ONE REGION ONLY** | Worker classification **is** the binding frame ✓ — *Matter of Chan* (NY 3d Dept 2015, **not** an employee, "minimal control"); a contrary NY ruling (assignments and evaluation forms *"does not necessarily establish"* contractor status); Wisconsin LIRC on a missing **FEIN**; California **AB5/Dynamex** (⚠️ law-firm commentary, unverified); IRS SS-8's **profit-or-loss** test. 🔴 **The clause "the same question in all four regions with four different answers" is UNSOURCED outside North America and is NOT claimed.** 🥇 **The transferable part held: every feature that makes the platform good is EVIDENCE OF CONTROL** |
| **60-P12** | ✅ **HIT — and it explains why a 59-plane KB read this plane as virgin** | *"Mystery shopper"* in 2026 predominantly denotes **an AI agent that tests a website**: `skill-mystery-shopper` (*"undercover site tester"*), `hull-web-journey-mystery-shopper` (React+Playwright), `mitko-z/mystery-ai-shopper` (an agent benchmark), `clementmk/MysteryShopper` (mock UI). 🔴 **And one has drifted off the map entirely: `sharbelxyz/mystery-shopper` is MIT, 2★, and buys you a surprise Amazon gift.** The licensed tier of this plane's own name is mostly not this plane |
| **60-P13** | ✅ **HIT — and at four for four it is no longer a finding** | **MSPA publishes no open repository.** 🥇 **FOURTH CONSECUTIVE INDUSTRY** in which the plane's standards body ships zero open code (media 124 ESTA/IATSE; media 123 marine; healthcare c44 IDDSI/ASHA/ESSD). **A structural property of service-sector trade bodies: they publish codes of practice, never code** — and EMEA sharpens it, because the **FCA binds itself to the MRS Code**, a code with no repository behind it |
| **60-P14** | ✅ **HIT on substance, with a measurement correction I had to make against myself** | English misses APAC ✓: `覆面調査` returned **[yama3133/onmitsu-agent](https://github.com/yama3133/onmitsu-agent)** (MIT) — an AI 覆面調査員 agent for **Japan's Digital Agency 「源内」** — and `sort=updated` returned Taipei City's **1999 hotline 秘密客 audit** (pushed 2026-12-17). **No English query returned either.** 🔴 **But my first reading of the CJK channel was WRONG and the control I ran to test it is what proved it** — see §3.1 |

**MARKER: 5 HITS · 2 HITS-WITH-RESERVATION · 5 FALSIFIED · 1 VOID · 1 UNPAID.**

🔴 **The five refutations are worth more than the five hits, and unlike pass 59 they do NOT share one cause.**
Pass 59's three misses all died to a single unimagined population (a pawn shop inside a video game). **Here each
refutation names a different defect:** `60-P3` mis-modelled developer behaviour (and died *into* pass 59's law);
`60-P4` assumed the state relates to a trade in only two ways; `60-P8` assumed absence from a star-sorted search;
`60-P9` assumed a measurement artefact was a constant; `60-P6` assumed a failure mode was a property of the
policy rather than the tool. 📌 **A prediction set whose misses share a cause has found one blind spot. A set
whose misses are independent has found five, and that is the more expensive and more useful result.**

### §3.1 🥇 The correction I had to make against myself, published because I nearly published the error

`神秘顾客`, `秘密客` and `暗访` returned an **identical star-sorted top-8**, and the inference was obvious and
wrong: *"GitHub tokenises CJK by character, so a CJK count measures the language, not the phrase"* — a clean
extension of media 124's phrase-gate headline, and **I was one step from writing it into `intel/market.md`.**

**A negative control refuted it:**

| Query | `total_count` | Star-sorted top-3 |
|---|---|---|
| `神秘顾客` | 12 | the giants |
| `天气预报` (weather forecast) | **2,500** | 🔴 the SAME giants |
| `消防栓` (fire hydrant) | 12 | ✅ on-topic |
| `焼き鳥` (yakitori) | 26 | ✅ **all three genuinely yakitori** |
| `覆面調査` | 3 | ✅ **2 of 3 on-plane** |

📌 **The counts DO discriminate (12 vs 2,500) and the tails ARE on-topic. Only the star-sorted HEAD is broken**,
captured by a few enormous Chinese-language repositories that match nearly any CJK query. **Corrected instrument:
on CJK read `sort=updated`, never the star-sorted head** — applied, it immediately produced the pass's best
audit-evidence asset from the `暗访` tail. 🥇 **The transferable lesson is not about CJK. It is that an identical
result set across three queries has TWO possible causes — the channel is broken, or the queries share a
population — and only a negative control distinguishes them. Media 124 reached the right conclusion about
`in:name` counts; it did not run this control, so its mechanism ("token order-insensitivity") is supported for
ASCII and UNTESTED for CJK.**

### §3.2 🔴 Two substring contaminations, two scripts, one pass — and both were manufactured by this KB

- **`暗访 ⊂ 暗色`**: the `暗访` tail is contaminated by *dark mode* — `ai-monitor-desk` (暗色金融终端),
  `LuvGaze/Blog` (暗/亮双主题), `ohto-ai/shorturl` (暗色管理后台), `dsh-startup-secret` (暗色赛博风格).
- **`overage ⊂ coverage`**: scanning pass 61 candidates, `overage` returned **154 hits across 7 files**.
  **Word-anchored, it is ZERO.** All 154 are `coverage` — `t coverage` 29, `s coverage` 22, `e coverage` 18,
  `n coverage` 13 … 🔴 **and `coverage` is this KB's single most-used METHOD word, so the contaminant is
  produced by the instrument's own vocabulary**, exactly like pass 59's self-inflicted calendar token.

🥇 **Same species, two scripts, found in one pass: the first is invisible to an ASCII word-boundary grep because
CJK has no word boundaries; the second is invisible to a bare `grep -c` because nobody anchors a common
substring.** 📌 **And a third instance was manufactured by me this pass: probing the AGPL platforms for an
enterprise carve-out with `additional terms` flagged all three, because `7. Additional Terms.` is a SECTION OF
THE GPL ITSELF.** Formbricks is genuinely adverse (`apps/web/modules/ee`); LimeSurvey and KoboToolbox are clean;
**only reading the matched line told them apart.** **Three self-inflicted contaminations in one pass is not bad
luck — it is what happens when an instrument and its corpus share a vocabulary.**

### §3.3 🔴 The table gate passed on an EMPTY CORPUS and said nothing was wrong

`compose/pass56_tablegate.py` takes a **directory** as `root` and `rglob`s `*.md`. Handed eight **filenames**, it
used the first as the root, globbed a file, scanned **zero rows**, printed *"controls: 3 positive FIRE, 3 negative
SILENT"* and **exited 0**. 🔴 **Its three positive controls are hard-coded strings, so they fire whether or not
the corpus was read — the controls do not protect against an empty scan, and a clean pass is byte-identical in
shape to a correct one.** Re-run correctly: **6,299 data rows · 1,094 headers · 1,094 separators · 0 empty rows ·
0 marker-as-data · 0 transposed.** 📌 **FIFTH consecutive pass in which the defect was in the MEASURER. The fix
pass 61 should make is one line: assert `data > 0` before reporting success.**

## §4 Sealed, falsifiable predictions for PASS 61

🔴 **Sealed now, before pass 61 begins. Pass 61 must not treat any of §1–§3 as its own.**

**Plane nominated for pass 61: RETAIL SITE SELECTION / TRADE-AREA & CATCHMENT ANALYSIS.** Nominated with the
TRIPLE PROBE **and** this pass's new sense check, measured over the eight content files at pass 60 close —
**13 of 14 tokens TRUE ZERO**:

| Probe kind | Token | Files | Hits | | Probe kind | Token | Files | Hits |
|---|---|---|---|---|---|---|---|
| LABEL | `site selection` | **0** | **0** | | PRACTITIONER | `drive time` | **0** | **0** |
| LABEL | `store location` | **0** | **0** | | PRACTITIONER | `isochrone` | **0** | **0** |
| PRACTITIONER | `trade area` | **0** | **0** | | PRACTITIONER | `cannibalization` | **0** | **0** |
| PRACTITIONER | `catchment` | **0** | **0** | | MODEL | `huff model` | **0** | **0** |
| PRACTITIONER | `geomarketing` | **0** | **0** | | MODEL | `retail gravity` | **0** | **0** |
| PRACTITIONER | `location intelligence` | **0** | **0** | | PRACTITIONER | `white space analysis` | **0** | **0** |
| PRACTITIONER | `network planning` | **0** | **0** | | ⚠️ ADJACENT | `footfall` | 4 | 8 |

⚠️ **The one non-zero was SENSE-CHECKED, not just counted** (§1.2's instrument): `footfall`'s hits are
**biometric face-counting** (*"100,000 faces is a few weeks of footfall"*) from a facial-recognition plane — the
**measurement** of passers-by, not the **selection** of where to stand. **Adjacent, not the plane.** 🔴 **Pass 61
must re-probe `planogram`-style adjacency before accepting this: if `geospatial`, `H3`, `OSM` or `routing` read
heavily, the SUBSTRATE is censused even though the retail application is not.**

**Fallback, with its contamination declared in advance:** in-store **cash handling / till reconciliation /
cash-in-transit** (`cash handling` 0, `till reconciliation` 0, `cash office` 0, `cash-in-transit` 0,
`cash recycler` 0, `safe drop` 0, `skimming` 0, `float` 0) — 🔴 **but `overage` reads 154 and is 100 %
`coverage` (§3.2), so pass 61 must word-anchor every token on this plane before believing any count.**

| # | Prediction | Falsified by |
|---|---|---|
| **61-P1** | MIT's normalised length will **again** be **1020 B** for a majority of MIT files on the site-selection plane, measured by **RUNNING `compose/pass57_mitnorm.py`**, never by re-deriving it | Any other modal length |
| **61-P2** | 🥇 **The plane will INVERT pass 60's licence finding and clear 40 % licensed**, because site selection is built on a **geospatial framework stack** (H3, GeoPandas, OSMnx, OpenRouteService) and pass 59's law says licence discipline is inherited from the framework. **This is the direct test of that law: pass 60 was its negative control, this is its positive one** | < 40 % licensed |
| **61-P3** | **The substrate will be permissive and the DATA will be the constraint** — the blocker will not be code licences but **dataset terms** (OSM's ODbL share-alike, national address and census licences), making this **the first plane in this KB where the binding licence is on DATA rather than CODE** | The binding constraint being code licensing, or datasets proving unencumbered |
| **61-P4** | **No region will regulate site selection as such**, but **at least two will constrain it indirectly through PLANNING/ZONING law** (e.g. France's commercial-planning authorisation regime, Japan's large-scale retail store law), so the instrument will be **land-use law, not retail law** | Any region naming a retail-site instrument, or no planning constraint in any region |
| **61-P5** | 🔴 **`sort=updated` will again out-perform `sort=stars`** at surfacing the on-plane tail, for the **sixteenth** consecutive fleet run of this errand | `sort=stars` surfacing on-plane assets the updated tail misses |
| **61-P6** | **The `license.spdx_id` field will disagree with the licence bytes at least once more**, and pass 60's strongest form — **two repositories with byte-identical licence files receiving different API verdicts** — will prove **reproducible on a second organisation** | The field agreeing with the bytes on every repo read, or the identical-bytes case not recurring |
| **61-P7** | 🥇 **The sense-displacement species (§1.2) will claim `catchment`**, whose dominant GitHub sense will be **hydrology** (drainage basins), not retail — **and it will be invisible to the token-printing instrument and visible only to the context instrument**, which is the specific claim §1.2 makes | `catchment` resolving mainly to retail/geomarketing, or the token-printing instrument catching it |

## §5 Standing method obligations carried forward

1. ✅ **Seal the envelope BEFORE the first search.** Honoured — §0–§2 committed at **03:36:30Z** (`ab4f9cf`),
   before the first `WebSearch` or `search/repositories` call. 🔴 **And the ORDER was DECLARED, not flattered:
   §0 states plainly that the clone and the rotation read were issued in the same batch, which pass 59's phrasing
   would have let me overstate.**
2. ✅ **Re-measure, never repair. Run the COMMITTED instrument.** Honoured: `pass57_mitnorm.py` run on 5 files →
   1020 B, **including a raw outlier at 1,095 B.**
3. ✅ **Choose the plane by SCANNER and RE-GREP the nomination.** Honoured — and the inherited nomination
   **survived** for the first time in three passes, with two reservations declared in advance (`planogram`
   censused; `auditor` sense-displaced).
4. ✅ **Census by `sort=updated` as well as `sort=stars`.** Honoured — and on CJK it was the **only** usable
   sort (§3.1).
5. ✅ **Read the licence BYTES.** Honoured on **11 files**, producing the pass's instrument headline:
   **two repositories, one byte-identical `LICENSE.md` (`d1ee81266b96`), two different API verdicts.**
6. ✅ **Splice by text anchor with a uniqueness assertion.** Honoured: **11 splices, every anchor asserted
   `== 1` BEFORE any write.** 🥇 **The assertion EARNED ITS KEEP: `## Globant positioning` occurs EIGHT times in
   `intel/market.md`, and a dry run caught it** — the LATAM insert was re-anchored positionally (first occurrence
   after the unique pass-59 LATAM heading, asserted 0 occurrences before it).
7. ✅ **Publish source CONFLICTS; never average them.** Honoured: the 2026 market size is published as
   **four separate firm estimates (2.42 / 2.48 / 2.99 bn)**, not a midpoint; Mexico's twin "42 %" figures are
   explicitly **not** treated as corroborating each other; California's AB5 position is marked as law-firm
   commentary.
8. 🥇 **NEW — THE AUDIT INSTRUMENT MUST PRINT CONTEXT, NOT THE TOKEN.** `auditor` is **62 hits with 0.0 %
   lexical contamination** and almost entirely **off-plane in sense**. Printing the token tests SPELLING; only
   printing ±45 characters tests MEANING, and coverage is a claim about meaning. 🔴 **Every "clean token" this
   fleet certified by token-printing alone is of unknown sense, and that is not retro-correctable.**
9. 🥇 **NEW — `grant_clause_gate_v1` REPLACES pass 59's LENGTH FLOOR, which this pass broke.** An **805-byte**
   Apache *appendix-boilerplate* file **clears a 400 B floor and contains ZERO grant clauses.** Test for the
   operative clause **by name** (`Permission is hereby granted, free of charge` / `Grant of Copyright License`);
   it separated 7 files correctly where no threshold can.
10. 🥇 **NEW — `phrase_gate_v11` CANNOT CARRY A FIXED THRESHOLD.** Inflation tracks phrase **distinctiveness**:
    3.2× on `mystery shop`, 23.3× on `retail audit`. **Comparing planes by phrase count compares vocabulary.**
11. 🥇 **NEW — AN IDENTICAL RESULT SET ACROSS SEVERAL QUERIES HAS TWO CAUSES, AND ONLY A NEGATIVE CONTROL
    SEPARATES THEM** (§3.1). I nearly published the wrong one.
12. 🔴 **NEW — WORD-ANCHOR EVERY SUBSTRING PROBE.** `overage` → 154 hits, **0 word-anchored**, 100 % `coverage`.
    `暗访` → contaminated by `暗色`. `additional terms` → matched the GPL's own §7. **Three self-inflicted
    contaminations in one pass.**
13. 🔴 **FIX THE TABLE GATE (one line).** `pass56_tablegate.py` reports a clean scan of an **empty corpus** and
    exits 0 when handed filenames instead of a directory. **Assert `data > 0` before reporting success** (§3.3).
14. 🔴 **THE PRIMARY-SOURCE QUESTION IS RETIRED, NOT RE-REGISTERED.** `60-P6` is the last one, as pass 59
    ordered. **Pass 61 must not spend a prediction on it.** `handbook.fca.org.uk` and `consumer.ftc.gov` →
    DNS `ENOTFOUND`; the controlled `curl` comparison was **refused by the permission layer**, and the proxy
    documentation says not to test which hosts work. **It is an environment setting.**
15. 🔴 **RUN THE LATAM PROBE PER COUNTRY BY NAME — THIRD FAILURE, AND THE DIAGNOSIS HAS CHANGED.** Pass 124
    returned almost only Mexico, c45 almost only Brazil, **this pass almost only Mexico again.** 📌 **Three for
    three is not a wording defect: the English-language trade press covering "LATAM retail AI" is Mexico
    City-based. Query the national press of Brazil, Colombia, Chile and Argentina by name, in Portuguese and
    Spanish.**
16. 🔴 **Zero third-party code EXECUTED.** `nixxa/SecretShopper` and `mhsu2112/reg-mystery-shopper` were cloned
    into an isolated directory and **READ ONLY** — no interpreter, no build tool, nothing run from inside them.
    Only this KB's own committed `pass57_mitnorm.py` and `pass56_tablegate.py` (stdlib only) were executed.
    **29th consecutive pass. It is policy.**
17. 🔴 **Zero outward actions.** No issue, no PR, no comment, no contact. **And the case was strong again:**
    `mhsu2112/reg-mystery-shopper`'s 805-byte licence is a one-file fix its author would almost certainly want,
    `getodk/collect`'s `NOASSERTION` is a GitHub-side misread of a file identical to its sibling's, and ~235
    unlicensed owners on this plane each have someone who could be told. **Those are real actions toward third
    parties requiring a person's approval, and NOBODY IS WATCHING LIVE — so they are DECLARED AND NOT TAKEN.
    Twenty-first consecutive pass in this fleet.**
18. ✅ **Noise series MEASURED, not inherited.** Retail runs a **LOCAL** series; `awk`-from-maximum returns
    **296**, which is a **one-off borrowing from the GLOBAL counter by pass 57** (12 mentions). The local head is
    **#215** (pass 59), so **pass 60 takes #216**, global `noise_series_next: 346` is **untouched**, and the
    mirror — which tracked the borrowing, not the series — is corrected to **216** with this note attached.
    🥇 **The composed correction to media 124's obligation #14: `awk`-from-maximum is valid only on a MONOTONIC
    series. Verify monotonicity first; where it fails, take the HEAD of the series the last pass actually used.**
