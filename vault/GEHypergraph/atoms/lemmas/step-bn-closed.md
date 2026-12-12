---
id: ee371238660e
type: lemma
rigor: outline
---

# Lemma — Non-uniqueness at distance ≥ 1/n is a closed condition

Non-uniqueness at distance ≥ 1/n is a closed condition.

## Statement

> [!lemma] Non-uniqueness at distance ≥ 1/n is a closed condition
> $B_n=\{g\in\mathrm{Met}^\infty(M):\text{some }\mu\in\mathcal P_g\text{ satisfies }d_w(\mu,m_g)\ge1/n\}$ is closed.


## Proof

> [!note]- Proof (click to expand)
> Let $g_j\in B_n$, $g_j\to g$, with witnesses $\mu_j$. By compactness of $\mathrm{Prob}(Y)$ a subsequence converges weakly to some $\mu$; by [[step-2-1|(2.1)]], $\mu\in\mathcal P_g$; since $m_{g_j}\to m_g$ weakly and $d_w$ is continuous, $d_w(\mu,m_g)\ge1/n$. So $g\in B_n$.


## Notes

> [!note]- Notes (click to expand)
> - Said in the running text of the draft, not as a numbered statement; p. 7.
> - Rests on: [[def-p|Invariant, reversal-symmetric probabilities with area projection (1.4)]], [[def-y|Identifying all unit tangent bundles]], [[std-prokhorov|Compactness of Prob(Y)]], [[step-2-1|𝒫g is closed under limits of metrics (2.1)]].
