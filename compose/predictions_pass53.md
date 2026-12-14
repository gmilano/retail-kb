---
industry: retail
region: Global
updated: 2026-12-14
---

# Sealed predictions — retail pass 53

**The retail product-authorisation register plane: testing `R52-1` by holding the KIND OF FACT constant
(who may lawfully sell what at retail) and varying only WHO PAYS FOR CONSOLIDATION — the regulator itself,
or nobody.**

Sealed **before** the first `WebSearch` and **before** the first `search/repositories` call of this pass.
A copy was written outside the repository at seal time and `cmp`-verified after writing.

## 0. Plane selection, and the corpus grep that authorised it

🥇 **Passes 50–52 put the collision check inside the envelope; this pass keeps it here, because an envelope
that proves the check happened BEFORE the plane was chosen is worth more than a prose claim that it did.**

Pass 52's nomination named a **SHAPE**, not a duty: *a retail duty where the regulator itself publishes one
consolidated machine-readable table covering every obligated party, against a second retail duty of comparable
scope where the same facts exist only as per-jurisdiction filings.* 🥇 **That is the correct way to nominate —
the twelfth-and-thirteenth consecutive pass honouring "NOMINATE THE LAW, NOT THE EXAMPLE" — and it left the
example free, so no collision was pre-ordained.** I chose the example myself and grepped it first.

Collision grep run against the whole corpus **before** the plane was fixed (`grep -rniF --include='*.md'`):

| Token | Hits | Verdict |
|---|---|---|
| `organic` | 9 | **clean — all incidental**: the GitHub owner `enorganic` (a GTIN library, plane 36) and "total organic fluorine" in PFAS limits. Pass 51 independently logged `organic` as "not the plane" |
| `Organic INTEGRITY` | 0 | clean |
| `integrity database` | 0 | clean |
| `eAmbrosia` | 0 | clean |
| `AAFCO` | 0 | clean |
| `commercial feed` | 0 | clean |
| `animal feed` | 0 | clean |
| `pet food` | 1 | **clean — incidental**: one word inside an unrelated Apache-2.0 repo description |
| `TRACES` | 22 | ⚠️ **all incidental** — the English verb "traces"; the EU TRACES system does not appear. Trader traceability is plane 25 and is a CHAIN-OF-CUSTODY duty, not an authorisation register |
| `Ecolabel` | 12 | ⚠️ incidental mentions only; environmental claims is plane 22 and is a CLAIM-SUBSTANTIATION duty. Ecolabel/ECAT is **not** used as an arm in this pass |

**The plane is off every do-not-re-measure list** (1–52, re-read in full at `intel/trends.md` §13 before choosing).

## 1. The three arms, fixed before searching

**Arm A — consolidation DONATED BY THE REGULATOR, cost ZERO.** Organic certification of retail food operators
and products. The US **USDA Organic INTEGRITY Database** is the designed case: one official, consolidated,
machine-readable table (bulk download plus API) covering **every** certified operation worldwide that sells
into the US. EMEA counterpart: EU organic operator certificates (TRACES/OFIS) and the official GI register.

**Arm B — consolidation PAID BY NOBODY, cost HIGH.** US **state-by-state commercial feed and pet food product
registration** (AAFCO model). Same class of fact — who is authorised to sell which product at retail — but it
exists only as ~50 separate state filings, with no consolidated machine-readable national table.

**Arm C — THE THIRD ARM, carried because pass 52 obligation 6 says it earns its place and `media` pass 101
says an exclusive pair on a possibly-empty plane returns two failures and zero information.** The generic
food/product-data commodity tier (open food databases, nutrition APIs, barcode catalogues) — the arm that
SELLS or GIVES AWAY the answer without reference to either duty.

