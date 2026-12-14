---
id: GE-S3-Gdelta
kind: step
status: statement-frozen
source: "§3 thm:rigidity (overleaf/sections/01-introduction.tex:97) · paper/sections/03-conjugate-points.tex:331-345"
package: density
statement_inputs: [GE-D1-admissible, GE-D1-liouville, GE-D2-radial, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S2-graph, GE-S2-cont, GE-S2-liouville]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.uniquenessGdelta
lean_module: GrassmannianYangyang.Frozen.Paper.UniquenessGdelta
lean_fingerprint: n1:0000000008f93e0b
---

# GE-S3-Gdelta: Singleton admissible locus is Gδ

## Statement

The exact singleton fibre condition is Gδ by compactness and closed graph. Use a closed membership condition and countably many tests excluding competitors at distance ≥1/n.

More precisely the bad sets admitting μ∈P_g at d_w-distance at least 1/n from m_g are closed for n≥1. Their union is the complement of uniqueness.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:332–345).

~~~tex
For each $n\ge1$ the set
\[
 B_n=\{g\in\Met^\infty(M):d_w(\mu,m_g)\ge1/n
                   \text{ for some }\mu\in\mathcal P_g\}
\]
is closed by compactness of $\Prob(Y)$, the closed graph property
in Section~\ref{sec:measures} and weak continuity of $m_g$.
Consequently
\[
 \{g:\mathcal P_g=\{m_g\}\}
   =\bigcap_{n\ge1}\bigl(\Met^\infty(M)\setminus B_n\bigr)
\]
is a $G_\delta$, dense in $\mathcal C$ by
Proposition~\ref{prop:density}.
~~~

Use [GE-S2-graph](GE-S2-graph.md), [GE-S2-cont](GE-S2-cont.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:331-345.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.uniqueness_metrics_isGδ` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Surfaces.lean:35` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_630f15fb4d26 | scope: statement | verdict: pass | campaign/reviews/density-statement-v1.md
