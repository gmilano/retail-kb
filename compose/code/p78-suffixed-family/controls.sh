#!/usr/bin/env bash
set -u
st() { curl -s -D - -o /dev/null --max-time 20 "$1" 2>/dev/null | awk '/^HTTP\//{c=$2} END{print c+0}'; }
echo "C1 positive control — spruceid/isomdl must carry BOTH halves:"
echo "  LICENSE-MIT    -> $(st https://raw.githubusercontent.com/spruceid/isomdl/main/LICENSE-MIT)"
echo "  LICENSE-APACHE -> $(st https://raw.githubusercontent.com/spruceid/isomdl/main/LICENSE-APACHE)"
echo "C2 negative control — a path that cannot exist must 404:"
echo "  LICENSE-THIS-FILE-DOES-NOT-EXIST-p78 -> $(st https://raw.githubusercontent.com/spruceid/isomdl/main/LICENSE-THIS-FILE-DOES-NOT-EXIST-p78)"
