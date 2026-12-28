# p79 — read every grant at the bytes before publishing a row

`verify.sh` probes **14 licence spellings** per repository on `raw.githubusercontent.com` and keeps every
body that returns HTTP 200. The spelling list includes lower-case `license.md` (whose omission produced
`78-D1`) **and** `license.txt` — which is where `frappe/erpnext` actually keeps its grant, so an
8-spelling list reports a 42,550★ ERP as ungranted.

`gate.py` runs every fetched body through the committed normalisation gate and reports
`raw_len · norm_len · fingerprint12`, flagging any body that does not reproduce canonical MIT.

## Results this pass

- **280 probes, 21 × HTTP 200, 217 × HTTP 404 on the main sweep; zero other statuses.**
- **8 of 14 agent bodies normalise to `56959050891f` @ 1020 B — canonical MIT, exactly.**
- `lukabudik/alza-mcp-community`: MIT **plus a rider** (`03c04b3163f9` @ 1250 B).
- `medusajs/medusa`: MIT **plus `ENTERPRISE-LICENSE.md`**; cargo verified 3/3 with a negative control
  (`@medusajs/types` → `MIT`).
- `frappe/erpnext`: GPL-3.0 at **`license.txt`**, 35,149 B. **Not AGPL** — `remote network interaction`
  appears 0 times, while `Affero` appears 3 times because GPL-3.0 §13 cross-references it.

## Reproduce

```sh
printf 'owner/repo\tbranch\n' | ./verify.sh    # writes probes.tsv, found.tsv, bodies/
python3 -I gate.py                             # fingerprints every body in bodies/
```
