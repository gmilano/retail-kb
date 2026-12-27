---
industry: retail
region: Global
updated: 2026-12-27
---

# Scorecard — Pass 74 (2026-12-27)

> Outcomes for `compose/predictions_pass74.md`, which was sealed in its own commit (**`b81e5ee`**, verified
> on the remote by `ls-remote origin HEAD` == local HEAD before the first research search) and **never
> annotated**. Every figure below is reproducible from the instruments in
> `compose/code/p74-covering-noun/`.

**RESULT: 7 HIT · 3 REFUTED · 0 PARTIAL.** The three refutations carry more than the seven hits.

## Re-derivation command for the population (`70-R0`)

```
python3 -I compose/code/p74-covering-noun/split_enum.py \
        compose/code/p73-ellipsis-class/norm_final.tsv /dev/stdout
```

At the pinned ref **`ece7ff3`**: **1,418 reachable grant bodies · 241 distinct normalised lengths · 9
lengths carrying more than one fingerprint · 941 repositories on such a length · 22 distinct normalised
bodies · 9 MAJORITY · 13 MINORITY.**

## Slots

| Slot | Claim (abbreviated) | Bar | Measured | Verdict |
|---|---|---|---|---|
| `74-P1` | ≥3 of 941 carry a NOUN SUBSTITUTION | ≥3 repos | **1** | 🔴 **REFUTED** |
| `74-P2` | the 8,383 B difference is confined to the Apache APPENDIX | 0 chars outside | **0** outside (appendix@7,732; edit@7,846) | ✅ **HIT** |
| `74-P3` | GPL anchor 29,003 carries exactly one fingerprint | 1 fp | **1** fp over 54 repos | ✅ **HIT** |
| `74-P4` | ≥1 split length is within 10 B of an anchor without equalling it | ≥1 | **2** (8,379 −4 B · 28,996 −7 B) | ✅ **HIT** |
| `74-P5` | ≥1 split length is outside MIT/Apache/GPL | ≥1 | **2** (CC-BY-4.0 @14,649; a non-licence @10) | ✅ **HIT** |
| `74-P6` | ≥4 of 13 minority bodies sit at a TIE | ≥4 | **5** | ✅ **HIT** |
| `74-P7` | all 22 bodies reproduce their stored `raw_md5` | 22/22 | **22/22** | ✅ **HIT** |
| `74-P8` | the three-way classification is exhaustive | 0 need a 4th class | **5 bodies / 9 repos** need one | 🔴 **REFUTED** |
| `74-P9` | ≥1 region yields an instrument not already named | ≥1 | **0** | 🔴 **REFUTED** |
| `74-P10` | ≥1 new repo ≥100★ pushed ≤30 days | ≥1 | **11** | ✅ **HIT** |

## `74-P1` REFUTED — and the refutation is the pass's headline

The bar was transcribed verbatim from pass 73 §12 so it could not be moved. **It is not met and it is not
close.** Across all **22** distinct normalised bodies covering all **941** repositories, exactly **one**
carries a covering-noun substitution: `agentcentral-to/agent-central-mcp`, `software → metadata ×9`,
**72 differing characters over 27 edits** — the instance pass 73 already had.

🔑 **The KB nominated a CLASS on a sample of one, and its own corpus says it is a ONE-OFF.** The honest
reading is not *"the probe failed"* — the probe worked, ran clean controls, and answered. It is that
**a single vivid specimen is not evidence of prevalence**, and this KB wrote a floor of 941 repositories
around n=1.

**Bound stated:** this is a statement about **941 repositories sitting on a shared normalised length**, not
about the corpus. A noun swap that does **not** collide with another body's length is invisible to this
method **by construction** — it would simply occupy a length of its own. **The covering-noun class outside
the collision set remains entirely unmeasured**, and `74-P1`'s refutation must never be quoted as *"there
is only one narrowed grant in retail."*

