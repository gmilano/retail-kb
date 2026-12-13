---
industry: retail
region: Global
updated: 2026-12-13
---

# Sealed predictions — pass 44 (retail)

**Sealed before the first `WebSearch` and before the first `search/repositories` call of this pass.**
A copy is held outside the repository and re-verified with `cmp` before scoring.

**Plane chosen:** **textile fibre composition labelling** — *what fibres is this garment made of, in what
percentages by weight, expressed in which statutory names, within which statutory tolerance?*

**Why this plane answers pass 43's nomination.** Pass 43 nominated a *shape*, not a duty: a plane where the
**legally decisive step is technically dull** and the **technically fascinating step is legally trivial** —
the opposite alignment to EUDR. Textile labelling is that shape in its purest retail form:

- **Legally decisive / technically dull:** a closed statutory vocabulary of fibre names, percentage-by-weight
  arithmetic, a statutory manufacturing tolerance, aggregation rules for minor fibres, and rules governing
  the words "100%", "pure" and "all". Arithmetic over a lookup table. Interesting to nobody.
- **Technically fascinating / legally trivial:** identifying fibre or fabric from an image or a near-infrared
  spectrum, garment attribute extraction, fashion classification. **No law requires any of it.**

**Virginity declared honestly:** this duty is NOT in pass 43's forbidden list, and it has never been a plane
here. It has been *touched once*: pass 28's pre-market-register census carried a single row for EU textile
labelling (1007/2011) recording *"no register at all — label-only duty"* and the token count
`fibre composition textile` = **2**. **That prior count is reproducible and I will reproduce it.**

**Governing instruments I expect to be load-bearing** (named from memory, all **UNVERIFIED** until checked):
Regulation (EU) No 1007/2011 (EMEA); the US Textile Fiber Products Identification Act and 16 CFR Part 303,
plus the care-labelling rule 16 CFR Part 423 (North America); Japan's Household Goods Quality Labelling Act
and China's GB 5296.4 / GB/T 29862 (APAC); Mercosur/Inmetro textile labelling requirements (LATAM).

⚠️ **Standing rule inherited from pass 43 (`43-P4`): a repository slug inside a sealed envelope confers no
existence.** Every slug written below is marked **UNVERIFIED** and must be resolved by a batched `repo:`
call before it is scored or published.

---

## The predictions

### `44-P1` — token census, honest median with signed error published

No "state it low" (retired by `media` as 1-for-3). Honest medians:

| token | predicted median | predicted range |
|---|---|---|
| `fibre composition textile` (reproducing pass 28) | **2** | 1–6 |
| `"fibre composition"` quoted | **9** | 2–30 |
| `textile fibre` | **60** | 20–200 |
| `"fiber content"` | **40** | 10–150 |

**Scored on the signed error of each, not on a pass/fail of the band alone.**

### `44-P2` — FOUR arms, one of which is "the tier is empty"

`media` pass 101 lost two predictions because an exclusive pair presupposed the tier existed. The arms for
the **statutory-step tier** (code that implements the fibre-name vocabulary and the percentage/tolerance
rules):

- **Arm A** — ≥1 **permissive** repo at **≥100★** implementing the composition declaration ⇒ **`R43-2` is DEAD.**
- **Arm B** — a populated permissive tier whose ceiling is **1–99★** ⇒ `R43-2` survives; population exists.
- **Arm C** — **the tier is EMPTY** (0 on-plane repositories at any star level).
- **Arm D** — artefacts exist but are **non-permissive or data-only** (no program implements the rules).

**I predict arm C**, with **D** as the fallback. **A would kill `R43-2` on its first independent test.**

### `44-P3` — the fascinating step is large and permissive

≥1 permissive repository at **≥1,000★** on fashion/garment/fabric classification or attribute extraction.
**Predicted: HIT.**

### `44-P4` — the interest:consequence ratio

`star ceiling of the fascinating step ÷ star ceiling of the statutory step` **≥ 100×**. If the denominator
is 0, **record ∞ and say so** rather than silently dropping the comparison.

### `44-P5` — regulator hosts

Of four primary-source hosts attempted, **≥3 fail to resolve** (DNS or proxy). This would be the
**fourteenth consecutive pass** with no primary regulator text.

### `44-P6` — the vocabulary as data

**0** permissive repositories publish the statutory fibre-name list (the EU Annex I names and/or the FTC
generic names) as a machine-readable dataset. This is the single cheapest artefact on the plane and the
one a studio would most want to find.

### `44-P7` — farm gate

**≥1 generated-repo farm** surfaces in a niche token (pass 43 found four). The gate runs on **every** 0★ row
I intend to cite, plus a cross-owner name-collision check.

### `44-P8` — licence metrology

- **≥1 MIT `LICENSE` byte length NOT in** {1064, 1066, 1069, 1070, 1075, 1076, 1077, 1081, 1082, 1087}.
- **Every genuine Apache-2.0 file lands in 11,356–11,360 B** (eighth consecutive confirmation if it holds).

### `44-P9` — the repaired licence probe

Pass 43's errand 1 replaces the path list with `git ls-tree -r` + case-insensitive match. **Predicted: 0
false absences**, against the path list's 1 (`openforis/sepal`) last pass and 1 (`ip2location-go`) in `media`.
**A disagreement between the API licence badge and the probe is evidence about the PROBE.**

### `44-P10` — the regional inversion

**APAC carries the most mandates on this plane** (Japan, China, Korea, India all label textiles by statute)
and yet yields **≥2 hard zeros** on local-language or jurisdiction-specific tokens. If APAC yields a
populated permissive tier, the "mandates without code" reading is wrong.

### `44-P11` — source conflict

**≥1** conflict in dates, numbering or figures across secondary sources, recorded as a `G44-n` gap rather
than resolved by picking the prettier number.

### `44-P12` — 🥇 my contrarian call, and the mechanism `R43-2` does not name

`R43-2` says open supply tracks technical interest. I predict a **third thing**: the statutory step **does**
get implemented, but as **product-attribute schema inside general commerce platforms** (attribute sets,
product taxonomies, PIM field definitions) where it is **invisible to every plane token**. If I find the
rules implemented inside a commerce/PIM codebase while plane tokens return ~0, then **both** `R43-2` and
arm C are measuring token visibility rather than supply — and the fleet has been reading **token emptiness
as absence** for 44 passes.

### `44-P13` — the coming mandate

The **ESPR delegated act for textiles** (the digital product passport for apparel) is **not yet adopted** as
of this pass's date, so the plane's dated mandate remains the 2011 labelling regulation rather than the DPP.

### `44-P14` — the unstarred corollary

Pass 43's closing corollary — *a plane reported as having no open tier may simply have an unstarred one* —
predicts **≥1 genuinely article-precise artefact at 0–2★**. Star ceilings measure attention, not supply.

---

**Scoring discipline:** every id above is scored individually, HIT / FAIL / HALF, with the signed error
printed for the numeric ones. **Failures are reported as the most valuable results when they are.**
