#!/usr/bin/env bash
# p84 — 84-P6 / 73-G8 (11th pass): does the candidate conformance tool ship EXECUTABLE TESTS,
# or is it a README? This KB has published a 10,959-star "foundation" that ships one README
# (pass 80) and a 29-star conformance suite with 979 real tests (pass 73). The difference is
# decidable from a path list alone, with no bodies and no judgement.
#
# A TEST FILE is a path matching any of the conventions declared here at seal time:
#   tests?/**            __tests__/**        *_test.*    *.test.*    *.spec.*
#   conftest.py          pytest.ini          jest.config.*   vitest.config.*   playwright.config.*
set -u
slug="$1"
./fetch_trees.sh "$slug" HEAD || { echo "FETCH FAILED"; exit 2; }
key="${slug//\//__}"
grep -Ei \
  -e '(^|/)tests?/' -e '(^|/)__tests__/' \
  -e '_test\.[a-z0-9]+$' -e '\.test\.[a-z0-9]+$' -e '\.spec\.[a-z0-9]+$' \
  -e '(^|/)conftest\.py$' -e '(^|/)pytest\.ini$' \
  -e '(^|/)(jest|vitest|playwright)\.config\.[a-z]+$' \
  "trees/${key}.files" | sort -u > "${key}.testfiles"
echo "paths_total	$(wc -l < "trees/${key}.files")"
echo "test_files	$(wc -l < "${key}.testfiles")"
head -20 "${key}.testfiles" | sed 's/^/  /'
