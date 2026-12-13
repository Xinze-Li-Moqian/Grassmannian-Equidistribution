---
id: 0886d4bf2d3f
type: claim
references:
  - "[[ref-morse|Theorem 1.1]]"
---

# Claim — Continuity of the endpoints

## Statement

> [!claim] Continuity of the endpoints
> The ordered endpoints $(v_h^-,v_h^+)$ of the lifted $h$-geodesic through $v$ depend jointly continuously on $h$ and $v$ for $h\in\mathcal N$, using radial identification.

## Proof

> [!note]- Proof (click to expand)
> To prove this, take $h_j\to h$ smoothly and $v_j\to v$. The comparison constants are uniform. The Morse lemma [⁠[[ref-morse|11]], Theorem 1.1], applied to segments and then by exhaustion to rays, gives a common tracking bound for the forward rays and the hyperbolic rays from the same initial points to $v_{j,h_j}^+$. Along a subsequence on which these endpoints converge, the hyperbolic rays converge locally to the ray toward the limiting endpoint. The original rays converge on compact time intervals by the geodesic equation. The tracking bound passes to the limit, since points within bounded distance of a bounded segment have bounded parameters on either ray by uniform metric comparison and minimization. Thus the limiting endpoint is $v_h^+$. The backward rays give $v_h^-$.

## Notes

> [!note]- Notes (click to expand)
> Set off under an italic heading in Section 4.1. Not numbered in the paper.
