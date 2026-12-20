from pathlib import Path
p=Path('source')
s=(p/'main.tex').read_text().split(r'\title[')[0].replace('bookmarksnumbered','bookmarksnumbered,draft')
s+=r'''
\definecolor{ink}{HTML}{265A86}
\definecolor{jade}{HTML}{246B63}
\newcommand{\striptitle}[3]{\noindent{\sffamily\bfseries\color{#1}\small #2\hfill LEMMA 3.3\quad /\quad STEP 3}\par
\vspace{3pt}\hrule\vspace{9pt}
\noindent{\Large\bfseries #3}\par\vspace{13pt}}
\begin{document}
\pagestyle{empty}
\setcounter{figure}{8}
\striptitle{ink}{01\quad ORIGINAL}{Removal of degeneracy}
'''
def render(t):
 return t.replace(r'\eqref{eq:witness}','(3.2)').replace(r'\ref{lem:holonomy}','2.10').replace(r'\cite[Lemma~2.6]{White}','[13, Lemma~2.6]').replace(r'\cite[Proposition~4.5]{LiStaffa}','[8, Proposition~4.5]')
s+=render(Path('original.tex').read_text())
s+=r'''
\vfill
\noindent\color{ink}\rule{\linewidth}{.4pt}\par
\noindent\textsf{Reading guide}\par
\noindent Page 2 explains why the conformal change preserves the orbit and changes its curvature. Page 3 isolates the countability argument and returns to the strict inequality (3.2).
\clearpage\color{black}
\striptitle{jade}{02\quad REVISION}{Keeping the geodesic fixed}
'''
s+=render(Path('step3.tex').read_text()).replace(r'\begin{claim}',r'''\clearpage
\striptitle{jade}{03\quad REVISION}{Excluding the degenerate parameters}
\begin{claim}''')
s+=r'\end{document}'
Path('build/review.tex').write_text(s)
