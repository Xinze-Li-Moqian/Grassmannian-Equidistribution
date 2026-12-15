#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
for source in "$@"; do
  (cd "$source" && LEAN_NUM_THREADS=1 lake env lean "$here/SupportType.lean")
done
