#!/bin/bash
q="$1"; n="${2:-5}"
echo "### QUERY: $q"
gh api -X GET search/repositories -f q="$q" -f sort=stars -f order=desc -f per_page="$n" 2>/dev/null | python3 -I fmt.py
echo
