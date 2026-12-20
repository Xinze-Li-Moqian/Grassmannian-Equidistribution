from paper import *
s=(N/'units/U018/v1/source'/un(18)).read_text()
s=once(s,r"""We now construct a current whose intersection with a counting
current measures the length of the corresponding geodesic.
We use $\Liouville{g}/(2\pi)$ on $S^gM$, which has mass $\Ar{g}$
and projects to $\dd\Ar{g}$. Lift this measure locally to
$S^g\widetilde M$. The flow acts freely and properly there by""",r"""We seek a current whose intersection with $\CountingCurrent{c}$
is proportional to $\Len{g}(c)$. We start with
$\Liouville{g}/(2\pi)$ on $S^gM$. It has mass $\Ar{g}$ and satisfies
$\pi_\#(\Liouville{g}/(2\pi))=\dd\Ar{g}$.
Lift this measure locally to $S^g\widetilde M$.
The flow acts freely and properly there by""")
s=once(s,r"""With the normalization of \cite[Proposition~14]{BonahonCurrents}
for hyperbolic metrics, the current is $(\pi/2)\LiouvilleCurrent{g}$
and intersection gives marked length directly. We keep""",r"""For hyperbolic metrics, Bonahon's normalization
\cite[Proposition~14]{BonahonCurrents} uses
$(\pi/2)\LiouvilleCurrent{g}$, so that intersection gives marked
length directly. We keep""")
w(18).write_text(s)
log('U018 回读保留面积元的显式推前公式。构造动机说明配对与长度成比例，避免在说明系数前暗示直接相等。')
