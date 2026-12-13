---
id: 66f8268afe86
type: proposition
---

# Proposition 5.3

## Statement

> [!proposition] Proposition 5.3
> Each $g\in\mathcal O$ admits metrics $h_j\in\mathcal O$ and closed $h_j$-geodesics $\gamma_j$ with
>
> $$
> h_j\longrightarrow g\ \text{smoothly},\qquad
> \eta_{\gamma_j}\rightharpoonup m_g .
> $$

## Proof

> [!note]- Proof (click to expand)
> By the density theorem of [[bonahon|Section 4]], choose individual closed-curve currents $c_n$ with
>
> $$
> w_nc_n\longrightarrow C_g,\qquad w_n>0 . \tag{5.4}
> $$
>
> Keep these classes and weights fixed as the metric varies. The weighted length functions $F_n(h)=w_n\ell_h(c_n)$ satisfy
>
> $$
> F_n(h)\longrightarrow\ell_h(C_g) \tag{5.5}
> $$
>
> for every $h\in\mathcal N$ by [[liouville-current|(4.5)]] and continuity of intersection. We select metrics at which the first derivatives in [[length-variation|(5.3)]] control finitely many base integrals simultaneously.
>
> Fix smooth real functions $f_1,\ldots,f_m$ with $f_1=1$. Choose a closed ball $B_r$ of positive radius centered at zero in $\mathbb R^m$ so small that [[length-variation|(5.2)]] lies in $\mathcal O$ on an open neighborhood of $B_r$. Convergence in (5.5) is uniform on this ball. Indeed, compare the lengths of the same curve in two metrics and minimize in the class in both directions using [[lem-minimizing|Lemma 5.1]]. This gives
>
> $$
> |\log F_n(g_t)-\log F_n(g_a)|
> \le\left\|\sum_{i=1}^m(t_i-a_i)f_i\right\|_\infty . \tag{5.6}
> $$
>
> Since $F_n(g)\to A_g>0$, we have uniform boundedness and equicontinuity, so pointwise convergence on the compact ball is uniform.
>
> The length bound [[lem-length-bound|(4.8)]] suggests subtracting its right side and enforcing a strict maximum at the origin in the limit. Put
>
> $$
> Q_n(t)=F_n(g_t)-\int_M e^{\sum_i t_i f_i}\,dA_g-|t|^2 . \tag{5.7}
> $$
>
> The uniform limit satisfies
>
> $$
> Q(t)=\ell_{g_t}(C_g)-\int_M e^{\sum_i t_i f_i}\,dA_g-|t|^2
> \le-|t|^2,\qquad Q(0)=0.
> $$
>
> Thus any maximizers $t_n$ of $Q_n$ on $B_r$ tend to zero, since every limit point maximizes $Q$. They are interior for large $n$. Differentiating (5.7) there and using [[length-variation|(5.3)]] gives, for $1\le i\le m$,
>
> $$
> w_n\int_{\gamma_{c_n}(g_{t_n})} f_i\,ds_{g_{t_n}}
> =\int_M f_i e^{\sum_j(t_n)_j f_j}\,dA_g+2(t_n)_i
> \longrightarrow\int_M f_i\,dA_g . \tag{5.8}
> $$
>
> Choose a countable uniformly dense family of smooth real tests in $C(M)$ starting with $1$. For the first $m$ tests shrink the ball so that every metric in it differs from $g$ by less than $1/m$ in the first $m$ seminorms defining the smooth topology. Choose strictly increasing indices $n(m)$ for which the first $m$ errors in (5.8) are less than $1/m$. Denote the selected metrics by $h_m$, their geodesics by $\gamma_m$ and the weighted measures by $\nu_m=w_{n(m)}\nu_{\gamma_m}$. Then $h_m\to g$ smoothly. The constant test gives $\nu_m(Y)\to A_g$, so uniform density gives convergence on all base tests. Together with (5.4) we have
>
> $$
> \pi_*\nu_m\rightharpoonup dA_g,\qquad
> \mathcal C_{h_m}(\nu_m)=w_{n(m)}c_{n(m)}\longrightarrow C_g . \tag{5.9}
> $$
>
> The bounded masses give weak subsequential compactness on $Y$. Any limit $\nu$ is invariant for $g$ by [[pg|(2.1)]], is reversal symmetric and projects to $dA_g$. [[lem-current-continuity|Lemma 4.1]] and (5.9) give $\mathcal C_g(\nu)=C_g$. [[prop-angular|Proposition 4.3]] now forces $\nu=L_g$. Thus the whole sequence converges to $L_g$. Dividing by total mass cancels the weights and yields $\eta_{\gamma_m}\rightharpoonup L_g/A_g=m_g$.
