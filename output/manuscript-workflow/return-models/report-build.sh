set -eu
cd reports
latexmk -norc -xelatex -halt-on-error -interaction=nonstopmode -file-line-error report.tex >build.txt 2>&1 || { tail -35 build.txt; exit 1; }
grep -En 'Warning|Overfull|Underfull|Missing character|Output writ' report.log || true
pdfinfo report.pdf | grep -E 'Pages:|Title:|size:'
pdftotext -layout report.pdf text.txt
pdffonts report.pdf > fonts.txt
pdftoppm -r 87 -png report.pdf page

