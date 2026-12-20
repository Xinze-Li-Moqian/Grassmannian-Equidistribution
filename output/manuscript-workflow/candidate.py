from config import *
f=sys.argv[1]
d=W/'checks'/f
d.mkdir(exist_ok=True)
text=(L/'main.tex').read_text().split('\\begin{document}')[0].replace('\\input{macros}',(L/'macros.tex').read_text())
(d/'test.tex').write_text(text+'\\begin{document}\n\\thispagestyle{empty}\\noindent\\begin{center}\n'+(W/'candidates'/f'{f}.tex').read_text()+'\\end{center}\n\\end{document}\n')
subprocess.run(['pdflatex','-halt-on-error','-interaction=nonstopmode','test.tex'],cwd=d,stdout=subprocess.DEVNULL,check=True)
subprocess.run(['pdftoppm','-singlefile','-png','-r','110','-x','95','-y','85','-W','750','-H','340','test.pdf','figure'],cwd=d,check=True)
