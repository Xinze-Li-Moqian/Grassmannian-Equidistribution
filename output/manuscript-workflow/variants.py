from config import *
F=W/'final'
R=F/'source'
C=W/'checks'/'previews'
a17=next((R/'figures').rglob('10-endpoints.tex')).read_text()
a18=(W/'candidates/sector.tex').read_text()
x=a17.split(r'\node[lab] at (69,0)')[0].replace('69/0,222/1,375/2','54/0,165/1,275/2').replace('shift={(\\off,75)}','shift={(\\off,63)},scale=.78').replace('(445,143)','(445,122)')
x=x.replace('(-16,22)','(-18,28)').replace('(-13,17)--(-14,9)','(-16,18)--(-15,10)').replace('(-2,-25)','(0,-27)').replace('(-6,-19)--(-15,-8)','(-5,-19)--(-15,-8)')
s=a18[a18.index('% Poincare'):a18.index(r'\node[lab] at (94,0)')]
s=s.replace('shift={(94,88)}','shift={(387,63)},scale=.576')
s=s.replace('(-68,58)','(-30,84)').replace(r'\node at (-30,84) {$\partial_\infty\widetilde M$};','')
s=s.replace('at (-16,44)','at (-29,47)').replace('(-16,38)--(-12,26)','(-21,36)--(-12,26)').replace('(13,-40)','(21,-46)').replace('(15,-34)--(27,-10)','(22,-35)--(27,-10)')
s=s.replace('gridline','line width=.3bp,opacity=.55')
s=s.replace('32.865bp','32.865066bp')
# Scale the panels in coordinates, not the fonts.
y=r'''\definecolor{G}{HTML}{246B63}
\definecolor{Rose}{HTML}{EF8975}
\definecolor{Mint}{HTML}{8BBEAE}
'''+s+r'''\node[lab] at (54,0) {(a) Endpoints};
\node[lab] at (165,0) {(b) Linked};
\node[lab] at (275,0) {(c) Unlinked};
\node[lab] at (387,0) {(d) Hypothetical rays};
\end{tikzpicture}%
\endgroup
'''
(C/'A018-merge.tex').write_text(x+y)
preamble=(R/'main.tex').read_text().split(r'\begin{document}')[0].replace(r'\input{macros}',(R/'macros.tex').read_text())
for uid,stem in [('A018','A018-merge'),('A024','A024-revised')]:
 page=preamble+r'''\begin{document}
\thispagestyle{empty}
\begin{figure}[!ht]
\centering
\input{'''+stem+r'''}
\caption*{\input{'''+uid+r'''-caption}}
\end{figure}
\end{document}
'''
 page=page.replace(r'\caption*{\input{'+uid+'-caption}}',r'\caption{'+(C/(uid+'-caption.tex')).read_text().strip()+'}').replace(r'\thispagestyle{empty}',r'\thispagestyle{empty}\renewcommand{\figurename}{Preview}')
 (C/(uid+'.tex')).write_text(page)
 for n in range(2):
  res=subprocess.run(['pdflatex','-interaction=nonstopmode','-halt-on-error','-file-line-error',uid+'.tex'],cwd=C,stdout=subprocess.PIPE)
  if res.returncode: print(res.stdout.decode()[-1500:]);sys.exit(1)
 print(uid,[l for l in (C/(uid+'.log')).read_text().splitlines() if 'full \\' in l or 'Warning' in l or 'Missing character' in l])
 subprocess.run(['pdftoppm','-singlefile','-png','-r','170','-x','152','-y','130','-W','1140','-H','710',uid+'.pdf',uid],cwd=C,check=True)
