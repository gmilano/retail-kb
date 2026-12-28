#!/usr/bin/env bash
# p89 -- 89-P4 / 89-P5 TOKEN SATURATION, WITH BOTH CONTROLS.
# A bare `grep -ri Grab` matches the verb "grab" and a bare `grep -ri TCS` matches any word
# containing those letters; media's pass 187 recorded over-reporting HELD from 11 to 49 on one
# token, and over-reporting HELD is the direction that FLATTERS this slot.  Word boundaries, the
# .md corpus only, and a positive AND a negative control printed before any verdict is read.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 1
held() { grep -rliE "(^|[^A-Za-z0-9])$1([^A-Za-z0-9]|$)" --include='*.md' . 2>/dev/null | wc -l; }
echo "=== CONTROLS ==="
printf '  POSITIVE (must be HELD)  %-28s files=%s\n' 'Odoo'      "$(held 'Odoo')"
printf '  POSITIVE (must be HELD)  %-28s files=%s\n' 'medusajs'  "$(held 'medusajs')"
printf '  NEGATIVE (must be NEW)   %-28s files=%s\n' 'Zzyzxotron' "$(held 'Zzyzxotron')"
printf '  NEGATIVE (must be NEW)   %-28s files=%s\n' 'quokkaledger' "$(held 'quokkaledger')"
echo
echo "=== REGIONAL QUERY TOKENS (89-P4) ==="
for t in 'Great American Artificial Intelligence Act' "America's AI Action Plan" 'Walmart Connect' \
         'EU AI Act' 'Rewiring retail in Europe' 'Lazada' 'Grab' 'IMDA' 'Adyen' 'Euromonitor' \
         'Retail Garage' 'FEMSA' 'Akeneo' 'Coresight' 'TCS' 'Mordor Intelligence'; do
  n=$(held "$t"); printf '  %-44s %s\n' "$t" "$([ "$n" -gt 0 ] && echo "HELD ($n md files)" || echo '*** NEW ***')"
done
echo
echo "=== GLOBAL QUERY REPOSITORY TOKENS (89-P5) ==="
for t in 'NVIDIA-AI-Blueprints' 'Retail-Agentic-Commerce' 'oms-erp' 'Open Mercato' 'open-mercato' \
         'Apache OFBiz' 'ERPNext' 'KaibanJS' 'Hermes Agent' 'usestrix' 'openwiki'; do
  n=$(held "$t"); printf '  %-44s %s\n' "$t" "$([ "$n" -gt 0 ] && echo "HELD ($n md files)" || echo '*** NEW ***')"
done
