set -eu
export TEXMFHOME="$T/emptytex" TEXMFCONFIG="$T/emptytex"
mkdir -p "$T/emptytex"
d="$N/$1"
test ! -f "$d/main.aux"
cd "$d/source"
latexmk -norc -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=.. main.tex > ../build.txt 2>&1 || { tail -55 ../build.txt; exit 1; }
for ext in toc aux out; do cp "../main.$ext" "../stable.$ext"; done
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=.. main.tex > ../extra.txt || { tail -55 ../extra.txt; exit 1; }
cd ..
for ext in toc aux out; do cmp "main.$ext" "stable.$ext"; done
pdfinfo main.pdf >info.txt
pdffonts main.pdf >fonts.txt
pdftotext -layout main.pdf text.txt
pdftotext -bbox main.pdf bbox.html
grep -E 'Pages:|File size:|Page size:' info.txt
grep -E 'Warning|[OU].*full .[hv]box|Missing character|^!' main.log || true
mkdir -p pages
pdftoppm -r 112 -png main.pdf pages/page
