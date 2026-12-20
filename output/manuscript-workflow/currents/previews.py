from paper import *
C=N/'checks/previews'
C.mkdir(parents=True,exist_ok=True)
for no in ['A018','A024']:
 q=assets[no]['source']
 assert h(A/q)==h(W/q)==assets[no]['sha256']
 (N/q).parent.mkdir(parents=True,exist_ok=True)
 shutil.copy2(A/q,N/q)
 for file in ((A/'checks/previews').glob(no+'*.tex')):
  s=file.read_text()
  if 'merge' in file.name:
   s=once(s,"+60}/c/R,{"+r'\alphaC'+"-60}/d/R","+60}/a'/R,{"+r'\alphaC'+"-60}/b'/R")
  elif 'A018-caption' in file.name:
   s=once(s,"Two hyperbolic lines cross exactly when their endpoints\nalternate.",r"""The pairs $\{a,b\}$ and $\{a',b'\}$ alternate exactly when
the two hyperbolic lines cross.""")
  elif 'A024-caption' in file.name:
   assert s.count(r'\delta')==3
   s=s.replace(r'\delta',r'\varepsilon')
  else:s=once(s,'delta=13','epsilon=13')
  (C/file.name).write_text(s)
preamble=(work/'main.tex').read_text().split(r'\begin{document}')[0].replace(r'\input{macros}',(work/'macros.tex').read_text())
for no in ['A018','A024']:
 stem=Path(assets[no]['preview_tex']).stem
 body=r"""\begin{document}
\thispagestyle{empty}
\renewcommand{\figurename}{Preview}
\begin{figure}[!ht]
\centering
\input{""" + stem + r"""}
\caption{""" + (C/(no+'-caption.tex')).read_text().strip() + r"""}
\end{figure}
\end{document}
"""
 (C/(no+'.tex')).write_text(preamble+body)
 for n in range(2):
  proc=subprocess.run(['pdflatex','-interaction=nonstopmode','-halt-on-error','-file-line-error',no+'.tex'],cwd=C,stdout=subprocess.PIPE)
  if proc.returncode:print(proc.stdout.decode()[-800:]);sys.exit(1)
 assert not [l for l in (C/(no+'.log')).read_text().splitlines() if 'full \\' in l or 'Warning' in l or 'Missing character' in l]
 subprocess.run(['pdftoppm','-singlefile','-png','-r','138','-x','139','-y','105','-W','895','-H','498',no+'.pdf',no],cwd=C,check=True)
 print(no,'no warnings')

