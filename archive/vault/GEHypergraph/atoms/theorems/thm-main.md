---
id: d567081f65de
type: theorem
references:
  - "[[ref-li-staffa|Theorem 1.1]]"
---

# Theorem 1.1

## Statement

> [!theorem] Theorem 1.1
> Let $M$ be a closed connected smooth surface, possibly nonorientable. There exists a residual subset $\mathcal R\subset\operatorname{Met}^\infty(M)$ such that for every $g\in\mathcal R$ there is a sequence of nonconstant closed $g$-geodesics $\{\gamma_j\}_{j\ge1}$ satisfying
>
> $$
> \lim_{N\to\infty}
> \frac{\displaystyle\sum_{j=1}^N\int_0^{\ell_g(\gamma_j)}
> H\bigl(\gamma_j(s),[\dot\gamma_j(s)]\bigr)\,ds}
> {\displaystyle\sum_{j=1}^N\ell_g(\gamma_j)}
> =\int_{G_1(M)}H\,d\Lambda_g
> \qquad \text{for every } H\in C(G_1(M)). \tag{1.2}
> $$
>
> Here each geodesic is parametrized by $g$-arclength. In particular, the tangent-line lifts of closed geodesics are dense in $G_1(M)$.

## Proof

> [!note]- Proof (click to expand)
> *Proof of Theorem 1.1.* On $\mathcal C$, intersect the residual set of [[thm-rigidity|Theorem 1.2]] with the residual set of Li and Staffa [⁠[[ref-li-staffa|18]], Theorem 1.1]. For every metric in the intersection the resulting base-equidistributed sequence satisfies [[eq-grassmannian|(1.2)]].
>
> On $\mathcal O$, [[thm-individual|Theorem 1.3]] gives a residual set of metrics with individual convergence [[thm-individual|(1.6)]]. Fix one of these metrics. The sum of the lengths tends to infinity since a nonconstant closed geodesic of a fixed compact metric has a positive length lower bound given by the injectivity radius. For each continuous test, split the average [[thm-rigidity|(3.4)]] into a fixed finite initial part and a tail on which the normalized orbit errors are uniformly small. The initial part has vanishing relative weight, so the averages converge to $m_g$. Projection to $G_1(M)$ gives [[eq-grassmannian|(1.2)]].
>
> Finally, $\mathcal C\cup\mathcal O= \operatorname{Met}^\infty(M)\setminus\partial\mathcal N$ is open and dense. A relatively meagre subset of either open set is meagre in the ambient space. The two exceptional sets together with the nowhere dense boundary $\partial\mathcal N$ are therefore meagre. Take $\mathcal R$ to be a dense $G_\delta$ in their complement. Since $\Lambda_g$ has full support, a nonnegative continuous test supported in any given nonempty open set and positive somewhere there has positive limiting average. Thus the tangent-line lifts are dense in $G_1(M)$.

## Notes

> [!note]- Notes (click to expand)
> Stated in Section 1; proved in Section 6.
