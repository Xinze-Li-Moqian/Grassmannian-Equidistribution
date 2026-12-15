#!/bin/sh
# Usage: sh research/manuscript/reproduce.sh /absolute/path/to/pinned/.lake/packages
# Optional second argument is a new, empty output directory.
set -eu
unset PYTHONOPTIMIZE
repo=$(git rev-parse --show-toplevel)
cd "$repo"
research=$repo/research
scripts=$research/manuscript
packages=$(cd "$1" && pwd)
out=${2:-$(mktemp -d)}
mkdir -p "$out"
out=$(cd "$out" && pwd)
for name in canonical previous final; do
    case "$name" in
        canonical) rev=3499e9c5 ;;
        previous) rev=0980bccf ;;
        final) rev=f4d349cd ;;
    esac
    mkdir "$out/$name-source"
    git archive "$rev" formalization | tar -xf - -C "$out/$name-source"
    tree=$out/$name-source/formalization
    python3 "$research/run.py" "$tree" "$out/$name" "$packages"
    python3 "$research/analyze.py" "$out/$name"
done
python3 "$scripts/compare.py" "$out" "$out/canonical-source/formalization" \
  "$out/previous-source/formalization" "$tree"
python3 "$scripts/target_closure.py" "$out/target-closure.json" "$out/canonical" "$out/previous" "$out/final"
python3 "$scripts/paths.py" "$out/final" > "$out/paths.json"
cd "$tree"
for item in Check CheckB CheckRotation PhaseJet RealPhase; do
    lake env lean "$scripts/$item.lean" > "$out/final/$item.log"
    if grep -q 'error:' "$out/final/$item.log"; then exit 1; fi
done
git clone --local --no-hardlinks --no-checkout "$repo" "$out/independent"
cd "$out/independent"
git checkout --detach f4d349cd
cd formalization
test ! -e .lake
mkdir .lake
ln -s "$packages" .lake/packages
LEAN_NUM_THREADS=4 lake build
LEAN_NUM_THREADS=2 lake env lean --run "$research/Replay.lean" > "$out/replay.log"
grep -F 'Kernel replay passed.' "$out/replay.log"
lake env lean "$scripts/Check.lean" > "$out/recheck.log"
diff "$out/final/Check.log" "$out/recheck.log"
printf 'Verified. Results in %s\n' "$out"
