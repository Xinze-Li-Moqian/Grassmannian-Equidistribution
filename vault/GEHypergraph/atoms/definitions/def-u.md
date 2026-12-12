---
id: 1b1556107e88
type: definition
rigor: stated
---

# Definition — Positive-frequency part of μ − m_g (2.6)–(2.7)

Positive-frequency part of μ − m_g.

## Statement

> [!definition] Positive-frequency part of μ − m_g (2.6)–(2.7)
> $$
> u=\sum_{k\ge1}a_k(x)e^{ik\theta}=\sum_{j\ge1}a_{2j}(x)e^{2ij\theta},\tag{2.6}
> $$
>
> $$
> F=1+2u.\tag{2.7}
> $$
>
> Both satisfy $Xu=0$, $XF=0$. Moreover $u_0=0$ and $u_1=a_1=0$.


## Proof

> [!note]- Proof (click to expand)
> Apply [[def-fourier|(2.4)]] to $\mu$ (modes $\mu_0=1$, $\mu_k=a_ke^{ik\theta}$). For $k\ge2$ the mode-$k$ equations of $Xu$ and $X\mu$ involve only positive modes, so they coincide and vanish. Mode $1$: $(Xu)_1=\eta_+u_0+\eta_-u_2=\eta_-\mu_2$, and from $X\mu=0$ at mode $1$, $\eta_-\mu_2=-\eta_+\mu_0=-\eta_+1=0$. Here constancy of the zeroth mode is essential. Mode $0$: $(Xu)_0=\eta_-u_1=0$ since $u_1=a_1=0$. Modes $\le-1$ of $Xu$ vanish because $u$ has no modes $\le0$. Hence $Xu=0$, and $XF=2Xu=0$. The same positive-frequency (Herglotz) construction is [[w8-sec23|Han, §2.3]].


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 4, (2.6)–(2.7).
> - Rests on: [[def-modes|Disintegration of an invariant measure (2.5)]], [[def-fourier|Vertical modes; X = η₊ + η₋ (2.4)]], [[w8-sec23|Positive-frequency part of an invariant measure (Han)]].
