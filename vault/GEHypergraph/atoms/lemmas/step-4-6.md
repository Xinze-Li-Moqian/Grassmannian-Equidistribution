---
id: 46f617ed80b3
type: lemma
rigor: stated
---

# Lemma — Currents tested by a compactly supported ψ (4.6)

Currents tested by a compactly supported ψ.

## Statement

> [!lemma] Currents tested by a compactly supported ψ (4.6)
> For $\psi$ continuous with compact support on endpoint pairs, a cutoff $\chi\ge0$ equal to $1$ on a large ball, and $T_h(v)=\int_{\mathbb R}\chi(\gamma^h_v(t))\,dt$,
> $$
> \int\psi\,dC_h(\nu_h)=\int_{S_h\widetilde M}\frac{\chi(\pi v)\,\psi(v_h^-,v_h^+)}{T_h(v)}\,d\tilde\nu_h(v),\tag{4.6}
> $$
>
> the integrand being $0$ where the numerator vanishes.


## Proof

> [!note]- Proof (click to expand)
> Flow disintegration: along each line, $\int\chi(\gamma(t))dt/T_h=1$, so integrating over arclength and then over the transverse measure recovers $\int\psi\,dC_h$. $T_h$ is bounded below on the relevant lines (they meet the ball where $\chi=1$ along a definite length) and, by global minimization, every return to $\operatorname{supp}\chi$ happens within a fixed time, so $T_h$ is an integral over a fixed finite interval and continuous in $h$ and $v$.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 9, (4.6).
> - Rests on: [[step-lines|Lifted geodesics meet at most once]].
