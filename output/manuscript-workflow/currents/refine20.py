from paper import *
s=r"""For $g\in\mathcal O$ and $\chi(M)<0$, choose classes $c_n$
and weights $w_n>0$ such that
$w_n\CountingCurrent{c_n}\rightharpoonup\LiouvilleCurrent{g}$.
By Proposition~\ref{prop:angular}, it remains to find nearby metrics
for which the weighted orbital measures of the geodesic representatives
project in the limit to $\dd\Ar{g}$. We use the first variation of
marked length in a fixed class. Along $e^{2sf}g$ the derivative
at $s=0$ gives the integral of $f$ along the minimizing geodesic.
Varying the metric will allow us to approximate finitely many
area integrals at once.
"""
w(20).write_text(s)
log('U020 明确所求的是邻近度量的测地线代表，并写清一阶变分在 s=0 求值。')
