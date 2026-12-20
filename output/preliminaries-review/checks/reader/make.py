from pathlib import Path
import re
aux=Path('../exposition/main.aux').read_text()
m=Path('main.tex').read_text()
title=m[:m.index(r'\title[')]
intro=Path('sections/01-introduction.tex').read_text()
refs=Path('references.tex').read_text()
context=intro[intro.index(r'Let $\pi'):intro.index('We compare finite measures')]
sample=intro[intro.index(r'\begin{figure}'):intro.index(r'\end{figure}')+12]
extern=['thm:main','lem:interior-hyperbolic','sec:selection','sec:base-test','lem:witness','sec:fixed','sec:rigidity','sec:crossings','thm:rigidity','thm:individual']
labels=dict(re.findall(r'\\newlabel\{([^}]+)\}\{\{([^}]+)\}',aux))
calls='\n'.join(r'\newlabel{'+k+'}{{'+labels[k]+'}{1}{}{guide}{}}' for k in extern)
nums=dict(re.findall(r'\\bibcite\{(.*?)\}\{(\d+)\}',aux))
bib=refs[:refs.index(r'\bibitem')]
for key in ['CM','LMN','MNcycles']:
 b=refs.split(r'\bibitem{'+key+'}')[1].split(r'\bibitem')[0]
 bib+=r'\bibitem['+nums[key]+']{'+key+'}'+b
bib+=r'\end{thebibliography}'
Path('reader.tex').write_text(title+calls+r'''
\hypersetup{pdftitle={Preliminaries | Closing lemma and equidistribution of closed geodesics}}
\begin{document}
\small\hypertarget{guide}{}
\pdfbookmark[1]{Notation and reading guide}{reader-intro}
\begin{center}
{\large\bfseries Preliminaries}\\[4pt]
{\small Xinze Li and Yangyang Li}\\[5pt]
\emph{A $C^\infty$-closing lemma and equidistribution of closed geodesics on surfaces}
\end{center}
Let $M$ be a closed connected smooth surface, possibly nonorientable. We retain the numbering of the paper.
\setcounter{section}{1}
'''+context+r'''

On the flat square torus, horizontal circles at equidistributed
heights sample area but miss almost all directions.
'''+sample+r'''

\noindent\textbf{References to the full paper.}
Theorem~\ref{thm:main} concerns equidistribution in every conformal class.
Section~\ref{sec:selection} selects geodesics by conformal variation
(Lemma~\ref{lem:witness} in Section~\ref{sec:base-test}).
Section~\ref{sec:rigidity} proves projection rigidity
(Theorem~\ref{thm:rigidity}). Sections~\ref{sec:crossings}--\ref{sec:fixed}
treat intersections, currents and approximation by individual orbits
(Theorem~\ref{thm:individual}). Lemma~\ref{lem:interior-hyperbolic}
proves hyperbolicity in the relative interior of the no-conjugate-points region.
\clearpage\normalsize
\noindent\textbf{Reading order}\par\smallskip
\newcommand{\readerentry}[3]{\noindent\ref{#1}\quad\hyperref[#1]{#2}\dotfill\pageref{#1}\par\noindent\hspace*{2.4em}{\small #3}\par\smallskip}
\readerentry{sec:metrics}{Riemannian metrics and conformal classes}{Why density must be proved separately in each conformal class}
\readerentry{sec:flow}{Geodesic flow and conjugate points}{How variations of geodesics detect conjugate points}
\readerentry{sec:probability}{Probability measures and weak convergence}{How to pass to a limit of projected measures}
\readerentry{sec:measures}{Periodic orbits and orbital measures}{How to compare orbits for different metrics on one fixed bundle}
\readerentry{sec:returns}{Linearized dynamics of periodic orbits}{How the return map detects degeneracy at a specified period}
\readerentry{sec:widths}{The volume spectrum}{How the growth of critical lengths detects area}
\medskip
\input{sections/preliminaries/index}

'''+bib+r'''
\end{document}
''')
