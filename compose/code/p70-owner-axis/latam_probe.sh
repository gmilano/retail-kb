#!/bin/bash
# pass 70 — LATAM PROBES WITH POSITIVE CONTROLS FIRST (69-D2).
#
# 69-D2: pass 69's six declared Spanish/Portuguese probes all returned 0 -- AND SO DID
# its freshly generated negative control, so the control proved nothing. Ten POSITIVE
# controls were then asserted and nine fired, which is what proved the channel live.
#
#   ON A PROBE SET THAT RETURNS ALL ZEROS, ONLY A POSITIVE CONTROL CAN CERTIFY THE ZERO.
#
# This instrument therefore runs the positive controls FIRST and refuses to print the
# declared probes unless at least one control fires. The negative control is generated
# fresh per run and NOT printed (68-D8).
#
# Usage: ./latam_probe.sh
set -u
q() { enc=$(python3 -I -c "import urllib.parse,sys;print(urllib.parse.quote(sys.argv[1]))" "$1")
      gh api "search/repositories?q=${enc}&per_page=1" 2>/dev/null | python3 -I -c "
import json,sys
try: print(json.load(sys.stdin).get('total_count','ERR'))
except Exception: print('ERR')"; }

echo "=== POSITIVE CONTROLS, asserted BEFORE any declared probe (69-D2) [unit: repositories]"
fired=0
for c in '"tienda online"' '"carrinho de compras"' '"punto de venta"' '"nota fiscal"' \
         '"comercio electronico"' '"loja virtual"' '"factura electronica"' '"boleto bancario"'; do
  n=$(q "$c"); printf '    %-28s %8s\n' "$c" "$n"
  [ "$n" != "ERR" ] && [ "$n" -gt 0 ] 2>/dev/null && fired=$((fired+1))
done
echo "    --- positive controls fired: $fired/8"
ctl="qq$(head -c6 /dev/urandom | od -An -tx1 | tr -d ' \n')zz"
nc=$(q "$ctl")
echo "    --- negative control (generated fresh, token NOT printed per 68-D8): $nc"
if [ "$fired" -eq 0 ]; then echo "    *** CHANNEL NOT PROVEN LIVE -- NO VERDICT ON THE DECLARED PROBES ***"; exit 2; fi

echo
echo "=== DECLARED LATAM PROBES (sealed in predictions_pass70.md section 1) [unit: repositories]"
for p in '"agente de compras"' '"asistente de compras"' '"agente de ventas"' \
         '"comercio agentico"' '"carrinho inteligente"' '"agente de atendimento"' \
         '"vendedor virtual"' '"recomendador de productos"'; do
  printf '    %-32s %8s\n' "$p" "$(q "$p")"
done
