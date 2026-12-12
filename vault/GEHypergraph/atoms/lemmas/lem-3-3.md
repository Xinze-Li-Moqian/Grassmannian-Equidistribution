---
id: 7989376c0cb6
type: lemma
rigor: stated
---

# Lemma 3.3 — Analytic wavefront set of positive-frequency invariant distributions

Analytic wavefront set of positive-frequency invariant distributions.

## Statement

> [!lemma] Lemma 3.3
> Let $g$ be real-analytic on a closed oriented surface. Suppose $Xu=0$ and in every local analytic angular chart $u(x,\theta)=\sum_{k\ge1}a_k(x)e^{ik\theta}$ with $\sup_k\|a_k\|_{L^\infty_{loc}}<\infty$. Then
> $$
> WF_A(u)\subset\{(z,\xi):\xi(X_z)=0,\ \xi(V_z)>0\}.\tag{3.2}
> $$
>
> Moreover, $u$ is analytic near every direction with a negative compact index variation.


## Proof

> [!note]- Proof (click to expand)
> Half cone. By [[step-3-3|(3.3)]] and the [[w15-b2|cutoff criterion]], $WF_A(u)\subset\{\xi(V)\ge0\}$.
>
> Characteristic set. $X$ is an analytic operator and $Xu=0$, so [[w15-wf|analytic elliptic regularity]] gives $WF_A(u)\subset\mathrm{Char}(X)=\{\xi(X)=0\}$. By covariance under the analytic flow maps and $Xu=0$, $WF_A(u)$ is invariant under cotangent transport $\xi_t=(D\varphi^g_t(z)^{-1})^*\xi$.
>
> Strict positivity. For $(z,\xi)\in WF_A(u)$ put $j(t)=\xi_t(V_{\varphi^g_tz})$. By the [[std-structure|structure equations]] $j'r'+K_g(\gamma_z(t))j=0$, and $j\ge0$ for all $t$ by the half cone and invariance. $j\not\equiv0$: if $j=j'=0$ at one time, then $\xi_t$ annihilates $X,V,[V,X]$, a frame, so $\xi=0$. A nonzero nonnegative Jacobi solution is strictly positive. This proves (3.2).
>
> Analyticity. If $z$ has a negative compact index variation, a positive Jacobi solution along $\gamma_z$ contradicts [[step-2-3|(2.3)]], so there is no covector of $WF_A(u)$ over $z$. The projection of $WF_A(u)$ is the analytic singular support, so $u$ is analytic near $z$.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 5–6.
> - Rests on: [[def-u|Positive-frequency part of μ − m_g (2.6)–(2.7)]], [[step-3-3|Positive frequencies have no wavefront at ξ(V) < 0 (3.3)]], [[w15-b2|Fourier decay of a bounded family of cutoffs (Strohmaier–Witten)]], [[w15-wf|Covariance, elliptic regularity, analytic singular support (Strohmaier–Witten)]], [[std-structure|Structure equations of SM]], [[std-sturm|Positive Jacobi solutions]], [[step-2-3|No positive Jacobi solution along a conjugate geodesic (2.3)]], [[def-index|Normal index form along a complete geodesic (2.2)]].
