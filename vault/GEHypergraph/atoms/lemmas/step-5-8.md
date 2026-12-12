---
id: 504df7b4735f
type: lemma
rigor: stated
---

# Lemma — Critical points give prescribed base moments (5.8)

Critical points give prescribed base moments.

## Statement

> [!lemma] Critical points give prescribed base moments (5.8)
> With $\nu_n=w_n\,\nu_{\gamma_{c_n}(g_{t_n})}$, for $1\le i\le m$,
> $$
> \int_Mf_i\,d(\pi_*\nu_n)=\int_Mf_ie^{\sum_j(t_n)_jf_j}dA_g+2(t_n)_i\ \longrightarrow\ \int_Mf_i\,dA_g.\tag{5.8}
> $$


## Proof

> [!note]- Proof (click to expand)
> At the interior maximum $\nabla Q_n(t_n)=0$. By [[step-5-3|(5.3)]], $\partial_iF_n(g_t)=w_n\int_{\gamma_{c_n}(g_t)}f_i\,ds=\int f_i\,d(\pi_*\nu_n)$ (since $\pi_*\nu_\gamma$ is arclength on $\gamma$), $\partial_iS=\int f_ie^{\sum t_jf_j}dA_g$, and $\partial_i|t|^2=2t_i$. Convergence uses $t_n\to0$.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 12, (5.8).
> - Rests on: [[def-orbit|Symmetrized orbital measure and probability (1.5)]], [[step-5-3|Lengths along a conformal family (5.2)–(5.3)]], [[step-5-7|Q has a unique maximum at 0 (5.7)]].
