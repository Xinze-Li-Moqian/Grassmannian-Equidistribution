#!/bin/sh
# From formalization. V is absolute to keep the tools usable in the isolated copy too.
set -eu
V=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
out=$1
mkdir -p "$out"
out=$(CDPATH= cd -- "$out" && pwd)
export LEAN_NUM_THREADS="${PROOF_THREADS:-3}"
run_log() {
    log_name=$1
    shift
    printf 'Running %s\n' "$*"
    if "$@" > "$out/$log_name.log" 2>&1; then
        tail -1 "$out/$log_name.log"
    else
        result=$?
        tail -45 "$out/$log_name.log"
        exit "$result"
    fi
}
run_log preflight python3 tools/verify.py --sources-only
run_log alternative lake build Grassmannian.Paper.Theorem_1_3.Alternative.Proof
run_log sequence lake build Grassmannian.Paper.Theorem_1_3.Alternative.SequenceProof
run_log distribution lake build Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Distributions
run_log low-mode lake build Grassmannian.Paper.Theorem_1_3.Alternative.LowModeRegularity
run_log lake lake build
run_log verify python3 tools/verify.py --no-build --out "$out"
run_log audit python3 "$V/audit.py" "$out"
if test "${CHECK_FILES:-yes}" = yes; then
    run_log independent python3 -u "$V/individual.py" "$out"
fi
printf '%s\n' 'PASS. Source, Lake, project regression, and alternate proof graphs.'
