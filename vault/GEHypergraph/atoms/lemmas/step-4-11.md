---
id: ba8083c63f6e
type: lemma
rigor: stated
---

# Lemma — Crossings bounded by a sine-weighted near-diagonal integral (4.11)

Crossings bounded by a sine-weighted near-diagonal integral.

## Statement

> [!lemma] Crossings bounded by a sine-weighted near-diagonal integral (4.11)
> With $K_\varepsilon(x,y)=\mathbf 1_{\{d_g(x,y)<\varepsilon\}}/(\pi\varepsilon^2)$ and parallel transport $P_{y\to x}$ along the short joining geodesic,
> $$
> P_s\le s^2\liminf_{\varepsilon\downarrow0}\iint K_\varepsilon(x,y)\,\bigl|\sin\angle(v,P_{y\to x}w)\bigr|\,d\nu(x,v)\,d\nu(y,w),\tag{4.11}
> $$
>
> and the limit equals $\int_M\iint|\sin(\theta-\varphi)|\,d\nu_x(\theta)d\nu_x(\varphi)\,dA_g(x)$.


## Proof

> [!note]- Proof (click to expand)
> For a pair $(v,w)$ let $I_\varepsilon(v,w)=\int_0^s\int_0^sK_\varepsilon(\gamma_v(t),\gamma_w(a))\,|\sin\angle(\dot\gamma_v(t),P\dot\gamma_w(a))|\,dt\,da$. At an interior transverse crossing the displacement map $(t,a)\mapsto$ (difference of points) has Jacobian $|\sin|$ of the crossing angle, so by the inverse function theorem the contribution tends to $1$: $\mathbf 1_{\text{crossing}}\le\liminf I_\varepsilon$. Fatou and flow invariance give (4.11).
>
> Identifying the limit when the conditional measures are singular: work in local orthonormal frames with a partition of unity; transport changes angles by $O(\varepsilon)$. The absolutely convergent series [[std-sin|(4.12)]] reduces each term to ball averages of the bounded functions $a_k(x)=\int e^{ik\theta}d\nu_x$; [[std-measure|Lebesgue differentiation]] gives a.e. convergence, boundedness gives dominated convergence, and absolute summability passes the limit through the series. Local base-pair masses are uniformly bounded because $\pi_*\nu=dA_g$, so the $O(\varepsilon)$ error vanishes.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 10, (4.11).
> - Rests on: [[step-4-10|P_s counts short crossing segments (4.10)]], [[std-measure|Fatou, Lebesgue, dominated convergence]], [[std-sin|Fourier series of |sin|]].
