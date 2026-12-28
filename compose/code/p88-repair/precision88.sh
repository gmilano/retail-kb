#!/usr/bin/env bash
# p88 -- NOT EVERY DISAGREEMENT IS AN ERROR.  A row where the API says `BSD-2-Clause` and this
# KB's classifier says `BSD` is not the API being wrong; it is the API being MORE SPECIFIC.
# Overwriting it with the classifier's value, as nomination 2 asked, would have DISCARDED the
# clause number.  Counted here: rows whose api_asserted is a strict SPDX refinement of kb_read.
set -u
cd "$(dirname "$0")" || exit 1
tail -n +2 api_vs_read.tsv | awk -F'\t' '
  { api=$3; kb=$4
    # strict refinement: the API value begins with the KB family and carries a suffix
    if (api != kb && index(api, kb) == 1 && length(api) > length(kb)) { refine++; print "  REFINEMENT  " api " -> " kb "   (" $1 ")" > "/dev/stderr" }
    else if (api == "Unlicense" && kb == "PUBLIC_DOMAIN") { equiv++; print "  EQUIVALENT  " api " -> " kb "   (" $1 ")" > "/dev/stderr" }
    else if (api == "CC-BY-SA-4.0" && kb == "CC")          { refine++; print "  REFINEMENT  " api " -> " kb "   (" $1 ")" > "/dev/stderr" }
    else real++ }
  END { printf "REFINEMENTS=%d EQUIVALENT=%d GENUINE=%d TOTAL=%d\n", refine+0, equiv+0, real+0, refine+equiv+real }'
