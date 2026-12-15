#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "$here/../../formalization"
export LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-2}
lake build Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Proof
for proof in Peak Schwarz CheckRotation; do
  lake env lean "$here/$proof.lean"
done
python3 - <<'PY'
import collections, gzip
from pathlib import Path
baseline = Path("../research/optimized/deps.tsv.gz")
if baseline.is_file():
    counts = collections.Counter()
    with gzip.open(baseline,"rt") as f:
        for line in f:
            fields = line.split("\t")
            m=fields[2].split(".")[-1]
            if fields[3]=="thm" and m in {"ArcMoments", "ArcBridge", "Recovery", "ZeroGerm", "Propagate", "ExtendTests"}:
                counts[m]+=int(fields[7])
    print("Archived graph for the rational-multiplier version", dict(counts))
PY
