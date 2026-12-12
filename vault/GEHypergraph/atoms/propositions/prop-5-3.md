---
id: 2cefb6efc784
type: proposition
rigor: stated
---

# Proposition 5.3 — Approximation by orbital measures of nearby metrics

Approximation by orbital measures of nearby metrics.

## Statement

> [!proposition] Proposition 5.3
> For every $g\in\mathcal O$ there exist metrics $h_j\in\mathcal O$ and closed $h_j$-geodesics $\gamma_j$ with $h_j\to g$ smoothly and $\eta_{\gamma_j}\rightharpoonup m_g$.


## Proof

> [!note]- Proof (click to expand)
> Approximate the Liouville current by weighted single curves [[step-5-4|(5.4)]], turn the lengths into functions of a finite conformal parameter, and maximize $Q_n$ [[step-5-7|(5.7)]]: the critical-point equations [[step-5-8|(5.8)]] say that the orbital measures of the continued curves have the right base moments. A diagonal choice [[step-5-9|(5.9)]] gives $h_m\to g$ and $\nu_m$ with $\pi_*\nu_m\rightharpoonup dA_g$ and $C_{h_m}(\nu_m)\to C_g$.
>
> Let $\nu$ be any weak subsequential limit of $\nu_m$. It is $g$-invariant by [[step-2-1|(2.1)]], reversal-symmetric, and has base projection $dA_g$. By [[lem-4-1|Lemma 4.1]], $C_g(\nu)=\lim C_{h_m}(\nu_m)=C_g$. By [[prop-4-3|Proposition 4.3]], $\nu=L_g$. Every subsequential limit is the same, so $\nu_m\rightharpoonup L_g$; normalizing by total mass cancels the weights $w_{n(m)}$ and gives $\eta_{\gamma_m}\rightharpoonup m_g$.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 11–12.
> - Rests on: [[def-nco|No-conjugate set, its complement and its interior (1.3)]], [[def-orbit|Symmetrized orbital measure and probability (1.5)]], [[step-5-4|Weighted closed curves approximating C_g (5.4)–(5.5)]], [[step-5-6|log F_n is uniformly Lipschitz in t (5.6)]], [[step-5-7|Q has a unique maximum at 0 (5.7)]], [[step-5-8|Critical points give prescribed base moments (5.8)]], [[step-5-9|Metrics h_m → g with prescribed base projection (5.9)]], [[step-2-1|𝒫g is closed under limits of metrics (2.1)]], [[lem-4-1|Lemma 4.1]], [[prop-4-3|Proposition 4.3]].
