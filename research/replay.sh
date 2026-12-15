#!/bin/sh
set -eu
r=$(cd "$(dirname "$0")" && pwd)
output=$r/$2/replay.log
cd "$1"
LEAN_NUM_THREADS=2 lake env lean --run "$r/Replay.lean" > "$output" 2>&1
cat "$output"
