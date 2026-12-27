# Pass 67 instruments — the extended-warranty / service-contract plane

Run order, and every one of them was run this pass. Read the OUTPUT, never the exit status (`66-D2`).

| Script | What it does | Controls |
|---|---|---|
| `probe.sh` + `fmt.py` | GitHub `search/repositories` count + top-N by stars, with licence, **measured default branch** and push date | the declared probe vocabulary is fixed in the sealed envelope before any run |
| `exists.sh` | Existence by `git ls-remote --symref`, printing the **measured** default branch | negative control asserted **last and before any verdict**; prints `NO-REF-LINE (absent OR denied OR mistyped)` because through this proxy those three are indistinguishable (`66-D3`) |
| `fetch_lic.sh` | Licence **bytes** at eight spellings on the **measured** branch | never hardcodes `/main/`; this pass measured `master`, `19.0`, `20.0`, `develop` and `trunk` |
| `yearless_copyright.py` | 🥇 **Diagnoses `67-R2`**: `pass57_mitnorm.py` requires `\d{4}` on the copyright line, so a year-less holder leaves bytes in the digest and canonical MIT is reported `UNRECOGNISED` | `--self-test` **5/5**, asserted pre-scan; the 34 B control matches the field measurement exactly |
| `concept_probe.sh` | 🥇 **Enforces `67-R1`/`Pattern P67-8`**: stem probe over headings + spine-repo grep + denominator in code, instead of a phrase list | prints the headings so they are **read**, not counted |

**`yearless_copyright.py` is a DIAGNOSTIC, not a patch.** Method obligation §5 says re-measure, never repair:
`compose/pass57_mitnorm.py` is left exactly as committed so a later pass can fix it deliberately.

**`concept_probe.sh` found this pass's own `67-D5`** — a duplicate EMEA finding — when run against this pass's
own output before the commit. That is what it is for.
