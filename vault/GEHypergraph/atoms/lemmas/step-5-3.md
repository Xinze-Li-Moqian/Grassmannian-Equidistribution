---
id: fe96295a4fdd
type: lemma
rigor: stated
---

# Lemma — Lengths along a conformal family (5.2)–(5.3)

Lengths along a conformal family.

## Statement

> [!lemma] Lengths along a conformal family (5.2)–(5.3)
> Each marked closed geodesic of $g\in\mathcal O$ continues smoothly in a finite-dimensional family contained in $\mathcal O$, and uniqueness makes local branches agree. For
> $$
> g_t=e^{2\sum_{i=1}^mt_if_i}g\tag{5.2}
> $$
>
> and a closed-curve current $c$,
> $$
> \partial_{t_i}\ell_{g_t}(c)=\int_{\gamma_c(g_t)}f_i\,ds_{g_t}.\tag{5.3}
> $$
>
> No common continuation neighbourhood for infinitely many curves is asserted.


## Proof

> [!note]- Proof (click to expand)
> Nondegeneracy ([[lem-5-2|Lemma 5.2]]) and the [[std-ift|implicit function theorem]] for Poincaré maps give the smooth continuation; uniqueness in the free class identifies branches. (5.3) is the first variation of length: the curve is critical, so only the metric’s change contributes, and $\frac{d}{d\tau}e^{\tau f_i}=f_i$ at $\tau=0$.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 11, (5.2)–(5.3).
> - Rests on: [[def-nco|No-conjugate set, its complement and its interior (1.3)]], [[lem-5-2|Lemma 5.2]], [[std-ift|Continuation of periodic orbits]], [[std-variation|First and second variation]].
