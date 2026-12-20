from paper import *
s=orig(21)
s=once(s,r'''let $h_s=e^{2sf}h$ for small $s$. We can differentiate
$\Len{h_s}(c)$ without differentiating $\gamma_c(h_s)$.''',r'''let $h_s=e^{2sf}h$ for small $s$. By Lemma~\ref{lem:minimizing},
$\Len{h_s}(c)=\Len{h_s}(\gamma_c(h_s))$. We can differentiate
the marked length without differentiating $\gamma_c(h_s)$.''')
s=s.rstrip()+r"""
If $c=c_0^m$, uniqueness in Lemma~\ref{lem:unique-minimizer}
identifies $\gamma_c(g_t)$ with the $m$-fold traversal of
$\gamma_{c_0}(g_t)$. Each term in \eqref{eq:length-variation}
is therefore $m$ times the corresponding term for $c_0$.
"""
w(21).write_text(s)
log('U021 定类的标记长度等于其极小测地线的实际长度。由唯一性核查遍历 m 次时标记长度导数、曲线积分和轨道测度投影三项同时乘 m。')