## `74-P8` REFUTED — the fourth class, and it is a defect in this KB's own gate

The five bodies at normalised length **10 B** were all placed as **CLAUSE EDIT**, differing by **one
character** at offset 9. They are not clauses. They are this, in full:

```
YEAR: 2026
COPYRIGHT HOLDER: Geoffrey Manda, Nutrition Research
```

`grant_fingerprint.py`'s `_COPYRIGHT` regex strips `COPYRIGHT HOLDER:` and **does not strip `YEAR:`**, so
the folded text is **`year: 2026`** — pure party metadata — and the fingerprint **splits five grant-less
files on the copyright year**, the exact quantity the gate was built in pass 65 to remove. They normalise
to **10, not 0**, so they also **evade the gate's own emptiness control**.

The required fourth class is **PARTY RESIDUE**: *the difference is a copyright year or holder the
normaliser failed to strip.* **5 bodies, 9 repositories.**

## `74-P9` REFUTED — the regional instrument axis is SATURATED

All four regional searches ran. **Not one returned a named instrument absent from `intel/market.md` at
`ece7ff3`**: the EU AI Act, PL 2338/2023, LGPD, the ANPD, APPI, DPDP, the Great American AI Act and the
California SB series are **all already named** — `grep` counts 80 · 12 · 8 · 21 · 18 · 6 · 6 at seal time.

🔑 **What the sweep returned instead was a dated ADVANCE on an instrument already named**, which the sealed
claim does not credit: Brazil's **PL 2338/2023** had **urgency approved in the Chamber of Deputies 298–154
on 16 December 2026** with a substitute text from rapporteur Aguinaldo Ribeiro, where this KB currently
records it as *"awaits Chamber approval … may slip to 2027."* **A prediction keyed on NEW NAMES cannot see
a CHANGE OF STATE, and after 74 passes the regional axis yields state changes, not names.** => `Pattern
P74-5`, and **nomination 2 for pass 75**.

## Defects of this pass

- **`74-D1` — `72-D2` REPRODUCED A THIRD CONSECUTIVE PASS, BY THE PASS THAT RE-SEALED THE RULE AGAINST
  IT, TWO COMMITS AFTER SEALING IT.** `grep … | head -2; echo "grep_rc=$?"` printed **`grep_rc=0`** for a
  grep that matched nothing — `$?` was `head`'s. Caught by re-running with the redirect form, which printed
  **`1`** and **`matches=0`**. 🔑 **Pattern P72-6 is now three passes old, is quoted in this pass's own
  sealed envelope, and was violated anyway. A rule in a file is still not a rule in a habit.**
- **`74-D2` — A RAW-BYTE CHECK KEYED BY THE FINGERPRINT THAT EXISTS TO ERASE RAW BYTES.** `verify_md5.py`
  v1 keyed stored `raw_md5` by **fingerprint**; **695 of 1,418 rows share `56959050891f`**, so the dict
  kept whichever repository came last and compared one repository's bytes against another's md5. It
  reported **6 of 22 "DRIFT"** where there was **none**. Re-keyed by `(slug, branch, path)`: **22/22**.
  🔑 **The whole raw spread under one fingerprint IS the copyright line — that is the gate's design — so
  `raw_md5` is not a function of the fingerprint.** Caught by `70-R5` (cross-reading the output before
  publishing the figure), **sixth consecutive pass that habit has caught a defect**.
- **`74-D3` — THE CLASSIFIER COULD NOT DETECT THE ONE THING THE PASS EXISTS TO FIND, AND ITS OWN CONTROL
  SAID SO BEFORE ANY CORPUS BODY WAS READ.** v1 ran the covering-noun test on a **character** diff;
  `difflib` keeps shared affixes, so `software → metadata` arrives as `softwar → metadat`. Neither
  fragment is a word, the covering-noun test could never fire, and the **synthetic noun-swap POSITIVE
  control classified as CLAUSE EDIT** — a false negative on the plane itself. Repaired to a **token** diff
  **pre-scan**; all four controls then passed. ✅ **This is what `69-D2` is for.**
