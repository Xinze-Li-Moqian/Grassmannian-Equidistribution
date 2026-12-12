---
id: c11a90b766f5
type: lemma
rigor: stated
---

# Lemma — Positive frequencies have no wavefront at ξ(V) < 0 (3.3)

Positive frequencies have no wavefront at ξ(V) < 0.

## Statement

> [!lemma] Positive frequencies have no wavefront at ξ(V) < 0 (3.3)
> With $u_N=\chi\psi_Nu$ (base cutoff $\chi$, angular cutoffs $\psi_N$ with a common support and plateau, bounded derivatives through order two, $\|\psi_N^{(N+2)}\|_\infty\le C(CN)^N$), in a cone $\xi_\theta\le-c|\xi|$:
> $$
> |\widehat{u_N}(\xi_x,\xi_\theta)|\le C(CN)^N\sum_{k\ge1}(1+|\xi_\theta-k|)^{-N-2}\le C'(C'N)^N(1+|\xi|)^{-N}.\tag{3.3}
> $$


## Proof

> [!note]- Proof (click to expand)
> Such $\psi_N$ exist: convolve a fixed cutoff with $N$ mollifiers of scale $N^{-1}$, keeping the total enlargement of the support fixed; put two derivatives on the fixed cutoff and one on each mollifier. The family $\{u_N\}$ is bounded in $\mathcal E'$: two angular integrations by parts give a bound by $\sum_{k\ge1}k^{-2}$. Since $u$ has only frequencies $k\ge1$, the angular Fourier transform of $\psi_Ne^{ik\theta}$ at $\xi_\theta$ is controlled by $N+2$ integrations by parts as $C(CN)^N(1+|\xi_\theta-k|)^{-N-2}$, and the base Fourier transforms of $\chi a_k$ are bounded (only the $L^1$ norm of $\chi$ against the bounded $a_k$ enters). In the cone, $\xi_\theta<0<k$ so $|\xi_\theta-k|\ge c'|\xi|+k$, and the sum gives the right side.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 5, (3.3).
> - Rests on: [[def-u|Positive-frequency part of μ − m_g (2.6)–(2.7)]], [[w15-b2|Fourier decay of a bounded family of cutoffs (Strohmaier–Witten)]].
