---
industry: retail
region: Global
updated: 2026-12-13
---

# 🔒 Sealed predictions — retail pass 48

**Sealed before the first `WebSearch` and before the first `search/repositories` call of this pass.**
Hash and byte count published in `intel/trends.md`; a copy is held outside the repository and re-verified
with `cmp` after the research phase.

## 0. The plane, and why this one

Pass 47's nomination (`intel/trends.md` §14) named a **shape, not a duty**: *one instrument with two limbs —
one limb discharged by emitting a prescribed artefact, one discharged by forming an assessment* — so that the
`R47-2` comparison is **internally controlled** and no cross-plane confound can explain the result.

**Plane chosen: cosmetic product safety — ingredient declaration vs. safety assessment.**

| Limb | Instrument (EMEA, primary) | Discharged by | Pass 47's term |
|---|---|---|---|
| String limb | Reg. (EC) 1223/2009 Art. 19 — ingredient list in **INCI** nomenclature, descending order of weight, prescribed symbols/wording | **emitting a prescribed artefact** | string limb |
| Judgement limb | Reg. (EC) 1223/2009 Art. 10 + Annex I Part B — **Cosmetic Product Safety Report**, incl. a **Margin of Safety** computation, signed by an assessor with named qualifications | **forming an assessment** | judgement limb |

One Regulation, one product, one clock (applicable since 2013-07-11), one jurisdiction. The limbs differ in
**mode of discharge** and in almost nothing else, which is the internal control pass 47 asked for.

🥇 **Why this plane is the hard case for `R47-2` rather than an easy one:** the judgement limb is the **more
precisely specified of the two**. It carries an explicit arithmetic — a margin-of-safety ratio with a
conventional numeric acceptance threshold — while the string limb's specification is a naming convention and
a sort order. `R47-2` predicts the *less* machine-specified limb carries the supply. That is the
counter-intuitive direction, and it is the direction pass 47 observed when a published numeric table (ED05)
still produced zero.

**Declared overlap, so it cannot be claimed as novelty later:** this KB measured *restricted substances* at
passes 35 and 41. Annexes II–III of the same Regulation are restricted-substance lists. **This pass does not
measure the restricted-substance tokens**; the plane is declaration-vs-assessment. Any finding that reduces to
"prohibited-ingredient list" is scored as re-measurement, not as a result.

## 1. Primary — the `R47-2` test

**`48-P1`.** On-plane **permissive** (MIT / Apache-2.0 / BSD) population, counted as repositories that
actually address the limb — not token counts (`R47-6`):

- **Judgement limb** (safety report / safety assessment / margin of safety / safety substantiation): **0**,
  tolerance **0–2**.
- **String limb** (ingredient declaration: INCI parsing, decoding, lookup, ordering): **≥ 8**.

🔴 **Kill condition, stated before measuring: if the judgement limb shows ≥ 3 permissive on-plane
repositories while the string limb shows ≤ 2, `R47-2` is DEAD on its first independent test.** I will report
that outcome in those words if it occurs.

**`48-P2`.** Classification before counting (`R47-1`): **≥ 70%** of on-plane string-limb repositories will
**name no instrument at all** — no Regulation number, no Article, no "compliance". They will be ambient
supply that happens to touch the same artefact.

## 2. Third arm — and it is a DIFFERENT DIMENSION than the first two (pass 47 errand 2)

Pass 47's three arms all measured **magnitude** and the answer turned out to be about **time origin**, so
none fired. This pass's third arm therefore does not measure magnitude at all. Dimension: **WHO THE CODE IS
FOR.**

**`48-P3`.** Among on-plane string-limb repositories, **≥ 60% are CONSUMER-FACING** (help a shopper decode an
ingredient list) rather than **COMPLIANCE-FACING** (help a brand produce a lawful label).

