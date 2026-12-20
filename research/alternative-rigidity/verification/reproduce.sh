#!/bin/sh
# Run from any directory. With no argument, use a private temporary directory.
# For a full run a prepared Lake dependency cache in formalization/ is required.
set -eu
V=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
root=$(CDPATH= cd -- "$V/../../.." && pwd)
F=$root/formalization
mode=all
case "${1:-}" in
  --paper-only) mode=paper; shift ;;
  --check-only)
    shift
    test "$#" -eq 0 || exit 2
    exec python3 "$V/final-report.py" --read-only ;;
  --help|-h)
    printf '%s\n' 'Usage: sh reproduce.sh [--paper-only] [new-output-directory]' '       sh reproduce.sh --check-only'
    exit 0 ;;
esac
test "$#" -le 1 || exit 2
if test "$#" -eq 0; then
    out=$(mktemp -d "${TMPDIR:-/tmp}/alternative-replay.XXXXXXXX")
else
    out=$(python3 -c 'from pathlib import Path; import sys; print(Path(sys.argv[1]).resolve())' "$1")
    case "$out/" in
        "$root/overleaf/"*|"$F/"*|"$V/"*) printf '%s\n' 'Select an output outside overleaf, formalization and verification.' >&2; exit 2 ;;
    esac
    mkdir "$out"
fi
printf 'Results in %s\n' "$out"
unset LEAN_PATH LEAN_SRC_PATH PYTHONOPTIMIZE
if test -z "${PDF_PYTHON:-}"; then
    PDF_PYTHON=python3
    bundled=$HOME/.cache/codex-runtimes/codex-primary-runtime/dependencies/python/bin/python
    if test -x "$bundled" && "$bundled" -c 'import pypdf' 2>/dev/null; then PDF_PYTHON=$bundled; fi
fi
"$PDF_PYTHON" -c 'import pypdf; print("pypdf",pypdf.__version__)'
for cmd in python3 pdflatex xelatex pandoc pdfinfo pdftotext; do command -v "$cmd" >/dev/null; done
run_log() {
    log=$1
    shift
    printf 'Running %s\n' "$*"
    if "$@" > "$log" 2>&1; then tail -1 "$log"; else rc=$?; tail -25 "$log"; exit "$rc"; fi
}
cd "$F"
if test "$mode" = all; then
    mkdir "$out/final" "$out/cold" "$out/pure"
    export CHECK_FILES=yes
    run_log "$out/final/build-progress.log" sh "$V/build.sh" "$out/final"
    run_log "$out/final/register.log" python3 "$V/register.py" "$out/final"
    run_log "$out/final/extras-progress.log" python3 -u "$V/checks.py" "$out/final"
    run_log "$out/final/replay-all.log" python3 -u "$V/replay-all.py" --out "$out/final"
    run_log "$out/pure/run.log" python3 -u "$V/pure.py" "$out/pure"
    run_log "$out/cold/progress.log" python3 -u "$V/cold.py" "$out/cold" --compare "$out/final"
fi
mkdir "$out/tex" "$out/report" "$out/supplement" "$out/packages"
run_log "$out/tex/build.log" python3 -u "$V/compile-candidate.py" --original --out "$out/tex" --artifacts "$out" --keep "$out/staging"
run_log "$out/tex/links.log" "$PDF_PYTHON" "$V/pdf-audit.py" --out "$out/tex" --artifacts "$out"
run_log "$out/supplement/build.log" "$PDF_PYTHON" "$V/supplement.py" --out "$out/supplement" --artifacts "$out"
run_log "$out/report/build.log" "$PDF_PYTHON" "$V/report.py" --out "$out/report" --artifacts "$out"
run_log "$out/packages/build.log" python3 -u "$V/pack.py" --staging "$out/staging" --artifacts "$out" --out "$out/packages"
if test "$mode" = all; then
    python3 "$V/final-report.py" --audit "$out" --artifacts "$out"
else
    python3 "$V/final-report.py" --audit "$out" --artifacts "$out" --paper-only
fi

