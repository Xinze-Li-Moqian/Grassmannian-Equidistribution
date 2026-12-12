---
id: e835e08bb7c1
type: lemma
rigor: stated
---

# Lemma — log F_n is uniformly Lipschitz in t (5.6)

log F_n is uniformly Lipschitz in t.

## Statement

> [!lemma] log F_n is uniformly Lipschitz in t (5.6)
> Fix smooth $f_1,\dots,f_m$ including the constant function, and a small closed ball $B_r\subset\mathbb R^m$ with $\{g_t\}_{t\in B_r}\subset\mathcal O$. Then
> $$
> \bigl|\log F_n(g_t)-\log F_n(g_a)\bigr|\le\Bigl\|\sum_i(t_i-a_i)f_i\Bigr\|_\infty,\tag{5.6}
> $$
>
> and $F_n(g_t)\to\ell_{g_t}(C_g)$ uniformly on $B_r$.


## Proof

> [!note]- Proof (click to expand)
> $\ell_{g_t}(c_n)$ is the minimal $g_t$-length in the free class ([[lem-5-1|Lemma 5.1]]), and pointwise $e^{-\|\cdot\|_\infty}|v|_{g_a}\le|v|_{g_t}\le e^{\|\cdot\|_\infty}|v|_{g_a}$, which gives (5.6). Since $F_n(g)\to\ell_g(C_g)=A_g$, the family is uniformly bounded and equicontinuous; pointwise convergence [[step-5-4|(5.5)]] on the compact ball becomes uniform (Arzelà–Ascoli).


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 12, (5.6).
> - Rests on: [[lem-5-1|Lemma 5.1]], [[step-5-4|Weighted closed curves approximating C_g (5.4)–(5.5)]].
