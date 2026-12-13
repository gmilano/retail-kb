---
industry: retail
region: Global
updated: 2026-12-13
---

# 🔒 Sealed predictions — retail pass 50

**Sealed before the first `WebSearch` and before the first `search/repositories` call of this pass.**
Byte count and hash published in `intel/trends.md`; a copy is held outside the repository and re-verified
with `cmp` after the research phase.

## 0. The plane, and why this one

Pass 49's nomination (`intel/trends.md` §14) named a **shape, not a duty**:

> *a duty whose artefact is MANDATORY AND PUBLISHED IN BOTH regions, where one region publishes it as
> STRUCTURED DATA (a register of fields, an API, a schema'd file) and the other as a DOCUMENT (a PDF, a
> scanned form, free prose).*

so that **publication is held constant and only READING COST varies** — the one comparison pass 49 could not
make, and the reason `R49-1` currently rests on a single Australian anomaly.

**Plane chosen: RETAIL FOOD-ESTABLISHMENT HYGIENE INSPECTION DISCLOSURE.** One artefact — the hygiene/safety
result an inspector assigns to a food retail premises, which the operator must display and the authority must
publish. It is mandatory and published in all four regions, and it is published as a **documented open API in
some jurisdictions and as a per-establishment PDF or a posted placard in others.** Grocery, convenience and
foodservice premises are the obliged parties, so this is on-industry rather than adjacent.

🥇 **Why this plane and not the obvious one.** My first candidate was EU energy labelling / EPREL against the
US FTC EnergyGuide label. **I checked the corpus before sealing and this KB measured EPREL exhaustively at
pass 28** (47 repositories, 5 permissive, the Selenium filing tool, `marcmarine/energy-label`). Sealing it
would have re-measured a plane and called it new. **The check cost one `grep` and is now an errand (§5).**

🥇 **The decisive arm is INSIDE one region, which removes the developer-population confound.** The UK and
Denmark both run a **mandatory-display, authority-published** retail hygiene scheme. I believe the UK
publishes it as structured data and Denmark as a document. Both are EMEA, both are EU-or-EU-derived food law,
both are decades old. **Any difference in open supply between them cannot be explained by market size,
language count, GitHub population or mandate age** — the four confounds that contaminate every cross-regional
comparison this KB has run. North America then supplies a second, larger document arm.

My pre-search understanding of the limbs (**no identifier, date or URL below is to be trusted until the
corpus names it** — `R47-5`, pass 48 §10, pass 49 §10):

| Limb | Region | Scheme (as I believe it, pre-search) | Publication form | Reading cost |
|---|---|---|---|---|
| **Structured** | EMEA | UK — Food Hygiene Rating Scheme (FSA); display mandatory in Wales and Northern Ireland | 🟢 believed a **documented open API**, per-authority JSON/XML, no key | 🟢 **low** |
| **Document** | EMEA | Denmark — the Smiley scheme; display of the smiley mandatory at the entrance | 🔴 believed **per-establishment inspection reports as PDFs** | 🔴 **high** |
| **Document** | North America | US — county/city retail food codes; placard or letter grade posted (NYC, LA County) | 🟡 **scanned PDF reports**, a minority on municipal open-data portals | 🔴 **high, and FRAGMENTED across ~3,000 authorities** |
| **Mixed** | APAC | Australia / NZ — state "Scores on Doors"; Singapore — SFA grading | 🟡 believed **state-by-state, mostly a web lookup** | 🟡 unknown |
| **Unknown** | LATAM | Brazil, Mexico — municipal vigilância sanitária / verificación sanitaria | 🔴 believed **not systematically published at all** | ⛔ not measurable |

**Declared overlap, so it cannot be claimed as novelty later.** This KB has measured *fresh & perishable
food* (pass 8), *product-safety recall* (18), *pre-market product registers* (28), *allergen declaration*
(47) and *environmental-claim substantiation* (22). None is this plane: 8 and 47 are about **a product**, 18
is about **removing** a product, 28 registers a **product before sale**, and this pass measures a **score
assigned to a PREMISES after an inspection.** 🔴 **Binding scoring rule, inherited from pass 49 §0: any
finding that reduces to "a government publishes a list of registered entities" is scored as re-measurement
of pass 28, not as a result of pass 50.** The finding has to be about the **form** the result is published
in, not about the fact of publication.

## 1. The third arm, from a different dimension (pass 48 §13, `media` pass 101's repair)

`media` pass 101 lost an exclusive pair because **both arms presupposed the tier exists.** Pass 48's errand
makes a third arm compulsory and requires it to vary a **different** dimension. Arms A and B vary
**publication form**; Arm C varies **who the code is for**.

- **Arm A — structured region, UK FHRS.** Code that reads the API.
- **Arm B — document region, Denmark + US counties.** Code that scrapes, OCRs, normalises or re-publishes.
- **Arm C — neither: the CONSUMER layer.** Code that shows a diner or shopper a rating, sourced from
  anywhere, with no compliance purpose. 🥇 **If the whole plane turns out to be Arm C, then `R49-1` is not
  measured at all this pass and I must say so rather than scoring A-vs-B inside a consumer tier.**

