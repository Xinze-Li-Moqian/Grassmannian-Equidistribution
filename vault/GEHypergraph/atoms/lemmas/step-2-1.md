---
id: 57fa2a1d43ef
type: lemma
rigor: stated
---

# Lemma — 𝒫g is closed under limits of metrics (2.1)

𝒫g is closed under limits of metrics.

## Statement

> [!lemma] 𝒫g is closed under limits of metrics (2.1)
> If $g_j\to g$ smoothly and $\mu_j\in\mathcal P_{g_j}$ converge weakly to $\mu$, then $\mu\in\mathcal P_g$.


## Proof

> [!note]- Proof (click to expand)
> Projection and reversal are fixed maps on $Y$, so $\pi_*\mu_j\to\pi_*\mu$ and $R_*\mu=\mu$; since $A_{g_j}^{-1}dA_{g_j}\to A_g^{-1}dA_g$, $\pi_*\mu=A_g^{-1}dA_g$. Invariance is $\int X_g\phi\,d\mu=0$ for $\phi\in C^\infty(Y)$; as $X_{g_j}\phi\to X_g\phi$ uniformly,
> $$
> \int_YX_{g_j}\phi\,d\mu_j=0\ \Longrightarrow\ \int_YX_g\phi\,d\mu=0.\tag{2.1}
> $$


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 3, (2.1).
> - Rests on: [[def-p|Invariant, reversal-symmetric probabilities with area projection (1.4)]], [[def-y|Identifying all unit tangent bundles]].
