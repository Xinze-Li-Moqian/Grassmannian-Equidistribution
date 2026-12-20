from trial import *
s=(N/'checks/return/source'/un(13)).read_text()
factor=part(s,'Real analyticity',r'Setting $y=0$')
s=s.replace(factor,'')
s=once(s,r'\begin{figure}',factor+r'\begin{figure}')
s=once(s,'These points are distinct.',r'The points $q_n$ are distinct (Figure~\ref{fig:homoclinic}).')
s=once(s,r'''(Figure~\ref{fig:homoclinic}). Indeed, the flow map taking''',r'''. Indeed, the flow map taking''')
s=s.replace('transversely\n. Indeed','transversely.\nIndeed')
A=swap(s,r'Choose a point $z$',r'\[',r'''Fix a point $z$ on the homoclinic orbit. By the last paragraph
of Section~\ref{sec:local-curves}, its forward tail meets
$\Sigma$ on each circuit and all these intersections tend to $p$.
Choose one such intersection $q$ so late that it and all subsequent
returns stay in the neighborhood of Lemma~\ref{lem:local-curves}
inside our chart and the domain of $\Phi$. Thus on $y=0$ we have
''')
A=swap(A,r'''\[
 \geoflow''',r'''\[
 q_n''','')
B=once(A,r'''of Section~\ref{sec:local-curves}, its forward tail meets
$\Sigma$ on each circuit and all these intersections tend to $p$.''',r'''of Section~\ref{sec:local-curves}, its forward tail meets $\Sigma$
arbitrarily late. Indeed, by compactness and a fixed time shift,
$\geoflow{g}{t_j}z\to p$ for some $t_j\to\infty$. The flow box
gives $s_j\to0$ with $\geoflow{g}{t_j-s_j}z\in\Sigma$.
All late intersections approach $p$ since $\overline\Sigma\cap\Gamma=\{p\}$.''')
C=(N/'checks/return/source'/un(13)).read_text()
C=once(C,r'(c) The open circles mark points where $y\ne0$ and $B=0$.',r'''(c) For $u|_\Sigma-c=y^m B(x,y)$ the open circles mark points
where $y\ne0$ and $B=0$.''')
C=once(C,r'These points are distinct.',r'The points $q_n$ are distinct (Figure~\ref{fig:homoclinic}).')
C=once(C,r'''transversely
(Figure~\ref{fig:homoclinic}). Indeed, the flow map''',r'''transversely.
Indeed, the flow map''')
trial(13,1,{'short':(13,A),'shift':(13,B),'caption':(13,C)},[21,22,23])

