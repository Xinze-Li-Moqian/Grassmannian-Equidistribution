from paper import *
s=orig(18)
s=once(s,r"""circle of directions at $x$. Thus $\int_1^T B_{z,0}\,\dd t\ge
c(T-1)^{3/2}$ uniformly in the direction. Integrating over the
sector contradicts the linear area bound.""",r"""circle of directions at $x$. Thus $\int_1^T B_{z,0}\,\dd t\ge
C_0(T-1)^{3/2}$ for some $C_0>0$ independent of the direction.
Integrating over the sector contradicts the linear area bound.""")
s=swap(s,r'To construct the \emph{Liouville current}',r'\begin{lemma}\label{lem:length-bound}',r"""We now construct a current whose intersection with a counting
current measures the length of the corresponding geodesic.
We use $\Liouville{g}/(2\pi)$ on $S^gM$, which has mass $\Ar{g}$
and projects to $\dd\Ar{g}$. Lift this measure locally to
$S^g\widetilde M$. The flow acts freely and properly there by
minimization. In a flow box, translation invariance factors the
lift into arclength along the orbits and a transverse measure.
The transverse measures agree under changes of section and hence
give a measure on oriented $g$-lines.

\begin{definition}[Liouville current]\label{def:liouville-current}
The \emph{Liouville current} $\LiouvilleCurrent{g}$ is the measure
on $\mathcal G$ obtained by summing this transverse measure over
the two orientations of each $g$-line and pushing the result
forward by the endpoint map.
\end{definition}

Equivariance gives $\Gamma$-invariance. For local finiteness,
take a compact set of endpoint pairs. The corresponding
hyperbolic lines all meet a common compact ball, so the $g$-lines
meet a fixed enlargement of this ball. Each spends at least a unit
of time in a further enlargement of finite Liouville mass.

In transverse coordinates we write $\dd\LiouvilleCurrent{g}$ for
the measure on unoriented $g$-lines before passage to endpoints.
Along a lifted arc parametrized by $g$-arclength $s$, let $\theta$
be the angle of crossing. The normal speed is $|\sin\theta|$ and
each orientation contributes a factor $1/(2\pi)$. Thus
\begin{equation}\label{eq:crofton-density}
    \dd\LiouvilleCurrent{g}
       =\frac{1}{\pi}\sin\theta\,\dd\theta\,\dd s,\qquad 0<\theta<\pi.
\end{equation}
Integration in $\theta$ gives $2/\pi$ per unit of arclength.

To apply Definition~\ref{def:currents}, we may choose representatives
by the actual crossing point of the $g$-lines. Indeed, the action on
linked pairs is free, so the inverse image of a fundamental domain
under the endpoint maps is again a fundamental domain, even when
several lines share endpoints.

For $i(\CountingCurrent{c},\LiouvilleCurrent{g})$, integrate
\eqref{eq:crofton-density} along one full period of a lifted
$g$-geodesic in $c$. The corresponding deck transformation
$\delta$ fixes both ideal endpoints. The cosets of
$\langle\delta\rangle$ in Definition~\ref{def:counting-current}
and the discussion following it account for all traversals.
The period is $\Len{g}(c)$ by Lemma~\ref{lem:minimizing}.
For $i(\LiouvilleCurrent{g},\LiouvilleCurrent{g})$, integrate instead
against the transverse measure of the first line times arclength,
of total mass $\Ar{g}$ downstairs. We obtain
\begin{equation}\label{eq:crofton}
    i(\CountingCurrent{c},\LiouvilleCurrent{g})=\frac2\pi\Len{g}(c),\qquad
    i(\LiouvilleCurrent{g},\LiouvilleCurrent{g})=\frac2\pi\Ar{g}.
\end{equation}
With the normalization of \cite[Proposition~14]{BonahonCurrents}
for hyperbolic metrics, the current is $(\pi/2)\LiouvilleCurrent{g}$
and intersection gives marked length directly. We keep
\eqref{eq:crofton-density} and extend marked length continuously
to currents by
\begin{equation}\label{eq:length-current}
    \Len{g}(\alpha)=\frac{\pi}{2}i(\alpha,\LiouvilleCurrent{g}).
\end{equation}
In particular, $\Len{g}(\CountingCurrent{c})=\Len{g}(c)$ and
$\Len{g}(\LiouvilleCurrent{g})=\Ar{g}$.

""")
s=once(s,r"""The cosets of
$\langle\delta\rangle$ in Definition~\ref{def:counting-current}
and the discussion following it account for all traversals.""",r"""Indexing the lifts by
$\Gamma/\langle\delta\rangle$ gives precisely the multiplicity
in Definition~\ref{def:counting-current}.""")
assert s.count(r'\Len{h}(C_g)')==2
s=s.replace(r'\Len{h}(C_g)',r'\Len{h}(\LiouvilleCurrent{g})')
s=once(s,r'i(C_g,C_h)',r'i(\LiouvilleCurrent{g},\LiouvilleCurrent{h})')
s=once(s,r"""the deck group. This bounds $i(\LiouvilleCurrent{g},\LiouvilleCurrent{h})$ from above, since over a""",r"""the deck group. This bounds
$i(\LiouvilleCurrent{g},\LiouvilleCurrent{h})$ from above, since over a""")
assert 'C_g' not in s and 'C_h' not in s
w(18).write_text(s)
ref='references.tex'
(work/ref).write_text(once((S/ref).read_text(),r'\bibitem{BM}',r"""\bibitem{BonahonCurrents}
F.~Bonahon, \emph{The geometry of Teichm\"uller space via geodesic
currents}, Invent. Math. \textbf{92} (1988), no.~1, 139--162.
\doi{10.1007/BF01393996}.

\bibitem{BM}"""))
log('U018 定义端点推前，将实际横截密度与端点测度分开。对照 Bonahon 命题 14，核算角积分、满周期、两种度量的上界及共形特例。')