**Both arms are regulator-published or regulator-absent; there is no private donor in either**, which is the
exact weakness pass 52 flagged in its own measurement (its positive arm's donor was a law firm doing marketing).

## 2. The predictions

| id | Prediction (falsifiable, stated at the honest median — pass 52 retired "state it low") |
|---|---|
| `53-P1` A | Arm A's matched token returns **5–60** repositories; **≥3 of top 10 on-plane**; and 🥇 **≥1 on-plane row performs ANALYSIS** (joins, aggregates, dashboards, geospatial, or research notebooks) rather than pure fetch/ETL |
| `53-P1` B | Arm B's matched token returns **0–10** repositories; **≤1 of top 10 on-plane**; and **0 analysis rows** |
| `53-P1` call | `R52-1` **survives** iff A carries ≥1 analysis row **and** B carries none, **and** A ÷ B ≥ **3×** on counts. Both the strict and loose token readings will be published; survival on the loose reading only counts as **refutation** (obligation 5) |
| `53-P2` | Arm C ≥ **10,000** repositories and **C ÷ (A+B) ≥ 100×** (pass 52 measured 393× on its own third arm) |
| `53-P3` | Arm A's largest on-plane repository is **not** a determination engine but a client, wrapper or dataset mirror, and sits between **10★ and 300★ (median guess 50★)**. Signed error to be printed whichever way it misses |
| `53-P4` | Across both duty arms' on-plane rows, the **non-OSI-or-licence-absent floor is ≥40%** |
| `53-P5` | `R101-1` holds on Arm B: **≥1 commercial vendor sells the determination** (state feed/pet-food registration as a service) and genuine non-farm permissive supply for it is **≤2** repositories |
| `53-P6` | Regional census **4/4 searched**. **≥1 on-plane LATAM artefact exists and is findable only in Portuguese or Spanish** (pass 52 obligation 7 turned a LATAM zero into a real MIT repo); and **≥1 region has no central register for Arm B's fact at all** |
| `53-P7` | Licence metrology: **≥3 distinct MIT byte-lengths** in this pass's batch; the batch positive control resolves on the first attempt; and 🔧 **no byte-length is published as a constant** (obligation 8) |
| `53-P8` | Placeholder gate: **0 real placeholders, >0 inert**, and **4/4 positive + 2/2 negative controls exercised AFTER the last edit** to the gate |
| `53-P9` | ≥1 legal-sounding token returns **non-code in its top 3** rows |
| `53-P10` | A **≥5-word quoted query returns 0** where its 2-word subset returns **≥100** |
| `53-P11` | The Cartesian-product farm check (obligation 4) is run on **every** niche token before any population is published; a farm is found on **≥1** token, or its absence is stated explicitly per token |
| `53-P12` | **≥3 distinct statutory clocks** across the two duties and four regions, with **at most one** identical pair (pass 52 lost this id by forbidding all collisions, then finding India's 72 h identical to GDPR's) |
| `53-P13` | 🔧 Adding `.TXT`/`.MD`/`.Txt` case variants to the licence-probe path list (`media` pass 101's free errand) **changes ≥1 verdict**, or its no-op is stated explicitly |

## 3. Method obligations carried in, each of which cost a prior pass something concrete

1. 🔧🔧🔧 Adjudicate a licence by its **operative grant clause**, never the title line (`sylius/Sylius` has no title line and is MIT).
2. 🔧🔧🔧 **Never** put an owner login in free text; use `repo:owner/name` **singly**, never with `OR` (that was the 422).
3. 🔧🔧🔧 **Diagnose a failed control** before believing it — broken instrument and broken control need opposite responses.
4. 🔧🔧🔧 **Factor repository names for a Cartesian product**; `{duty} × {stack}` with all cells filled is a farm regardless of owner count.
5. 🔧🔧 Publish **both readings** of a boundary-sensitive ratio; loose-only survival is refutation.
6. 🔧🔧 **Carry the third arm.**
7. 🔧🔧 Run the census **in the region's own language, both halves**.
8. 🔧 **No licence byte-length as a constant.**
9. 🔧 Treat a **self-filed** public register as unauthenticated (Maine auto-published fake notices).
10. 🔧 `git ls-remote --exit-code` for existence; **`curl -sI` is unusable** here; `gh api repos/{slug}` is refused by repository scope.
11. 🔧 Run `R35-2`'s **top-10 on-plane probe on every numeric miss**, not only on new tokens.
12. 🔧 Foreground `sleep` is blocked; spaced loops need `run_in_background`.
