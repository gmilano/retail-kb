# pass 69 instruments — the duty-reclaim plane

## `substance_probe.sh` — existence, measured branch, **manifest**, and the grant from the bytes

```
./substance_probe.sh <workdir> <owner/repo> [owner/repo ...]
```

One blobless shallow clone per repository answers four questions that previously took four channels:

| Question | Old channel | This instrument |
|---|---|---|
| does it exist? | `git ls-remote --symref` | same, kept as the first gate |
| what is the default branch? | `gh api repos/{slug}` → **HTTP 403 this session** | `git ls-remote --symref` + `search/repositories` |
| **is it actually software?** | **guess 5 filenames, read 5× 404** (pass 68) | `git ls-files` → the **complete** manifest |
| what does the grant say? | fetch `raw.githubusercontent.com` at 8–15 spellings | `git show HEAD:LICENSE` — one lazily fetched blob |

`--filter=blob:none` fetches the commit and the tree and **no file contents**, so the manifest is nearly free;
`git show` then pulls exactly the one blob asked for. **That is the licence read from the bytes on the
*measured* branch with no URL guessed and no spelling assumed** (obligation 4).

### Why the manifest matters

Pass 68 called `virbahu/ai-returns-processor` "a canonical MIT grant over nothing" after guessing
`main.py`, `src/main.py`, `app.py`, `setup.py` and `returns_processor.py` and reading five 404s. **It was
right, and the method cannot distinguish "no source file" from "a source file I did not guess."**

Run over 28 artefacts on this plane, the manifest found **6 with ZERO source files (21.4 %)** — including
`kgeyyas/hs-code-classifier` (a changelog, a roadmap, a logo, a README and a canonical MIT grant),
`akretion/siscomexlib` (*"Biblioteca Python"*, no Python) and **`kgeyyas/landed-cost-calculator`, which this
KB published as an agent row on 2026-12-02 and has carried for 25 days.**

**Stars and a licence cannot tell a library from a brochure. The manifest can, in one call.**

### Channels measured in this session — they differ between sessions, so re-measure

- **WORKING** — `gh api search/repositories` (returns `default_branch`), `gh api search/code`,
  `git ls-remote --symref`, `git clone --depth 1 --filter=blob:none`, `raw.githubusercontent.com`
- **REFUSED** — `gh api repos/{slug}` and `gh api repos/{slug}/git/trees` → **HTTP 403**, *"GitHub access to
  this repository is not enabled for this session"* (second session in this fleet); **`curl -sI` → 403 for
  everything, 18th consecutive pass**

### Caveats carried forward

- **`66-D2`** — the exit status is **not** the result. Read the output.
- **`66-D3`** — `GONE` means *not reachable*. An absent repository, a private one, a renamed one and a
  mistyped slug are **indistinguishable** on this channel. Never write "deleted".
- **`69-R3`** — a repository with code and no tests is reported as such, not as a defect. It is a fact about
  the artefact, and on this plane it correlates with generated API clients (`samuelfac`: 1,279 source files,
  **0** tests).

## Repairs landed this pass, with the controls that lock them

All three were defects **recorded by pass 68**, which §5 permits a later pass to fix. **No instrument was
patched to make this pass's own corpus pass.**

| Defect | Instrument | Repair | Control that locks it |
|---|---|---|---|
| **`68-D1`** a FILE argument scanned nothing and printed a clean bill of health | `compose/pass56_tablegate.py` | argument contract: a file is scanned as one file; a missing path **exits 2**; an empty match **exits 2**; the **file count is printed beside the row count** | `compose/patterns.md` now reports **349 rows** where it reported 0; an empty directory is refused |
| **`68-D4`** `\d{4}` rejected a yearless holder, and the instrument had no self-test | `compose/pass57_mitnorm.py` | the year is **optional**, and a party line is *"begins with copyright and does not speak of a notice"* | `--self-test` **7/7**: the yearless `Copyright (c) Mage-OS Association` reconciles to canonical MIT; **canonical's published fingerprint `fe2a9817987f` @ 1,020 B is asserted UNMOVED**; and a **negative** control asserts *"Copyright notice shall be retained"* is **kept, not stripped** |
| **`68-D3`** "does not collapse line-wrapping" | `compose/code/p65-right-to-repair/grant_fingerprint.py` | 🔴 **NONE — the defect is a MISDIAGNOSIS.** `re.sub(r'\s+', ' ', …)` has been at line 85 since pass 65 | **reflow + CRLF controls** added, self-test **5/5 → 7/7**. One body at 72 cols, 96 cols, CRLF and single-line-plus-3-newlines — 3 distinct raw sizes — all give `e23d10cd2431` @ 329 B |

🔑 **`68-D3` survived a whole pass, and cost it an embargo and a sealed slot, because it NAMED NO ARTEFACTS.**
It says "two identical AGPL files" and never says which two. **A defect entry must name the two artefacts it
was observed on, or it can be neither reproduced nor retired.** That rule is this pass's nomination 4.
