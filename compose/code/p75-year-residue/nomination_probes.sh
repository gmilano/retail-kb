#!/usr/bin/env bash
# p75 nomination_probes.sh -- pays nominations 2 and 4 of pass 74, and re-probes
# the phantom repository of `74-D5`.  Existence by `git ls-remote` EXIT CODE read
# on its OWN LINE, never through a pipe (this KB's third-pass `$?`-after-a-pipe
# defect).  `curl -sI` is 403 on this session (181-R1) and is not used.
set -u
echo "### 75-P6 -- medusajs/medusa ENTERPRISE-LICENSE.md, every spelling, measured branch develop"
for f in ENTERPRISE-LICENSE.md ENTERPRISE-LICENSE LICENSE-ENTERPRISE.md ENTERPRISE.md \
         packages/ENTERPRISE-LICENSE.md ENTERPRISE_LICENSE.md; do
    for br in develop main; do
        tmp=$(mktemp)
        code=$(curl -sS -L --max-time 30 -o "$tmp" -w '%{http_code}' \
               "https://raw.githubusercontent.com/medusajs/medusa/$br/$f" 2>/dev/null)
        if [ "$code" = "200" ]; then
            echo "  200  $br/$f  $(wc -c < "$tmp" | tr -d ' ') B  sha256=$(sha256sum < "$tmp" | cut -c1-12)"
            echo "  --- paths named inside it:"
            grep -ohE '(`[^`]*`|/[A-Za-z0-9_./-]+|packages/[A-Za-z0-9_./-]+)' "$tmp" | sort -u | head -20 | sed 's/^/      /'
            cp "$tmp" enterprise_license_body.txt
        else
            echo "  $code  $br/$f"
        fi
        rm -f "$tmp"
    done
done

echo
echo "### 74-D5 re-probe -- the phantom 'oms-erp', named AGAIN by a trade aggregator in this pass's own sweep"
for slug in oms-erp/oms-erp FJ-OMS/oms-erp fjoms/oms-erp jmsmall/oms-erp oms-erp/FJ-OMS; do
    git ls-remote --symref "https://github.com/$slug" HEAD >/dev/null 2>&1
    rc=$?
    echo "  ls-remote exit=$rc  $slug"
done

echo
echo "### 72-G4 (3rd pass) -- the NVIDIA retail blueprint's SAMPLE DATA terms"
for f in LICENSE LICENSE.md data/LICENSE data/LICENSE.md DATA_LICENSE.md NOTICE; do
    tmp=$(mktemp)
    code=$(curl -sS -L --max-time 30 -o "$tmp" -w '%{http_code}' \
           "https://raw.githubusercontent.com/NVIDIA-AI-Blueprints/Retail-Agentic-Commerce/main/$f" 2>/dev/null)
    if [ "$code" = "200" ]; then
        echo "  200  $f  $(wc -c < "$tmp" | tr -d ' ') B  norm=$(python3 -I "$(dirname "$0")/norm_one.py" "$tmp")"
    else
        echo "  $code  $f"
    fi
    rm -f "$tmp"
done
