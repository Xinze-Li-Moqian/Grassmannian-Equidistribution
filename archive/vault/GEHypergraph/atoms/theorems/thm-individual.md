---
id: dd4e1fc70c52
type: theorem
references:
  - "[[ref-hopf|p. 47]]"
---

# Theorem 1.3

## Statement

> [!theorem] Theorem 1.3
> There is a residual subset of $\mathcal O$ such that for every metric $g$ in this subset there exists a sequence of geometrically distinct closed geodesics $\gamma_j$ with
>
> $$
> \eta_{\gamma_j}\rightharpoonup m_g . \tag{1.6}
> $$

## Proof

> [!note]- Proof (click to expand)
> *Proof of Theorem 1.3 when $\chi(M)<0$.* For $k\ge1$ put
>
> $$
> E_k=\{h\in\mathcal O:\text{some closed }h\text{-geodesic }\gamma
> \text{ satisfies }d_w(\eta_\gamma,m_h)<1/k\}.
> $$
>
> Each $E_k$ is open in $\mathcal O$. By [[lem-nondegenerate|Lemma 5.2]] the witnessing orbit continues, and both its normalized orbital measure and $m_h$ vary continuously. Each $E_k$ is dense by [[prop-selection|Proposition 5.3]], since $m_{h_j}\rightharpoonup m_g$ along the approximating metrics there. Hence $\bigcap_k E_k$ is residual in $\mathcal O$.
>
> At a fixed metric $g$ in this intersection choose one witnessing orbit for each $k$. Their probabilities converge to $m_g$. A fixed geometric image determines one symmetrized probability, independent of orientation and iteration, and this probability is singular with respect to $m_g$. Thus no image occurs infinitely often. Pass to a subsequence with distinct images and to primitive representatives to obtain (1.6).
>
> *Completion of the proof of Theorem 1.3.* Hopf’s theorem [⁠[[ref-hopf|14]], p. 47] states that a closed surface without conjugate points has nonpositive total curvature, with equality only if its Gaussian curvature vanishes identically. The nonorientable case also follows on the orientation cover. By Gauss–Bonnet, $\mathcal N$ is empty if $\chi(M)>0$ and consists of the flat metrics if $\chi(M)=0$. Flat metrics have empty smooth interior. Indeed, for a smooth nonconstant $f$ and flat $g$, the curvature of $e^{2\varepsilon f}g$ is $-\varepsilon e^{-2\varepsilon f}\Delta_g f$, which is nonzero somewhere for every $\varepsilon\ne0$. Thus $\mathcal O$ is empty if $\chi(M)\ge0$. Section 5 proves the theorem in all remaining cases.

## Notes

> [!note]- Notes (click to expand)
> Stated in Section 1.2; proved in Section 5 and Section 6.
