---
id: b6e70365ab43
type: theorem
rigor: stated
---

# Theorem 1.3 — Individual approximation on the interior of the no-conjugate set

Individual approximation on the interior of the no-conjugate set.

## Statement

> [!theorem] Theorem 1.3
> There is a residual subset of $\mathcal O$ such that for every $g$ in it there is a sequence of geometrically distinct closed geodesics $\gamma_j$ with
> $$
> \eta_{\gamma_j}\rightharpoonup m_g.\tag{1.6}
> $$


## Proof

> [!note]- Proof (click to expand)
> If $\chi(M)\ge0$, $\mathcal O=\varnothing$ and the statement is vacuous (step “$\mathcal O=\varnothing$ for $\chi\ge0$”). Assume $\chi(M)<0$. For $k\ge1$ let $E_k=\{h\in\mathcal O:\exists$ closed $h$-geodesic $\gamma$ with $d_w(\eta_\gamma,m_h)<1/k\}$.
>
> $E_k$ is open in $\mathcal O$: a witnessing geodesic is nondegenerate ([[lem-5-2|Lemma 5.2]]), so it continues smoothly to nearby metrics, and its orbital probability and $m_h$ depend continuously on $h$.
>
> $E_k$ is dense in $\mathcal O$: given $g\in\mathcal O$, [[prop-5-3|Proposition 5.3]] gives $h_j\to g$ in $\mathcal O$ and closed $h_j$-geodesics with $\eta_{\gamma_j}\rightharpoonup m_g$; since $m_{h_j}\to m_g$, eventually $d_w(\eta_{\gamma_j},m_{h_j})<1/k$.
>
> So $\bigcap_kE_k$ is residual in $\mathcal O$. For $g$ in it, choose a witness $\gamma_k$ for each $k$; then $\eta_{\gamma_k}\rightharpoonup m_g$. Since $m_g$ has full support it is not the probability of a single closed orbit, so no image occurs infinitely often along a convergent subsequence and one can pass to geometrically distinct images; replacing each by its primitive representative does not change $\eta$.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 2; proved p. 12 (χ<0) and p. 13 (χ≥0).
> - Rests on: [[def-nco|No-conjugate set, its complement and its interior (1.3)]], [[def-orbit|Symmetrized orbital measure and probability (1.5)]], [[def-liouville|Normalized Liouville measure and its pushforward to lines (1.1)]], [[def-ek|Metrics with a 1/k-good closed geodesic]], [[lem-5-2|Lemma 5.2]], [[prop-5-3|Proposition 5.3]], [[step-hopf-empty|𝒪 is empty when χ(M) ≥ 0]], [[std-ift|Continuation of periodic orbits]], [[std-baire|Baire category]].
