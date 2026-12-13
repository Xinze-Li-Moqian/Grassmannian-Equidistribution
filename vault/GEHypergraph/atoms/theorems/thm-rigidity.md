---
id: 8dc7067e332f
type: theorem
---

# Theorem 1.2

## Statement

> [!theorem] Theorem 1.2
> There is a residual subset of $\mathcal C$ such that for every metric $g$ in this subset, $m_g$ is the unique probability measure $\mu$ on $S_gM$ satisfying
>
> $$
> (\varphi_t^g)_*\mu=\mu\quad(t\in\mathbb R),\qquad
> R_*\mu=\mu,\qquad \pi_*\mu=A_g^{-1}\,dA_g. \tag{1.4}
> $$
>
> Consequently, for such a metric every base-equidistributed sequence of closed geodesics satisfies [[eq-grassmannian|(1.2)]].

## Proof

> [!note]- Proof (click to expand)
> *Proof of Theorem 1.2.* For each $n\ge1$ the set
>
> $$
> B_n=\{g\in\operatorname{Met}^\infty(M):d_w(\mu,m_g)\ge1/n
> \text{ for some }\mu\in\mathcal P_g\}
> $$
>
> is closed by compactness of $\operatorname{Prob}(Y)$, the closed graph property in [[pg|Section 2.1]] and weak continuity of $m_g$. Consequently
>
> $$
> \{g:\mathcal P_g=\{m_g\}\}
> =\bigcap_{n\ge1}\bigl(\operatorname{Met}^\infty(M)\setminus B_n\bigr)
> $$
>
> is a $G_\delta$, dense in $\mathcal C$ by [[prop-density|Proposition 3.5]].
>
> At any such metric, let $\{\gamma_j\}$ be base-equidistributed. Form the length-weighted averages
>
> $$
> \frac{\sum_{j=1}^N\ell_g(\gamma_j)\,\eta_{\gamma_j}}
> {\sum_{j=1}^N\ell_g(\gamma_j)} . \tag{3.4}
> $$
>
> Each average is invariant under the geodesic flow and reversal. Its projection to $M$ converges to normalized area by base equidistribution. Thus every weak subsequential limit satisfies [[eq-conditions|(1.4)]] and equals $m_g$. Compactness gives convergence of the whole sequence. Under $(x,v)\mapsto(x,[v])$ the two directions in [[orbital|(1.5)]] have the same image. Pushing (3.4) forward therefore proves [[eq-grassmannian|(1.2)]].

## Notes

> [!note]- Notes (click to expand)
> Stated in Section 1.2; proved in Section 3.2.