- **`74-D4` — THE NOISE-SERIES LOCAL MAXIMUM READ 28 IDS TOO HIGH FROM A NAIVE GREP.** `grep -oE '#[0-9]{3}'`
  over the eight content files returns **#334**, which is **ACP issue #334** — an upstream GitHub issue
  number quoted in three files — **not a noise id**. Publishing from it would have **skipped #307–#333**.
  The anchored read (ids attached to a `Noise series` phrase or a trailing `(#NNN)` stamp) gives **#306**.
  🔑 **The fleet rule says read the local maximum IN THE FILES; it does not say the files contain only
  your own ids.**
- **`74-D5` — A NAMED REPOSITORY FROM A TRADE AGGREGATOR THAT DOES NOT EXIST AT ANY OWNER.** The vertical
  sweep surfaced *"oms-erp, a Java-based open-source order management and ERP system for omni-channel
  retail, Apache-2.0, 354 stars."* `gh api search/repositories` for `oms-erp order management retail`
  returns **ZERO items**, and `mmxgn/oms-erp` returns **`ls-remote` rc=128** against a negative control
  (`gmilano/pass74-negative-control-xyz`) that also returns **128**, so the pair discriminates. **It is NOT
  published here.** A 404 is not a finding.
- **`74-D6` — `73-D6` REPRODUCED, AND PASS 73'S OWN FIGURE FOR IT WAS WRONG.** `rotation.json` again landed
  on this session's constrained branch. Measured in code: `git show origin/main:rotation.json` in
  `gmilano/globant-kb` reads **`next: 4`, `last_industry: healthcare`, `last_updated: 2026-12-24`** — not
  the **`next: 5`** pass 73 printed. **The default branch is two recorded industries behind, not one.**
  Reported to the operator, not worked around: pushing to `main` is not this session's to do.

## Controls (all asserted BEFORE the measurements they guard, `69-D2`)

`grant_fingerprint.py --self-test` **7/7** · `pass57_mitnorm.py --self-test` **7/7** · `classify.py`
synthetic **noun-swap POSITIVE** → NOUN SWAP, **bracket-swap NEGATIVE** → TYPOGRAPHIC, **deleted-disclaimer**
→ CLAUSE EDIT, **identity** → silent (**4/4, after `74-D3` was repaired pre-scan**) · existence negative
control `gmilano/pass74-negative-control-xyz` **rc=128** against live repositories **rc=0** · the
`LICENSE.md` probe run against a repository whose `LICENSE` already returned 200, so a second 200 could not
be mistaken for the first.

✅ **No instrument was patched to make this pass's corpus pass.** `grant_fingerprint.py` and
`pass57_mitnorm.py` were **not touched** — `74-P8`'s `YEAR:` finding is published as a **named defect of
the gate**, not as an edit to it, so the next pass inherits the bug and the evidence together.
`false_split.py` was re-run **as-is** and reproduced pass 73's 9 / 941 exactly.

## Standing obligations

✅ **`152-R0` DECLINED a 42nd consecutive pass.** Nothing was filed, mailed, opened as an issue, posted or
reported to any third party — **including** on a 139★ repository published as `NOASSERTION` that is
actually **PolyForm Noncommercial 1.0.0**, on a 174★ repository with **no grant file on eight spellings**,
and on nine repositories this KB recorded with a 10-byte grant. ✅ **`66-R9`** — no primary legal text was
read; every regional instrument is sourced to trade press, law-firm alerts or consultancy reports and
marked accordingly. 🔴 **`gmilano/retail-kb` still ships NO licence file for its own table rows — twenty-nine
passes old, and this pass did not fix it either.** 🔴 **There is NO `Makefile` in this repository**, so no
`make gate`, `make accuse` or `make coverage180` was run or reported.
