---
id: 7877fbe78f6d
type: lemma
rigor: stated
---

# Lemma 3.1 — Conjugate directions lie in the support of every μ ∈ 𝒫_g

Conjugate directions lie in the support of every μ ∈ 𝒫_g.

## Statement

> [!lemma] Lemma 3.1
> Let $g$ be a smooth metric on a closed connected surface and $\mu\in\mathcal P_g$. Every direction whose complete geodesic has conjugate points belongs to $\operatorname{supp}\mu$.


## Proof

> [!note]- Proof (click to expand)
> Oriented case. Form $F=1+2u$. Suppose a conjugate direction $z$ lies outside $\operatorname{supp}\mu$. The complement of the support is open and flow-invariant, so the whole orbit of $z$ lies in it. Since $Xu=0$ and $u_0=0$, $u_1=0$ are smooth, [[w2-cor42|Bohr–Lefeuvre–Paternain, Cor. 4.2]] says the singular support of $u$ consists of geodesics without conjugate points; hence $F$ is smooth near every point of the orbit of $z$.
>
> Near each point of the orbit, [[step-3-1|(3.1)]] gives $V\,\mathrm{Im}F\le-\frac12$. Put $h=\mathrm{Im}F$. Then $Xh=0$, so $dh$ is transported by the cotangent (linearized) geodesic flow and annihilates $X$; by the [[std-structure|structure equations]]
> $$
> j(t)=-dh_{\varphi^g_tz}(V)
> $$
>
> solves $j''+K_g(\gamma_z(t))j=0$, and $j(t)\ge\frac12$ for all $t$. But $z$ has conjugate points, so the identity [[step-2-3|(2.3)]] forbids a positive global Jacobi solution: contradiction.
>
> Nonorientable case. Lift $g$ and $\mu$ to the connected [[step-double-cover|orientation double cover]] with equal sheet weights; the lift lies in $\mathcal P_{\hat g}$, the oriented argument applies there, and the conclusion descends because conjugate directions lift to conjugate directions.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 4–5.
> - Rests on: [[def-p|Invariant, reversal-symmetric probabilities with area projection (1.4)]], [[step-conj-open|Index characterization of conjugate points]], [[def-u|Positive-frequency part of μ − m_g (2.6)–(2.7)]], [[w2-cor42|Singular support of invariant distributions (Bohr–Lefeuvre–Paternain)]], [[step-3-1|On a support gap, V Im F ≤ −1/2 (3.1)]], [[std-structure|Structure equations of SM]], [[step-2-3|No positive Jacobi solution along a conjugate geodesic (2.3)]], [[step-double-cover|Reduction of the nonorientable case]].
