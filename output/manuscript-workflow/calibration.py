from config import *
D=W/'checks'
def trial(i,start,end,new):
 p=read('units')[i-1]['actual_file']
 f=D/'base'/p
 s=f.read_text()
 old=s[s.index(start):s.index(end,s.index(start))]
 out=D/f'U{i:03d}-pilot.diff'
 out.write_text(''.join(difflib.unified_diff(s.splitlines(True),s.replace(old,new).splitlines(True),fromfile='原稿/'+p,tofile='小样/'+p)))
 (D/f'U{i:03d}-pilot.tex').write_text(s.replace(old,new))
 print(out.read_text())
if sys.argv[1]=='19':
 trial(19,'A meeting at times','Since the rescaled masses',r"""In normal coordinates at $x$, rescale distances by $s^{-1}$.
At times $sp$ and $sq$, $0\leq p,q\leq1$, the two positions are
\[
             pv \qquad\text{and}\qquad \zeta+qw+O(s),
\]
respectively. The error is uniform for $|\zeta|\leq2$ by smooth
dependence of the exponential map and parallel transport.
Thus a meeting puts $\zeta$ within $O(s)$ of
$P(v,w)=[0,1]v-[0,1]w$ (Figure~\ref{fig:crossings}(c)).

Tensor the preceding weak limit with $\mu_x$ in the variable $v$.
For each $\varepsilon>0$, all meetings for sufficiently small $s$
lie in the fixed closed set
\[
 \{(v,\zeta,w):\Dist(\zeta,P(v,w))\leq\varepsilon\}.
\]
Apply the closed-set bound as $s\downarrow0$, then let
$\varepsilon\downarrow0$. For fixed $v,w$ the remaining
$\zeta$-section is the parallelogram $P(v,w)$, contained in
$\overline B_2(0)$ and of area $|\sin\angle(v,w)|$.
This area is zero also when the parallelogram degenerates to a segment.
""")
else:
 trial(22,'To see that $t_n',' Setting $\\partial',r"""Take a subsequence along which $t_n\to a\in B$. The current
limit above applies at the fixed parameter $a$. To compare it
with the maximum, observe that the ratio of the two line elements
is $e^{(t_n-a)\cdot f}$. Taking infima over representatives of
$c_n$ gives
\[
 \left|\log\frac{\Len{g_{t_n}}(c_n)}{\Len{g_a}(c_n)}\right|
 \leq\|(t_n-a)\cdot f\|_\infty .
\]
Thus $w_n\Len{g_{t_n}}(c_n)\to\Len{g_a}(C_g)$ along this subsequence.
Passing to the limit in $Q_n(0)\leq Q_n(t_n)$ gives
\[
 0\leq\Len{g_a}(C_g)-\int_M e^{a\cdot f}\,\dd\Ar{g}-|a|^2
 \leq -|a|^2.
\]
Every accumulation point is therefore zero. Since $B$ is compact,
$t_n\to0$, so for large $n$ all $m$ partial derivatives vanish
at the same interior point $t_n$ (Figure~\ref{fig:selection}).""")
