#!/bin/sh
# Run from any directory with a path to the pinned Lake packages.
set -eu
cd "$(dirname "$0")/.."
r=$PWD/research
pkg=$(cd "$1" && pwd)
tmp=$(mktemp -d)
for pair in baseline:3499e9c5 eight:51b3f235 optimized:8ceee42a; do
    scope=${pair%:*}
    revision=${pair#*:}
    mkdir "$tmp/$scope"
    git archive "$revision" formalization | tar -xf - -C "$tmp/$scope"
    source_dir="$tmp/$scope/formalization"
    python3 "$r/run.py" "$source_dir" "$r/$scope" "$pkg"
    sh "$r/replay.sh" "$source_dir" "$scope"
    python3 "$r/analyze.py" "$r/$scope"
done
python3 "$r/independent.py" --compare "$r/baseline" "$r/eight"
python3 "$r/independent.py" --compare "$r/baseline" "$r/optimized"
python3 "$r/compare.py"
python3 "$r/check-alternatives.py" "$tmp/baseline/formalization" "$tmp/eight/formalization" "$tmp/optimized/formalization"
python3 "$r/certify.py"
sh "$r/check-extras.sh" "$tmp/optimized/formalization"
sh "$r/paper.sh"
