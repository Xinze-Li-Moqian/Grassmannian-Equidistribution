#!/bin/sh
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d)
for pass in 1 2 3; do
  pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$out" PAPER_SIMPLIFICATIONS.tex > "$out/typeset.log" || { tail -30 "$out/typeset.log"; exit 1; }
done
grep -E 'Overfull|Warning|Output written' "$out/typeset.log" || true
cp "$out/PAPER_SIMPLIFICATIONS.pdf" .
