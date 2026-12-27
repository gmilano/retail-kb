---
industry: retail
region: Global
updated: 2026-12-27
---

# Scorecard — Pass 77 (2026-12-27)

> Scores `compose/predictions_pass77.md`, which was sealed in its own commit (`c3b6d47`) **before the first
> research search of this pass**. The envelope is never annotated; this file is the only place outcomes
> are recorded. **4 HIT · 2 REFUTED**, and the single most important line in this file is that **one of
> the four HITs is not a forecast at all** — see `77-P1`.

## Summary

| slot | subject | bar | measured | verdict |
|---|---|---|---|---|
| `77-P1` | largest grant class grows under the patched gate | ≥ 696 bodies | **696** | 🟡 **HIT, as a READ** |
| `77-P2` | suffixed dual-licence halves in the named 120 | ≥ 5 slugs | **2** | 🔴 **REFUTED** |
| `77-P3` | genuinely-new retail agent repositories | ≥ 8 | **13** | ✅ **HIT** |
| `77-P4` | Mexico's AI status resolves to a named dated instrument | ≥ 1 | **1** | ✅ **HIT** |
| `77-P5` | an APAC instrument bearing a 2027 date | ≥ 1 | **4** | ✅ **HIT** |
| `77-P6` | REUSE carriers in the same named 120 | ≥ 2 | **0** | 🔴 **REFUTED** |

## `77-P1` — HIT at exactly its bar, and the rationale that justified the bar is REFUTED

- **Bar:** the largest `both_fp` class holds ≥ 696 bodies. **Measured: 696.** Pre-patch 695 → post-patch
  **696**, **delta `+1` body** [unit = bodies]. The bar is met **by one repository**:
  `smukh/a11y-agent-skills`, whose `LICENSE` moves from `12125190f6bc` @ 926 B to canonical MIT
  `56959050891f` @ 1,020 B.
- 🔴 **THE RATIONALE SEALED WITH THE BAR IS REFUTED.** The nomination's stated reason was *"the patch adds
  text that is IDENTICAL across all canonical Apache-2.0 bodies, so it should MERGE near-duplicates rather
  than split them."* Measured on the committed corpus, **the Apache-2.0 class merged nothing**: pre-patch
  `633e88218309` held **196** bodies and post-patch `406b7e107ef1` holds **196** — **relabelled wholesale,
  cardinality preserved exactly**. **Four of the top six pre-patch classes were relabelled wholesale with
  their counts unchanged** (196→196, 54→54, 19→19, and 23→23 into a shared bin). Only **5 of 248**
  post-patch classes are formed from more than one pre-patch class.
- **The bar was therefore met for a reason unrelated to the mechanism that was offered for it.** A correct
  prediction whose rationale is wrong is **not** a validated model. ⇒ `Pattern P77-1`.
- 🔴 **AND THE SLOT IS NOT A FORECAST** (`77-D1`, declared in the envelope at seal time, not after):
  the `both_fp` column that decides it was **committed by pass 76 itself** at `006eab4`. The verdict is a
  deterministic function of bytes already in this repository when the nomination was written. **Scored as a
  READ.** It is marked 🟡 rather than ✅ for that reason alone.

## `77-P2` — REFUTED, 2 against a bar of 5, and the finding is the PREVALENCE

- **Population (named in the seal, generated never typed):** the first 120 distinct slugs in byte order
  from `norm_final.tsv` @ blob `45a45e76...`. **840 probes** at 7 paths [unit = probes].
- **Measured: 2 of 120 slugs (1.7 %)** carry a suffixed grant file [unit = repositories].
  - **`DaneSlattery/hx711` carries BOTH `LICENSE-APACHE` and `LICENSE-MIT`** — a genuine dual grant, and
    **this KB publishes only one arm of it.** `Pattern P76-6` reproduced on a second repository after
    `spruceid/isomdl`.
  - `Canner/WrenAI` carries `LICENSE-APACHE-2.0`.
- **The refutation is more useful than the hit would have been:** at **1.7 %**, probing all 1,418 rows
  yields an expected **≈ 24 half-published grants** — small enough that pass 76's nomination 2 was right to
  ask for it, and large enough that it is worth a pass. **The bar of 5-in-120 (4.2 %) was 2.5× the real
  rate.** Bound stated: 120 of 1,418 is **8.5 %** of the corpus and is the FIRST 120 in byte order, not a
  random sample.
- **Controls:** the probe returned **3 × HTTP 200 and 837 × HTTP 404** — both outcomes present, so the
  zeros are the channel answering, not the channel failing (`187-D4`).

## `77-P3` — HIT, 13 against a bar of 8, every licence read at the bytes

- **13 slugs** absent from this KB's 1,804 published slugs, **all 13 existence-verified** by
  `git ls-remote --symref`, **12 with the licence body fetched and fingerprinted** [unit = repositories].
- **11 of 12 are canonical MIT `56959050891f` @ 1,020 B normalised**, raw spread **1,061–1,130 B** — the
  whole raw spread is the copyright line, exactly as `Pattern 65` predicts.
