from paper import *
s=orig(22)
s=once(s,r'''We may now assume $\chi(M)<0$. We choose the classes and
their weights using $C_g$ and hold both fixed as we vary the metric.''',r'''We may now assume $\chi(M)<0$. We approximate
$\LiouvilleCurrent{g}$ once, keeping the weighted counting
currents fixed as we vary the length functional.''')
s=once(s,r'''By Section~\ref{sec:current}, choose classes $c_n$ and weights
$w_n>0$ with $w_nc_n\rightharpoonup C_g$. Fix smooth real test''',r'''By the density result in Section~\ref{sec:current}, choose
classes $c_n$ and weights $w_n>0$ such that
\[
 w_n\CountingCurrent{c_n}\rightharpoonup\LiouvilleCurrent{g}.
\]
Fix smooth real test''')
s=once(s,r''' w_n\Len{g_t}(c_n)\longrightarrow
 \Len{g_t}(C_g)\le\int_M e^{t\cdot f}\,\dd\Ar{g},''',r''' w_n\Len{g_t}(c_n)=\Len{g_t}(w_n\CountingCurrent{c_n})
 \longrightarrow\Len{g_t}(\LiouvilleCurrent{g})
 \le\int_M e^{t\cdot f}\,\dd\Ar{g},''')
s=once(s,r'''with equality at $t=0$ by \eqref{eq:crofton}.''',r'''with $\Len{g}(\LiouvilleCurrent{g})=\Ar{g}$ at $t=0$
by \eqref{eq:crofton} and \eqref{eq:length-current}.''')
s=once(s,r'''By \eqref{eq:length-variation}, differentiating the first and last
expressions in $t_i$ at zero gives''',r'''By \eqref{eq:length-variation}, the $t_i$-derivatives at zero of
the weighted marked length and the upper bound are''')
s=once(s,r'''Thus $w_n\Len{g_{t_n}}(c_n)\to\Len{g_a}(C_g)$ along this subsequence.''',r'''Thus $w_n\Len{g_{t_n}}(c_n)\to\Len{g_a}(\LiouvilleCurrent{g})$
along this subsequence.''')
s=once(s,r'0\leq\Len{g_a}(C_g)-',r'0\leq\Len{g_a}(\LiouvilleCurrent{g})-')
s=once(s,r'''By uniform approximation and the choice of classes,''',r'''Uniform approximation gives the first limit below.
The second holds along every subsequence by the choice of $c_n,w_n$.''')
s=once(s,r'w_{n(m)}c_{n(m)}\rightharpoonup C_g .',r'w_{n(m)}\CountingCurrent{c_{n(m)}}\rightharpoonup\LiouvilleCurrent{g}.')
assert 'C_g' not in s
w(22).write_text(s)
log('U022 把固定的流序列送入变化的长度泛函，核对 t=0 的等号。保留 t_n 到 a 的长度比论证，并区分对角序列上投影收敛与计数流收敛的来源。')
