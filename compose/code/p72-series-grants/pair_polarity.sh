#!/usr/bin/env bash
# p72 pair_polarity.sh — POLARITY IS A PROPERTY OF THE (ROW, SLUG) PAIR.
# Found while auditing p72's own polarity_axis.sh: the row
#   | MoonWeaponsmith/r19-iannuttall-claude-agents-ecommerce | NO GRANT FILE | ...
#     Re-publication of iannuttall/claude-agents -- whose own grant is canonical MIT ...
# carries TWO slugs with OPPOSITE polarity: the shard is condemned, the upstream it
# launders is cited approvingly in the same sentence. A row-level axis gives both the
# same verdict, and the slug extractor emits both.
set -uo pipefail
ref="${1:-09ce785}"; f="${2:-agents/top.md}"
cd /tmp/retail-kb
tmp=$(mktemp); trap 'rm -f "$tmp"' EXIT
git show "$ref:$f" > "$tmp"
rows=$(grep -cE '^\|.*github\.com/' "$tmp")
multi=$(grep -E '^\|.*github\.com/' "$tmp" | awk '{n=gsub(/github\.com\//,"&"); if(n>1) print}' | wc -l)
echo "# ref=$ref file=$f  [unit: table rows carrying a github.com slug]"
echo "# rows total                         : $rows"
echo "# rows carrying 2+ github.com slugs  : $multi"
awk -v r="$rows" -v m="$multi" 'BEGIN{printf "# multi-slug share: %.1f %%\n", 100*m/r}'
echo "# distinct slugs emitted by those rows: $(grep -E '^\|.*github\.com/' "$tmp" | awk '{n=gsub(/github\.com\//,"&"); if(n>1) print}' | grep -ohE 'github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' | sort -u | wc -l)"