- **`popcorn8912/oict` is `406b7e107ef1` @ 9,713 B** — **canonical Apache-2.0 under the patched gate**, and
  it **independently reproduces the post-patch Apache identity computed from the committed corpus in the
  same pass, from a body fetched over the network.** That cross-check was not planned and is the strongest
  single piece of evidence that the republished column is right.
- **`aaadanzghe/ecommerce-content-agent` is on `master`, not `main`** — caught by reading `--symref` rather
  than guessing the branch (`75-P3`).

## `77-P4` — HIT, with the distinction the bar did not ask for

- **Named instrument with a date:** *Ley General para Regular y Fomentar el Uso de la Inteligencia
  Artificial*, **presented in the Senate 2026-12-10**, turned to *comisiones unidas de Inteligencia
  Artificial y de Estudios Legislativos*. Reported as 240 articles, 14 titles, 11 transitorios, creating an
  *Autoridad Nacional en Inteligencia Artificial*.
- 🔑 **The bar is met and the honest reading costs it its force:** the date is a **presentation** date, not
  a compliance date, and the initiative **itself states that Article 73 of the Constitution must be
  reformed first**. **Mexico has no general AI law in force**; what exists is sectoral. ⇒ `Pattern P77-4`.
- **Source quality declared:** legislative-tracking sites and trade press, **not** the Gaceta del Senado.
  Marked **NOT CITABLE to a client** on the strength of these sources alone.

## `77-P5` — HIT, 4 instruments against a bar of 1

Korea's **AI Basic Act** (earliest fining **2027-01-22**), Vietnam's **Law on AI** (existing systems
**2027-03-01**; sectoral systems **2027-09-01**), India's **DPDP Act** (full compliance **2027-05-13**), and
Singapore's **MAS AI risk-management guidelines** (financial institutions **2027-10-07**). **Dates reported by secondary trackers that disagree with one another**; recorded as a
range-bearing claim, not a citable date. **No retail-specific APAC instrument was found** — every one of
the four is a general AI or data law that reaches retail as a deployer.

## `77-P6` — REFUTED, 0 against a bar of 2

- **0 of 120** slugs carry `.reuse/dep5` or `REUSE.toml` [unit = repositories].
- **Pooled with pass 76's sample: 1 carrier in 278 slugs sampled = 0.36 %.** The REUSE convention is
  **effectively absent** from this corpus. **Recommendation recorded: stop probing for it per-pass**; a
  0.36 % rate does not repay 2 probes × 1,418 rows. This closes pass 76's nomination 3 with a measurement
  rather than leaving it open a third pass.

## Defects of this pass

- **`77-D1`** (declared at seal time) — **pass 76's flagship nomination for this pass was not a
  prediction**: the deciding bytes were committed in the same commit as the nomination. Third occurrence of
  this family in the fleet after `74-D1` here and `186-D2`→`187-D1` in `media`, and the **second** time it
  appears inside a nomination written for a successor pass.
- **`77-D2`** — **pass 76's nomination misstates the class it asks about by 173.75×.** §12 clause (c) reads
  *"under the pre-patch gate, **four repositories** shared `56959050891f`"*. The class holds **695 bodies**,
  a figure **this KB published twice itself** (`intel/trends.md` lines 15583 and 15900). The nominator
  appears to have transcribed *"Four of the eight normalise to canonical MIT"* — a count from a sub-sample
  of 8 — as the size of the class. **A cardinality lifted out of its denominator.** Measured at seal time,
  zero network. ⇒ `Pattern P77-2`.
- **`77-D3`** — **this pass's own instrument printed the wrong label.** `mechanism.py` headed its listing
  *"the six newly-emptied bodies"* and then printed **nine rows**. The true arithmetic is
  **8 − 3 + 9 = 14**: 9 newly emptied, **3 rescued**, 5 unchanged. The `+6` in the heading was the NET
  change written as though it were the gross. Caught by cross-reading the transition map against the row
  listing, and corrected before publication. **The published figures are the generated ones.**
- **`77-D4`** — **a positive control was written from a guessed slug and returned 0.** The control token
  `nvidia-ai-blueprints/retail-shopping-advisor` does not exist; the published slug is
  `retail-shopping-assistant`. A guessed control that fails is indistinguishable from a broken probe —
  exactly `187-D4`. Caught immediately by printing the matching slugs instead of trusting the count.

## Hygiene

- Gate self-test **10/10 passed**, controls asserted **pre-scan**, quoted in full in `agents/top.md`.
- **Join asserted total before any row was republished:** 1,418 keys both sides, **0 orphans either way**.
- **`recensus.tsv`'s `stored_*` columns reproduce the published `norm_len`/`fingerprint12` 1,418/1,418
  exactly** — the control that makes the pre/post comparison admissible at all.
- **Arm-A control 1,418/1,418 `OK`.**
- Republished columns **generated from the committed TSV, never typed** (`75-D5`, `187-D5`).
- **`curl -sI` not used**; status read from `curl -D -`, last line (`181-R1`). **16th pass.**
