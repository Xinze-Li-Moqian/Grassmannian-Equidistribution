#!/bin/sh
# Execute in a built Seven checkout. No new files go in the active library.
set -eu
r=$(cd "$(dirname "$0")" && pwd)
cd "$1"
export LEAN_NUM_THREADS=2
lake env lean "$r"/Diffuse.lean > "$r"/diffuse.log
lake env lean "$r"/UniformNearby.lean > "$r"/uniform.log
lake env lean "$r"/ContinuationComparison.lean > "$r"/continuation.log
scratch=$(mktemp -d)
mkdir -p "$scratch/Alt"
cp "$r/ShortBridge.lean" "$scratch/Alt/ShortBridge.lean"
cp Grassmannian/Paper/Theorem_1_3/Proposition_4_2/ArcBridge.lean "$scratch/Alt/ArcBridge.lean"
for name in ArcBridge ShortBridge; do
  lake env lean -R "$scratch" -o "$scratch/Alt/$name.olean" "$scratch/Alt/$name.lean"
  cat > "$scratch/Measure.lean" <<END
import Lean
import Alt.$name
open Lean
#print axioms Grassmannian.Surfaces.propagate_rotation_tests
run_cmd do
  let env ← getEnv
  let mut total := 0
  let mut deepest := 0
  for m in env.header.moduleNames, data in env.header.moduleData do
    unless (\`Alt).isPrefixOf m do continue
    for n in data.constNames do
      let some ci := env.find? n | throwError "missing {n}"
      if let some v := ci.value? (allowOpaque := true) then
        IO.println s!"{n} {← v.numObjs} {v.approxDepth.toNat+1}"
        total := total + (← v.numObjs)
        deepest := max deepest (v.approxDepth.toNat + 1)
  IO.println s!"$name objects {total}, depth {deepest}"
END
  LEAN_PATH="$scratch:${LEAN_PATH:-}" lake env lean "$scratch/Measure.lean" > "$r/$name.log"
done