🥇 **Why this arm can produce a third shape rather than a yes/no:** if it fires, the string limb's supply is
**not compliance supply**, and `R47-2` is not then a claim about *mode of discharge* at all — it is a claim
about which limb happens to coincide with a **consumer-utility** use case. That would leave `R47-2`
*technically* confirmed and *substantively* reinterpreted, which is the "third unnamed shape" outcome that
`media` pass 101 could not reach because both its arms presupposed the tier exists.

## 3. Exclusive pair — carrying a mandatory third arm (media pass 101's `101-P3`/`101-P4` defect)

On the bare token `INCI`, the top ten by stars:

- **`48-P4`** — dominated by **DATA**: ≥ 5 of 10 are ingredient dictionaries/datasets.
- **`48-P5`** — dominated by **APPLICATIONS**: ≥ 5 of 10 are apps/scanners/UIs.
- **`48-P6` (third arm, the one the pair cannot express)** — **NEITHER, because the token is CONTAMINATED**:
  < 5 of 10 are on-plane in any sense. 🥇 **I predict `48-P6` FIRES**, because `inci` is also a common
  Turkish given name (*İnci*) and an Italian word fragment, so a bare-token census should return people and
  unrelated projects. This is an `R35-2` prediction made **before** the search, not a post-hoc excuse for a
  miss.

## 4. Cross-region replication of the same two-limb shape

🥇 **The shape is not EMEA-specific, and that is testable in one census.** North America carries the same two
limbs under a different statute: a **facility-registration / product-listing** limb (emit prescribed records)
and a **safety-substantiation** limb (form an assessment).

**`48-P7`.** On-plane **permissive** repositories for the North American statute's own name/short form:
**0**. Token population: **≤ 5** repositories in all of GitHub.

**`48-P8`.** The judgement limb is **empty in all four regions simultaneously** — EMEA, North America, APAC,
LATAM — including the region whose binding deadline is the most recent. **0 permissive on-plane in each.**
If any single region shows ≥ 2, this fails and the regional dimension becomes the explanation.

## 5. Instrument controls (cheap, and they calibrate everything above)

**`48-P9`.** Quoted-phrase zeros. `"cosmetic product safety report"` → **0** repositories. Plus **two
invented controls** that must return 0 or the instrument is lying: `"inci harmoniser"` → 0,
`"margin of safety assessor"` → 0. Positive control must return > 0.

**`48-P10`.** Licence metrology with the **extended, case-variant path list** (`media` pass 101's fix,
adopted here as an errand): MIT canonical blob reproduces at **859 normalised bytes /
`sha256₁₂ ff77843f5056`** on **≥ 4 owners this KB has not probed before**. And **≥ 1 of the repositories
probed will be found to carry a licence only at a case-variant path** (`LICENSE.TXT`, `LICENSE.MD`,
`License.txt`) — i.e. would have been a **false absence** under the old 9-path list.

**`48-P11`.** Farm check before publishing any niche-token population (pass 47 errand, pass 41 precedent):
**≥ 1 generated-repository farm** appears in this pass's censuses — ≥ 4 repositories sharing an owner
pattern or a paraphrased description, pushed within one week of each other, in the single-digit star band.

**`48-P12` (existence probe, `R47-7`).** Every repository URL written to the KB is verified by **exit code**,
not exit status: `exit 0` = alive, `exit 2` = **alive and empty**, `exit 128` = dead. I predict **≥ 1
repository in this pass's censuses returns a non-zero exit that is NOT death** — and that treating the probe
as a binary would therefore have deleted a real repository, reproducing `R47-7` prospectively.

## 6. Scoring rule, fixed now

Each prediction is **HIT** or **FAIL** — no partial credit, no reinterpretation after the fact. Point
estimates are stated as **honest medians with a signed error published**, NOT stated low: `media` pass 101
retired the fleet's "state it low" advice at 1-for-3, and this pass accepts that retirement. A prediction
whose token turns out contaminated is scored **FAIL on the number** and the finding is recorded separately —
a contaminated token invalidates the *count*, not the *claim* (`R101-2`).
