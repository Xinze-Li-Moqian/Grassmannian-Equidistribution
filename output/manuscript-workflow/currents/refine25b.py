from paper import *
s=(N/'units/U025/v1/source'/un(25)).read_text()
s=once(s,r'=\psi_t\circ\chi$ (Figure~\ref{fig:quotient}),',r'=\psi_t\circ\chi$ (Figure~\ref{fig:quotient}(b)),')
s=once(s,r'''Each fiber of $\chi$ is a point or a compact interval. By
\cite[Theorem~3.2, Lemmas~3.4--3.5 and Definition~4.1]{GR},''',r'''Each fiber of $\chi$ is a point or a compact interval. In the
second case we must check that projection to $S^gM$ is injective
on the interval in Figure~\ref{fig:quotient}(a).

By \cite[Theorem~3.2, Lemmas~3.4--3.5 and Definition~4.1]{GR},''')
s=once(s,r'''so it is the identity. This proves injectivity of the projection
on the interval.''',r'''so it is the identity. This proves injectivity.''')
w(25).write_text(s)
log('U025 第一次微调未能消除跨图断句。恢复原有引文范围，将交换关系和横截区间分别指向图 21(b)、(a)，单列需证投影单射的理由。主工作区新增无关的 research/，远端仍为 4e4ae68，overleaf/ 63 个工作文件均与本轮起点相同。')
