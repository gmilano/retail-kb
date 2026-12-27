# `p68-returns` — instruments of pass 68, the returns / reverse-logistics plane

Three instruments, each written because a measurement this pass made was wrong or nearly wrong.

## `body_probe.sh` — the fix for `67-R1`'s scope (`68-R1`)

Pass 67 caught pass 66 certifying a worked plane as virgin, published the rule *"probe the CONCEPT, stems and
synonyms, not a phrase list"*, and wrote `p67-extended-warranty/concept_probe.sh` to enforce it. **Then pass 67
nominated the returns plane as never censused**, on a true measurement: `reverse logistics` = 0 of 3,164
headings. The plane had been censused 34 days earlier across all eight content files and all four regions.

`concept_probe.sh` greps `^#{1,6} .*stem`. **A KB writes its headings as narrative and its findings as prose.**
Ten of fifteen plane terms returned 0 headings and non-zero body — unreachable by a heading probe at any
vocabulary. This script probes **both**, prints the denominator beside the verdict, scopes prevalence to the
terms the KB actually holds (`68-D7`), and has a `--spine` mode.

    ./body_probe.sh . 'reverse logistic' 'refund' 'deadstock'
    ./body_probe.sh --spine . OCA/rma mage-os/module-rma

**On its first run it stopped 12 already-published repositories and one already-published EU regulation from
being republished as discoveries.** Run `--spine` on every candidate **before writing a row**, not after
nominating.

⚠️ **Read the `68-D8` header note before choosing a control token.** This pass asserted
`zzznosuchtermzzz` at 0/0, published that measurement, and broke its own control inside the same pass — the
token now has body hits in this repository. **Generate the control fresh per run and keep it out of the commit.**

## `owner_concentration.sh` — the farm detector (`68-R6`)

`virbahu` holds **401 repositories** (94 pushed in one day, all 4 KB, 91/100 at 0★) and **6 of
`topic:reverse-logistics`'s top 20**. `ishandutta2007` holds **6,798 repositories, 6,329 of them `Awesome-*`**,
and owns `topic:returns-management`'s #1 — at 2★. **Two accounts, 40 % of the most specific topic's top 20.**

    ./owner_concentration.sh 'topic:reverse-logistics' 'topic:returns-management'

Refuses to bless a ceiling when the top two owners hold ≥ 30 % of the ranked set. **Run it before reading a
star ceiling.** A farm's 1★ is competitive on a plane whose genuine ceiling is 23★.

## `topic_probe.sh` — count *and* ceiling together (`67-R4`)

One topic is never THE topic. Prints `total_count` and the top 8 by stars with licence and **measured default
branch** for every probe, so the sibling-topic comparison is mechanical. This plane returned branches `19.0`,
`master`, `dev` and — on `topic:refund`'s 243★ star leader — one literally named **`rm`**. A hardcoded
`/main/` fabricates absence here.

    ./topic_probe.sh 'topic:rma' 'topic:returns-management' 'topic:reverse-logistics' 'topic:recommerce'

## Instruments NOT in this directory, and their standing status

- `compose/code/p67-extended-warranty/exists.sh` — existence by `git ls-remote --symref`. **34/34 this pass.**
  Never `curl -sI` (17th consecutive pass of a uniform 403 through this proxy).
- `compose/code/p67-extended-warranty/fetch_lic.sh` — grant bytes on the **measured** branch, 8 spellings.
- `compose/code/p65-right-to-repair/grant_fingerprint.py` — self-test **5/5**. 🔴 **`68-D3`: its normaliser does
  not collapse line-wrapping, so two byte-identical-once-reflowed AGPL files report different grants.
  Recorded, not repaired.**
- `compose/pass57_mitnorm.py` — 🔴 **NEGATIVE VERDICTS REMAIN EMBARGOED** (`67-R2`: the `\d{4}` at line 76
  rejects canonical MIT when the holder omits the year; reproduced out of sample this pass on
  `mage-os/module-rma`, 1,054 B vs canonical 1,020 B, the 34-byte delta being
  `Copyright (c) Mage-OS Association\n`). 🔴 **`68-D4`: it is also the only instrument in this repository with
  no `--self-test`.**
- `compose/pass56_tablegate.py` — 🔴 **`68-D1`: it takes a ROOT DIRECTORY and `rglob`s it. Given a FILE path it
  scans nothing and prints "0 data rows · 0 empty data rows", which is indistinguishable from a pass.** Always
  invoke it as `python3 -I compose/pass56_tablegate.py .` and **read the row count next to the verdict.**
