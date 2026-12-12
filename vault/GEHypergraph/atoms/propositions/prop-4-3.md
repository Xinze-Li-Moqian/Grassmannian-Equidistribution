---
id: d82b8e776c6a
type: proposition
rigor: stated
---

# Proposition 4.3 — Sharp angular inequality and current rigidity

Sharp angular inequality and current rigidity.

## Statement

> [!proposition] Proposition 4.3
> Let $g$ have no conjugate points and $\nu$ be a finite invariant reversal-symmetric measure on $S_gM$ with $\pi_*\nu=dA_g$; write $d\nu=dA_g(x)\,d\nu_x(\theta)$ with $\nu_x$ probabilities. Then
> $$
> i\bigl(C_g(\nu),C_g(\nu)\bigr)\le\int_M\iint|\sin(\theta-\varphi)|\,d\nu_x(\theta)d\nu_x(\varphi)\,dA_g(x)\le\frac2\pi A_g.\tag{4.9}
> $$
>
> If $C_g(\nu)=C_g$, then $\nu=L_g$.


## Proof

> [!note]- Proof (click to expand)
> First inequality: combine [[step-4-10|(4.10)]] and [[step-4-11|(4.11)]] and divide by $s^2$.
>
> Second inequality: by [[step-4-13|(4.13)]] the inner integral is at most $2/\pi$ for every $x$.
>
> Rigidity: if $C_g(\nu)=C_g$, the left side of (4.9) equals $i(C_g,C_g)=\frac2\pi A_g$ by [[step-crofton|(4.4)]], so equality holds throughout. By (4.13) every $a_{2n}(x)$, $n\ge1$, vanishes for a.e. $x$; reversal symmetry kills the odd coefficients. Hence $\nu_x=d\theta/2\pi$ a.e., i.e. $\nu=L_g$.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 9–10.
> - Rests on: [[def-c-nu|From invariant measures to currents]], [[def-lg|Unnormalized Liouville measure and current; length of a current (4.2)]], [[step-4-10|P_s counts short crossing segments (4.10)]], [[step-4-11|Crossings bounded by a sine-weighted near-diagonal integral (4.11)]], [[step-4-13|The sine integral in Fourier coefficients (4.13)]], [[step-crofton|Local density of lines and the two Crofton formulas (4.3)–(4.4)]].
