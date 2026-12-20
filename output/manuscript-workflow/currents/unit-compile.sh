set -eu
export TEXMFHOME="$T/emptytex" TEXMFCONFIG="$T/emptytex"
d="$N/$1"; prev="$2"
cd "$d/source"
for ext in toc aux out; do cp "$prev/main.$ext" "../main.$ext"; done
for pass in 1 2 3 4 5; do
  for ext in toc aux out; do cp "../main.$ext" "../stable.$ext"; done
  pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=.. main.tex > "../pass-$pass.txt" || { tail -48 "../pass-$pass.txt"; exit 1; }
  if cmp -s ../main.aux ../stable.aux && cmp -s ../main.toc ../stable.toc && cmp -s ../main.out ../stable.out; then break; fi
done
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
