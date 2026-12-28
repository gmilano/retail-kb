# p78 — the suffixed dual-licence family, probed across the whole 1,418

Instrument for pass 78. Plane pre-declared by `intel/trends.md` pass 77 §12; bar transcribed verbatim into
`compose/predictions_pass78.md` §1 `78-P1` and sealed in its own commit (`db91e18`) **before the first
research search**.

## What it does

`probe.sh` reads the spine — `compose/code/p73-ellipsis-class/norm_final.tsv`, blob
`45a45e7653de9482d6cd2bfafe33de48c50c0179`, **1,418 rows**, the exact blob the pass-77 nomination named —
and for every row probes the five suffixed spellings declared in advance (`67-R4`):

    LICENSE-APACHE  LICENSE-MIT  LICENSE-BSD  LICENSE-APACHE-2.0  LICENSE-MIT.md

at **each row's own `branch`, read from the spine and never guessed**, over `raw.githubusercontent.com`.
**7,090 probes = 1,418 rows x 5 spellings.** Status is read from the **last** `HTTP/` line (`181-R1`), so a
redirect chain cannot be mistaken for the final answer.

## Controls (run BEFORE the sweep; a broken probe publishes nothing)

- **C1 positive** — `spruceid/isomdl` must return 200 for **both** `LICENSE-MIT` and `LICENSE-APACHE`.
  Measured 200/200, and re-verified **inside `probes.tsv` itself** rather than by a side call.
- **C2 negative** — `LICENSE-THIS-FILE-DOES-NOT-EXIST-p78` must 404. Measured 404.
  Without C2 a proxy that answers 200 to everything would have produced a 7,090-row "finding".
- **C3** — every figure is computed by `count.sh` from files on disk **after** the loop ends, never inside
  the success branch (`187-D3`: an instrument that counted inside the branch printed a false `0`).
- **C4** — no published row is typed; `verify_rows.sh` generates them (`187-D5`: 44.4 % of hand-typed rows
  were wrong against 0 % of generated rows in the same pass).

## Result

**9 (row, newly-found-path) hits across 7 repositories, 7 distinct owners.** Channel: 12 x HTTP 200,
7,078 x HTTP 404, **zero other statuses** across 7,090 requests.

`78-P1` asked for >= 12 repositories. **Measured 7. REFUTED.**
`78-P4` asked for >= 3 distinct owners. **Measured 7. HIT** — and 7 owners over 7 repositories is
**perfect dispersion: no owner contributes two.**

## Files

| file | what it holds |
|---|---|
| `probe.sh` | the sweep, 24-way parallel |
| `controls.sh` | C1 and C2, run before the sweep |
| `count.sh` | every figure, computed after the loop (C3) |
| `probes.tsv` | all 7,090 probe results: `slug · branch · published_path · candidate · http` |
| `newly_found.tsv` | the 9 hits: a 200 on a path that is **not** the row's own published path |
| `owners.txt` | the 7 distinct owners |
| `verify_rows.sh` | generates published table rows, licence read at the bytes (C4) |
| `verified_rows.tsv` | 28 candidate rows with badge, bytes, first line |
| `rows_to_verify.txt` | the slug list fed to the verifier |

## Reproduce

    bash compose/code/p78-suffixed-family/controls.sh      # must print 200/200 then 404
    bash compose/code/p78-suffixed-family/probe.sh out.tsv # ~7,090 requests
    bash compose/code/p78-suffixed-family/count.sh
