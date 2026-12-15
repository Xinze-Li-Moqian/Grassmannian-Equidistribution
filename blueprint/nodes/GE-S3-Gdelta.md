---
id: GE-S3-Gdelta
kind: step
status: audited
source: "§3 thm:rigidity (overleaf/sections/01-introduction.tex:97) · paper/sections/03-conjugate-points.tex:331-345"
package: density
statement_inputs: [GE-D1-admissible, GE-D1-liouville, GE-D2-radial, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S2-graph, GE-S2-cont, GE-S2-liouville, GE-D1-area, GE-D1-flow, GE-D1-normal]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.uniquenessGdelta
lean_module: GrassmannianYangyang.Frozen.Paper.UniquenessGdelta
provider_target: GrassmannianYangyang.Provider.uniquenessGdelta
provider_module: GrassmannianYangyang.Provider.Paper.UniquenessGdelta
layer: paper
lean_fingerprint: n1:0000000008f93e0b
audited_by: 20261215T0519Z-ddfa5701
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

Outline. Project the closed separation tests from the product with the probability space of the specified reference sphere, then identify which metrics avoid all tests.

### Step 1: Radial transport presents the same competitors on one sphere

Justification: Fix the supplied reference metric $r$ and put $K=\operatorname{Prob}(S_rM)$ with its weak topology. Let $R_{g,r}$ normalize a $g$-unit vector with respect to $r$. The radial maps in opposite directions are continuous inverses, and pushforward by them is inverse on probabilities. Consequently each $g$-competitor corresponds bijectively to a $\nu\in K$ with $(R_{r,g})_*\nu\in\mathcal P_g$. The graph of this fixed-space condition is the first conjunct of [GE-S2-graph](GE-S2-graph.md) at $r$. Its reference Liouville point $L(g)=(R_{g,r})_*m_g$ is continuous by the third conjunct of [GE-S2-cont](GE-S2-cont.md). The reference sphere is compact Hausdorff and metrizable, so its weak probability space is compact.

### Step 2: Each specified bad set is closed

Justification: In the product of smooth metrics with $K$, intersect the graph from Step 1 with the inverse image of the closed ray $[1/(n+1),\infty)$ by $(g,\nu)\mapsto d(\nu,L(g))$. This map is continuous by the two coordinate maps and the assumed continuity of the uncurried $d$. Projection to the metric factor is a closed map because $K$ is compact. By the radial inverse in Step 1, its image is exactly the frozen bad set at index $n$ in both directions.

### Step 3: The bad sets detect precisely failure of exact equality

Justification: By [GE-S2-liouville](GE-S2-liouville.md), $m_g\in\mathcal P_g$, so failure of equality is equivalent to the existence of $\mu\in\mathcal P_g$ distinct from $m_g$. Radial transport preserves distinctness. Nonnegativity and zero detection for $d$ imply strictly positive separation for this pair. Choose $n$ with $1/(n+1)$ strictly below the separation by the Archimedean property. Conversely, membership in any bad set implies positive separation and hence a measure distinct from $m_g$. This proves the requested union equality by extensionality. Its complement is the countable intersection of the open complements of the closed sets in Step 2, giving the requested $G_\delta$.

## Lean correspondence

Port the fixed reference-space argument of `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Surfaces.lean:35–45` and the closed projection in `formalization/GrassmannianEquidistribution/Topology/ClosedGraph.lean:23–47`. The provider constructs the explicit separation tests. It proves the two round trips for probabilities by applying `GrassmannianEquidistribution.probability_map_inverse` to the inverse radial homeomorphisms.

## Open issues
- [filled] The original library uses open neighborhoods of the diagonal and separates a Liouville-membership test. Here the given continuous separator supplies the exact thresholds, and the registered membership result supplies the reverse inclusion globally.

## Review log

- 2026-12-13 | reviewer: ctx_630f15fb4d26 | scope: statement | verdict: pass | campaign/reviews/density-statement-v1.md
- 2026-12-13 | reviewer: ctx_df98eff1c1fb | scope: expansion | verdict: pass | campaign/reviews/density-expansion-ports-v1.md
- 2026-12-13 | reviewer: ctx_5b05d362db7f | scope: acceptance | verdict: pass | campaign/reviews/density-acceptance-v1.md
