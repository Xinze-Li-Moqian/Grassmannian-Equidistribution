---
id: 787169f1cf49
type: theorem
rigor: stated
---

# Theorem 1.2 — Generic uniqueness on the conjugate-point side

Generic uniqueness on the conjugate-point side.

## Statement

> [!theorem] Theorem 1.2
> There is a residual subset of $\mathcal C$ such that for every $g$ in it, $m_g$ is the unique probability measure $\mu$ on $S_gM$ satisfying [[def-p|(1.4)]], i.e. $\mathcal P_g=\{m_g\}$. Consequently, for such $g$ every base-equidistributed sequence of closed geodesics satisfies (1.2).


## Proof

> [!note]- Proof (click to expand)
> $G_\delta$: for $n\ge1$ let $B_n=\{g:\exists\mu\in\mathcal P_g,\ d_w(\mu,m_g)\ge1/n\}$. Each $B_n$ is closed (step “$B_n$ closed”), so $\{g:\mathcal P_g=\{m_g\}\}=\bigcap_n(\mathrm{Met}^\infty(M)\setminus B_n)$ is a $G_\delta$.
>
> Residual in $\mathcal C$: its intersection with the open set $\mathcal C$ is a relative $G_\delta$, dense in $\mathcal C$ by [[prop-3-5|Proposition 3.5]], hence residual in $\mathcal C$.
>
> Consequence: let $\{\gamma_j\}$ be base-equidistributed and $\mu_N$ the cumulative symmetrized measures (3.4). Every weak subsequential limit lies in $\mathcal P_g$ (step “weak limits”), hence equals $m_g$. By compactness of $\mathrm{Prob}(Y)$ the whole sequence converges to $m_g$. Pushing forward under $S_gM\to G_1(M)$, $(x,v)\mapsto(x,[v])$ (which identifies $v$ and $-v$, so the symmetrization costs nothing) gives (1.2).


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 2; proved p. 7.
> - Rests on: [[def-nco|No-conjugate set, its complement and its interior (1.3)]], [[def-p|Invariant, reversal-symmetric probabilities with area projection (1.4)]], [[def-equidist|Cumulative equidistribution: base and Grassmannian (1.2)]], [[prop-3-5|Proposition 3.5]], [[step-bn-closed|Non-uniqueness at distance ≥ 1/n is a closed condition]], [[step-weak-limit|Base equidistribution gives the projection]], [[std-prokhorov|Compactness of Prob(Y)]], [[std-baire|Baire category]], [[def-cumul|Length-weighted average of orbital probabilities (3.4)]].
