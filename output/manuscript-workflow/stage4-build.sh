set -eu
cd "$(dirname "$0")"
[ ! -e final/main.aux ] || { echo 'Retain previous build as separate complete evidence before rebuild'; exit 2; }
python3 stage4-source.py
cd final
cd source
latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=.. main.tex > ../latexmk.txt
for ext in toc aux out; do cp "../main.$ext" "../stable.$ext"; done
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=.. main.tex > ../extra-pass.txt
cd ..
for ext in toc aux out; do cmp "main.$ext" "stable.$ext"; done
pdfinfo main.pdf > info.txt
cat info.txt
grep -E 'Warning|[OU].*full .[hv]box|Missing character|^!' main.log || true
mkdir -p pages
pdftotext -layout main.pdf text.txt
pdftotext -bbox main.pdf bbox.html
pdftoppm -r 112 -png main.pdf pages/page
