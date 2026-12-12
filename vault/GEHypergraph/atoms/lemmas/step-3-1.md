---
id: 2f9199aeac75
type: lemma
rigor: stated
---

# Lemma — On a support gap, V Im F ≤ −1/2 (3.1)

On a support gap, V Im F ≤ −1/2.

## Statement

> [!lemma] On a support gap, V Im F ≤ −1/2 (3.1)
> Let $U\times J$ be a product chart disjoint from $\operatorname{supp}\mu$, so $\mu_x(J)=0$ for a.e. $x\in U$. On a smaller angular interval,
> $$
> F(x,\theta)=i\int\cot\Bigl(\frac{\theta-\varphi}2\Bigr)d\mu_x(\varphi),\qquad V\,\mathrm{Im}F(x,\theta)=-\frac12\int\csc^2\Bigl(\frac{\theta-\varphi}2\Bigr)d\mu_x(\varphi)\le-\frac12.\tag{3.1}
> $$


## Proof

> [!note]- Proof (click to expand)
> $F(x,\cdot)=1+2\sum_{k\ge1}a_k(x)e^{ik\theta}$ is the boundary value of the [[std-herglotz|Herglotz transform]] of $\mu_x$. Taking radial Abel limits $r\uparrow1$, the kernel and its angular derivatives converge uniformly on arcs strictly inside the gap, which gives the formula for $F$ ($F$ is purely imaginary there). Differentiating in $\theta$: $\partial_\theta\cot(\psi/2)=-\frac12\csc^2(\psi/2)$, and $\csc^2\ge1$ with $\mu_x$ a probability gives the bound. Where $F$ is smooth, the inequality holds everywhere by continuity.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 4–5, (3.1).
> - Rests on: [[def-u|Positive-frequency part of μ − m_g (2.6)–(2.7)]], [[std-herglotz|Herglotz boundary values]].
