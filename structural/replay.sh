#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
project=$(cd "$1" && pwd)
out=$(cd "$2" && pwd)
cd "$project"
export LEAN_NUM_THREADS=2
lake env lean --run "$here/../research/Replay.lean" > "$out/replay.log" 2>&1
grep -F 'Kernel replay passed.' "$out/replay.log"
lake env lean "$here/CheckSupport.lean" > "$out/support.log" 2>&1
test "$(grep -c 'depends on axioms' "$out/support.log")" -eq 7
! grep -q sorryAx "$out/support.log"
