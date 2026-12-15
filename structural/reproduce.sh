#!/usr/bin/env bash
# Run from any checkout containing the archived baselines and the measured commit.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "$here/.."
rev=efad5550
packages=$(cd "${1:-formalization/.lake/packages}" && pwd -P)
scratch=$(mktemp -d "${TMPDIR:-/tmp}/ge-structural.XXXXXXXX")
echo "Independent source and report directory $scratch"
git archive "$rev" formalization | tar -x -C "$scratch"
project="$scratch/formalization"
out="$scratch/result"
python3 structural/run.py "$project" "$out" "$packages"
bash structural/replay.sh "$project" "$out"
python3 research/analyze.py "$out"
python3 structural/second/check.py "$out/deps.tsv.gz" > "$scratch/second.json"
python3 structural/compare.py "$out" --second "$scratch/second.json"
python3 structural/certify.py "$out"
echo "Validation complete in $scratch"
