---
id: d9787aa22963
type: theorem
rigor: stated
---

# Theorem 1.1 — Main theorem: Grassmannian equidistribution for generic metrics

Main theorem: Grassmannian equidistribution for generic metrics.

## Statement

> [!theorem] Theorem 1.1
> Let $M$ be a closed connected smooth surface, possibly nonorientable. There is a residual subset $\mathcal R\subset\mathrm{Met}^\infty(M)$ such that for every $g\in\mathcal R$ there is a sequence of nonconstant closed $g$-geodesics $\{\gamma_j\}_{j\ge1}$ satisfying (1.2). In particular the tangent-line lifts of closed geodesics are dense in $G_1(M)$.


## Proof

> [!note]- Proof (click to expand)
> On $\mathcal C$: intersect the residual subset of $\mathcal C$ from [[thm-1-2|Theorem 1.2]] with the [[w11-thm11|Li–Staffa residual set]] (intersected with the open set $\mathcal C$). A metric in both has a base-equidistributed sequence, and by Theorem 1.2 that sequence satisfies (1.2).
>
> On $\mathcal O$: [[thm-1-3|Theorem 1.3]] gives a residual subset of $\mathcal O$ with individual convergence $\eta_{\gamma_j}\rightharpoonup m_g$, which implies the cumulative convergence [[def-equidist|(1.2)]] (step “individual ⇒ cumulative”). When $\chi(M)\ge0$, $\mathcal O=\varnothing$ and there is nothing to do.
>
> Assembly: $\mathcal C\cup\mathcal O=\mathrm{Met}^\infty(M)\setminus\partial\mathcal N$ is open and dense. The exceptional sets in $\mathcal C$ and in $\mathcal O$ are relatively meagre in open sets, hence meagre in $\mathrm{Met}^\infty(M)$; $\partial\mathcal N$ is closed with empty interior, hence nowhere dense. The union of these is meagre, so its complement contains a dense $G_\delta$; take this as $\mathcal R$.
>
> Density of lifts: $\Lambda_g$ has full support, so by (1.2) every nonempty open subset of $G_1(M)$ meets the tangent-line lift of some $\gamma_j$.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 1; proved p. 13.
> - Rests on: [[def-g1|Grassmannian bundle of lines; space of metrics]], [[def-equidist|Cumulative equidistribution: base and Grassmannian (1.2)]], [[def-liouville|Normalized Liouville measure and its pushforward to lines (1.1)]], [[thm-1-2|Theorem 1.2]], [[thm-1-3|Theorem 1.3]], [[w11-thm11|Generic metrics have base-equidistributed closed geodesics (Li–Staffa)]], [[step-indiv-cum|Individual convergence implies cumulative convergence]], [[step-co-dense|𝒞∪𝒪 is open and dense]], [[step-hopf-empty|𝒪 is empty when χ(M) ≥ 0]], [[std-baire|Baire category]].
