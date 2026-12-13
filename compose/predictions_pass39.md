---
industry: retail
region: Global
updated: 2026-12-13
---

# Sealed predictions — retail pass 39

**Plane:** the **tax-rate determination & place-of-supply** plane — *which rate applies, to this product,
for this customer, in this jurisdiction, today.* **The DECISION, not the document.**

**Sealed 2026-12-13T11:35:00Z, BEFORE the first WebSearch and before any `search/repositories` call of
this pass.** Hash published in `agents/trending.md` after scoring. Scored id-by-id with the **SIGNED
ERROR** stated for every point estimate.

## Why this plane, and why it is the LAW `media` nominated and NOT the example it gave

`media` pass 101 nominated testing **`R101-1`** — *where the regulated decision ships as a cheap
commercial dataset, open compliance supply is ~0 however precisely the mandate specifies it; you BUY the
answer* — and named tax determination as the case. **I measured this KB's own coverage before accepting
it, which is the rule pass 38 wrote after `media` nominated an already-spent pair:**

- `ViDA` → 2 files · `Peppol` → 6 · `e-invoic*` → 7 · `Factur-X` → 4 · `UBL` → 11 · `CFDI` → 7
- ⇒ **pass 34 (the fiscal-interchange plane) already spent the FORMAT arm in full**: NF-e/NFC-e, CFDI,
  FatturaPA, KSeF, Peppol/UBL, ZUGFeRD/Factur-X — *how a sale becomes a document the state accepts.*
- 🔴 **But `tax rate` → 0 files and `SAF-T` → 0 files.** The **determination** arm is virgin.

📌 **So I honour the law and change the example's ARM.** `media` could not see that retail had already
measured invoice format; its own prediction ("the open tier that exists is INVOICE FORMAT rather than the
DECISION") is therefore **half-confirmed by this KB's history before I search at all** — which makes the
*unmeasured* half the only part worth a pass. **This is `R101-1`'s first test outside `media`.**

## The counting rule, fixed HERE and not after the repos are in front of me

🔴 **This is `38-P1`'s lesson and the reason the point estimate failed HIGH four passes running.** The bias
was never in the guess; it was in applying "genuine, live, on-plane, permissive" **more generously once the
results were visible**. So the inclusion test is frozen now, and a repo counts for `39-P1` **only** if it
satisfies **all six**:

1. **Live** — `git ls-remote --exit-code` succeeds (never `curl -sI`; see the instrument table).
2. **Permissive** — MIT / Apache-2.0 / BSD-2 / BSD-3 / ISC. Copyleft and no-licence are counted
   **separately** and never folded into the headline number.
3. **≥10 stars** — a floor fixed before searching, to exclude the 0–1★ tail and any generated farm.
4. **Determination, not transport** — the repo must map *(product/service, supplier, customer, place,
   date)* → *(rate, place of supply, liability side)*. A repo that only serialises, signs, validates or
   transmits an invoice is the **FORMAT** arm and scores `39-P2`, not `39-P1`.
5. **Not a thin API client** — a wrapper that forwards the question to Avalara/Stripe Tax/TaxJar is
   **evidence FOR `R101-1`**, not an engine. Counted in its own tally.
6. **Not a rate TABLE with no logic** — a committed CSV/JSON of rates is **Arm 3** (below), not an engine.

## `39-P1` — the headline, as an EXCLUSIVE **TRIPLE** (never again a pair)

🔴 **`media` pass 101's exclusive pair `101-P3`/`101-P4` BOTH failed because both arms presupposed the tier
EXISTS.** The fix it published is mandatory here: **an exclusive set on a plane that may be empty must
carry a third arm reading "the tier is empty / the tier is a different shape".** So:

| Arm | Reading | Count of engines meeting all six criteria | Consequence |
|---|---|---|---|
| **A1** | Near-empty | **0–3** | 🟢 **`R101-1` SURVIVES its first test outside `media`** |
| **A2** | Populated | **≥8** | 🔴 **`R101-1` DEAD on first external test** |
| **A3** | **Third shape — the commons supplies the INPUT, the vendor sells the DECISION** | engines 0–3 **AND** ≥4 repos that are committed rate/jurisdiction **DATA** with no determination logic | 🥇 **`R101-1` REFINED, not dead** — and it would make tax the second plane after RFC 8805 geofeeds where **the repository IS the artefact** (`R101-2`, arm B) |

**Point estimate: 2 engines.** I am **not** shading this low. Pass 38 aimed deliberately low at 3, actual
was 6, signed error **+3 high**. Per `media` pass 101, the fleet's "state it low" advice is **1-for-3 and
retired**: this is my honest median under the frozen criteria above, and I will publish the signed error
whichever way it falls.

**Point estimate for A3's data-repo count: 5.**

## The rest of the envelope

- **`39-P2`** The **FORMAT** arm outnumbers the **DETERMINATION** arm by **≥5×** under the same six
  criteria. *Point estimate **8×**.*
- **`39-P3`** The commodity arm is closed: of **{Avalara, Vertex, Sovos, Thomson Reuters ONESOURCE, Fonoa,
  Taxually, Stripe Tax, TaxJar}**, **8 of 8** sell rate determination with **no permissive open core**.
  *A single permissive open core falsifies this outright.*
- **`39-P4`** **`"place of supply"`** (a coined statutory phrase) returns **≤60** repositories and is
  **≥6/10 on-plane** in its top ten by stars — the coined half of `R35-2`.
- **`39-P5`** **`nexus`** (the US sales-tax term that is also a brand, a package manager and a phone)
  returns **≥20,000** and is **0/10 on-plane** — the common-noun half of `R35-2`.
- **`39-P6`** **`"2006/112"`** — the VAT Directive's own number, the most-cited tax instrument in the EU —
  returns **≤5** repositories. *The statute number is undiscoverable; this is now a fleet regularity and I
  expect it to hold on the largest instrument it has been tried on.*
- **`39-P7`** **Unmeasurability clause, 11th consecutive industry.** Two invented control tokens return
  **0**; a positive control returns **>100,000**. 🔴 Its only recorded failure anywhere is in *this* repo
  (pass 36, `"unit pricing tracking"` = 3), so I predict around that explicitly rather than claiming a
  clean sweep.
- **`39-P8`** **ViDA's digital-reporting obligation lands in 2030 or later** (point estimate
  **2030-07-01** for intra-EU DRR), with the structural/platform changes phasing earlier. 📌 *If true,
  this plane's EU deadline is FAR, which under `healthcare`'s `Trend 148` predicts a thin open tier for a
  reason independent of `R101-1` — and I must separate the two causes rather than let them corroborate
  each other.*
