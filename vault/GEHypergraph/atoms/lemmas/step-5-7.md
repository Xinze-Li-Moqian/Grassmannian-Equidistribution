---
id: ef18f8079283
type: lemma
rigor: stated
---

# Lemma — Q has a unique maximum at 0 (5.7)

Q has a unique maximum at 0.

## Statement

> [!lemma] Q has a unique maximum at 0 (5.7)
> $$
> S(t)=\int_Me^{\sum_it_if_i}dA_g,\qquad Q_n(t)=F_n(g_t)-S(t)-|t|^2.\tag{5.7}
> $$
>
> The uniform limit $Q(t)=\ell_{g_t}(C_g)-S(t)-|t|^2$ satisfies $Q\le-|t|^2$, $Q(0)=0$, so $0$ is its unique maximum; maximizers $t_n$ of $Q_n$ on $B_r$ tend to $0$ and are interior for large $n$.


## Proof

> [!note]- Proof (click to expand)
> By [[lem-4-2|(4.8)]] with $f=\sum t_if_i$, $\ell_{g_t}(C_g)\le S(t)$, so $Q(t)\le-|t|^2$; and $Q(0)=A_g-A_g=0$. Uniform convergence $Q_n\to Q$ forces maximizers of $Q_n$ to converge to the unique maximizer of $Q$.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 12, (5.7).
> - Rests on: [[lem-4-2|Lemma 4.2]], [[step-5-6|log F_n is uniformly Lipschitz in t (5.6)]].