## 2. The sealed predictions

| id | prediction | refuted by |
|---|---|---|
| **`50-P1`** 🎯 | **THE TEST.** Permissive on-plane repositories, document limb vs structured limb, **≥ 3 : 1 in favour of the DOCUMENT limb** | structured ≥ document ⇒ **`R49-1` DEAD**, `R48-1` restored unmodified |
| **`50-P2`** | `"food hygiene rating"` (quoted) returns **15–40** repositories (median **25**) | a count outside [15, 40] |
| **`50-P3`** | The **Danish** scheme has **0–2** permissive on-plane repositories (median **0**) | ≥ 3 |
| **`50-P4`** | The **UK FHRS API** has **3–8** repositories touching it (median **5**), and **≥ 1 is a typed client** | 0, or > 8 |
| **`50-P5`** | The **US** document limb has **≥ 10** repositories, and **≥ 1 implements a published inspection-data schema** (I believe one exists and was authored by a city or a review platform, not a regulator) | < 10, or no schema implementation |
| **`50-P6`** | **LATAM: hard zero.** 0 permissive repositories that read a published Brazilian or Mexican retail hygiene result | **1 repository refutes** |
| **`50-P7`** | **The common-noun arm, named BEFORE searching** (pass 49 §14 obligation 1): `smiley`, `inspection`, `rating` and `grade` are ordinary English; each returns **≥ 95% off-plane** in its top ten | any of the four returns ≥ 2/10 on-plane |
| **`50-P8`** | **No generated farm on this plane** (obligation 2) — it is too old and too municipal to attract one | a farm, i.e. ≥ 3 top-ten repositories from one owner with paraphrased descriptions |
| **`50-P9`** | **Licence metrology:** ≥ 5 MIT specimens will span **≥ 3 distinct byte lengths** (`R48-2`: the canonical text names the owner, so the length cannot be constant) | ≤ 2 distinct lengths across ≥ 5 specimens |
| **`50-P10`** | **Branch sweep** (obligation 3): **≥ 1** repository's licence is found only on `master`, not `main` | all specimens resolve on `main` |
| **`50-P11`** | **The inversion reproduces** (`R49-5`, `media`'s `geo-blocking` shape): the plain-language compliance term returns the **operations** tier, **≥ 7 of its top 10 off-plane** | ≤ 4 off-plane |
| **`50-P12`** | **Environment:** `curl -sI` still unusable for existence; `gh api repos/{slug}` still refused; no primary regulator host resolves (`G49-1` lineage) | any of the three works |

**Exclusive pair, with its third arm (`50-P1` is the pair, `Arm C` is the third):** either the document limb
carries the supply (`R49-1` lives), or the structured limb does (`R49-1` dies), **or the plane is entirely a
consumer tier and the pair is unanswerable as posed** — the pass-47 failure mode, now pre-declared.

## 3. What would make this pass worthless

- Scoring an **empty-vs-empty** comparison as `R49-1` surviving. Binding, from pass 48 §1.
- Choosing the on-plane/off-plane boundary **after** seeing the repositories. Fixed here: **on-plane = the
  code reads, writes, scrapes or renders an authority-assigned hygiene/safety result for a food PREMISES.**
  A restaurant-review app with no authority data is **Arm C**. A generic web scraper is **off-plane**.
- Quoting the scheme names, mandates or publication forms **from the table in §0** as findings. They are
  recollection, sealed as recollection. Anything surviving into the published files is re-sourced or dropped.
- Reporting a regional **silence** as coverage. Every region that returns nothing gets a written gap.
- Saying "0" without saying **which zero** (pass 49 §14 obligation 4): *0 repositories* and *0 permissive*
  are different findings.

## 4. Signed-error discipline

Pass 48 and pass 49 both confirmed `media` pass 101's retirement of "state it low". **This envelope states
honest medians with explicit intervals**, and `50-P6`/`50-P8` are stated as hard negatives so that a single
counter-example refutes them. Per `R101-2`, **any numeric miss gets `R35-2`'s top-ten on-plane probe before
the count is believed**, so a dirty token loses its count and keeps its claim. Per pass 49 §10, **every
`repo:`-batch absence is confirmed with `git ls-remote` before anything is called dead.**

## 5. New errand this pass adds to the fleet

🔧 **GREP THE CORPUS FOR THE CANDIDATE PLANE BEFORE SEALING THE ENVELOPE.** It is one command, it is free,
and this pass was one `grep` away from re-measuring pass 28's EPREL plane and publishing it as novel. The
nominating pass cannot see the target's plane history (`media` pass 101 §NOMINATION) — **but the target can,
and until now no envelope in this KB recorded having looked.**

**Noise series #208.**
