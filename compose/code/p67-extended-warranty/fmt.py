import json, sys
d = json.load(sys.stdin)
print("total_count:", d.get("total_count", "ERR"))
for i, r in enumerate(d.get("items", []), 1):
    lic = (r.get("license") or {}).get("spdx_id", "NONE")
    desc = (r.get("description") or "(no description)")[:150]
    print("%2d. %-46s %6d* %-14s br=%-12s push=%s" % (
        i, r["full_name"], r["stargazers_count"], lic,
        r["default_branch"], r["pushed_at"][:10]))
    print("     " + desc)
