"""Pass 31 — cross-jurisdiction all-in price renderer.
Written and executed by this pass. Not a third-party repo.

Charge taxonomy for one cart. Amounts in minor units of the local currency.
Each charge is typed, because every jurisdiction's rule keys off the TYPE.
"""
from dataclasses import dataclass, field
from typing import List, Tuple, Optional

@dataclass(frozen=True)
class Charge:
    kind: str      # item|service|admin|booking|handling|delivery|gov_tax|card_surcharge|optional
    label: str
    amount_min: int
    amount_max: Optional[int] = None   # None => fixed
    avoidable: bool = False            # can the consumer avoid it without buying something else?
    payee: str = "merchant"            # merchant|platform|courier|government
    @property
    def is_variable(self) -> bool:
        return self.amount_max is not None and self.amount_max != self.amount_min
    def value(self, ceiling: bool) -> int:
        return (self.amount_max if (ceiling and self.amount_max is not None) else self.amount_min)

# --- jurisdiction rules -----------------------------------------------------
# transform: AGGREGATE (one number) | ADJACENT (base + charges shown together) | DECOMPOSE (show the split)
# include: which charge kinds must be inside the headline number
RULES = {
 "US-FED": dict(transform="AGGREGATE", instrument="16 CFR Part 464", ceiling=False,
     include={"item","service","admin","booking","handling"}, scope_limited=True,
     note="Covered good or service = live-event tickets or short-term lodging ONLY."),
 "US-CA": dict(transform="AGGREGATE", instrument="Civ. Code 1770(a)(29) (SB 478)", ceiling=False,
     include={"item","service","admin","booking","handling"}, scope_limited=False,
     note="Gov taxes and reasonable shipping MAY be excluded."),
 "US-MA": dict(transform="AGGREGATE", instrument="940 CMR 38.00", ceiling=True,
     include={"item","service","admin","booking","handling","delivery"}, scope_limited=False,
     note="Total Price = MAXIMUM price the consumer must pay => ceiling of any range."),
 "UK":    dict(transform="AGGREGATE", instrument="DMCC Act 2024 s.230 + CMA209", ceiling=False,
     include={"item","service","admin","booking","handling","delivery","gov_tax"}, scope_limited=False,
     note="Admin/service/booking are mandatory; mandatory delivery belongs in the headline; UK consumer prices are VAT-inclusive."),
 "AU":    dict(transform="ADJACENT", instrument="Unfair Trading Practices Act 2026", ceiling=False,
     include={"item","gov_tax"}, adjacent={"service","admin","booking","handling","delivery"}, scope_limited=False,
     note="Mandatory transaction-based charges disclosed ALONGSIDE the base price; card surcharges and supplier-borne taxes out of scope."),
 "IN":    dict(transform="AGGREGATE", instrument="CCPA Dark Patterns Guidelines 2023, Annex 1 cl.2", ceiling=False,
     include={"item","service","admin","booking","handling","delivery","gov_tax"}, scope_limited=False,
     note="Late reveal of any such charge is the prohibited pattern; Indian displayed prices are GST-inclusive."),
 "MX":    dict(transform="AGGREGATE", instrument="LFPC Art. 7 Bis", ceiling=False,
     include={"item","service","admin","booking","handling","delivery","gov_tax"}, scope_limited=False,
     note="Monto total a pagar INCLUDES taxes/commissions/interest/insurance. Card surcharge prohibited outright."),
 "DE":    dict(transform="AGGREGATE", instrument="PAngV (Gesamtpreis) + PID 98/6/EC", ceiling=False,
     include={"item","service","admin","booking","handling","delivery","gov_tax"}, scope_limited=False,
     note="Gesamtpreis must include VAT and all other price components; B2B out of scope."),
 "BR":    dict(transform="DECOMPOSE", instrument="Senacon Portaria 61/2026", ceiling=False,
     include={"item","service","admin","booking","handling","delivery","gov_tax"}, scope_limited=True,
     note="Transport/delivery intermediation platforms: must publish the split by payee."),
}

def render(cart: List[Charge], juris: str) -> Tuple[str, dict]:
    r = RULES[juris]
    ceiling = r["ceiling"]
    inc = r["include"]
    headline = sum(c.value(ceiling) for c in cart
                   if c.kind in inc and not c.avoidable and c.kind != "optional")
    out = {"jurisdiction": juris, "instrument": r["instrument"],
           "transform": r["transform"], "headline_minor_units": headline}
    if r["transform"] == "ADJACENT":
        out["adjacent_charges"] = {c.label: c.value(ceiling) for c in cart
                                   if c.kind in r.get("adjacent", set()) and not c.avoidable}
    if r["transform"] == "DECOMPOSE":
        split = {}
        for c in cart:
            if c.kind in inc and not c.avoidable:
                split[c.payee] = split.get(c.payee, 0) + c.value(ceiling)
        out["payee_split"] = split
    out["uses_ceiling"] = ceiling
    return r["transform"], out

# --- a single real-shaped cart ---------------------------------------------
CART = [
 Charge("item","2 items",  2000, payee="merchant"),
 Charge("service","service fee", 150, payee="platform"),
 Charge("handling","handling fee", 80, payee="platform"),
 Charge("delivery","delivery (mandatory)", 300, payee="courier"),
 Charge("delivery","surge fee", 100, 250, payee="courier"),   # VARIABLE 100..250
 Charge("gov_tax","VAT/IVA", 400, payee="government"),
 Charge("card_surcharge","card fee", 60, avoidable=True, payee="platform"),
 Charge("optional","gift wrap", 120, avoidable=True, payee="merchant"),
]

if __name__ == "__main__":
    print("ONE CART, RENDERED PER JURISDICTION (minor units)\n" + "="*78)
    results = {}
    for j in RULES:
        t, out = render(CART, j)
        results[j] = out
        extra = ""
        if "adjacent_charges" in out: extra = f"  + adjacent {out['adjacent_charges']}"
        if "payee_split" in out:      extra = f"  split {out['payee_split']}"
        flag = " [SCOPE-LIMITED]" if RULES[j]["scope_limited"] else ""
        print(f"{j:7s} {t:10s} headline={out['headline_minor_units']:6d}{extra}{flag}")
    print("="*78)
    vals = {j: results[j]["headline_minor_units"] for j in results}
    distinct = sorted(set(vals.values()))
    print(f"DISTINCT HEADLINE NUMBERS REQUIRED: {len(distinct)} -> {distinct}")
    print(f"TRANSFORMS REQUIRED: {sorted(set(RULES[j]['transform'] for j in RULES))}")
    print()
    print("PAIRWISE DISAGREEMENTS ON THE SAME CART:")
    js = list(RULES)
    for a in range(len(js)):
        for b in range(a+1, len(js)):
            x, y = js[a], js[b]
            if vals[x] != vals[y]:
                print(f"  {x:7s} {vals[x]:6d}  !=  {y:7s} {vals[y]:6d}   (delta {abs(vals[x]-vals[y])})")