- **`39-P9`** North America's determination problem is **SUB-NATIONAL with no national rate**, and the
  sources will cite **≥10,000 taxing jurisdictions**. *Point estimate ~11,000–13,000.*
- **`39-P10`** **≥1** candidate repo's API licence badge will **disagree** with a 9-path raw-file probe,
  and extending the path list with **`.TXT` / `.MD` / `.Txt`** resolves it. 🔧 *`media` lost a
  published-grade false absence on a 564★ repo to exactly this; the errand is done BEFORE the census, not
  after.*
- **`39-P11`** **No generated-repo farm** on the niche token `"place of supply"`. *Farms cluster on
  consumer-app-shaped tokens (`media`'s six `dorm-*` repos, one paraphrased description, all 8–10★, all
  pushed the same day); an accounting primitive is the wrong bait.* **Falsifiable and cheap.**
- **`39-P12`** `git ls-remote` existence: **2 invented slugs DEAD**, **every slug written to the KB ALIVE**
  on a post-write re-verification.
- **`39-P13`** **The fork share is a per-token INSTANCE, not a constant.** I will measure
  `bare + fork:only = fork:true` on ≥3 tokens and predict the share **spans >25 percentage points** across
  them, falsifying any attempt to carry `media`'s 71.5% or pass 38's figures across tokens.

## What would make this pass worthless

If I return "the open tier is thin" without separating **`R101-1`'s** cause (*the decision is a cheap
commercial dataset — you buy it*) from **`Trend 148`'s** cause (*no near-dated machine-readable spec*),
the pass corroborates two laws with one observation and tests neither. 📌 **`39-P8` exists precisely to
force that separation, and the A3 arm is what distinguishes them: if the commons supplies the rate TABLE
but not the ENGINE, that is `R101-1`'s signature and NOT Trend 148's, because a table is exactly as
unspecified by the mandate as an engine is.**
