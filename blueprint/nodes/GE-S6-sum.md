---
id: GE-S6-sum
kind: step
status: accepted
source: "§6 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/06-conclusion.tex:25-29"
package: conclusion
statement_inputs: [GE-D1-flow, GE-D1-orbit, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S6-lower]
owner: unassigned
interface_version: 1
difficulty: routine
variant: source
ml: []
lean_target: GrassmannianYangyang.tendstoMarkedPeriodSum
lean_module: GrassmannianYangyang.Frozen.Paper.MarkedPeriodSum
lean_fingerprint: n1:00000000d68e722c
provider_target: GrassmannianYangyang.Provider.tendstoMarkedPeriodSum
provider_module: GrassmannianYangyang.Provider.Paper.MarkedPeriodSum
layer: paper
audited_by: 20261213T2340Z-9b63d6d6
---

# GE-S6-sum: Period sums diverge

## Statement

For every sequence of marked unit-speed orbits of a fixed compact metric the total period diverges. Use a positive uniform lower bound from absence of stationary points.

In particular ∑_{j=1}^n T_j≥n b_g→∞, with b_g independent of the sequence.

## Conventions

In the metric-space application N is the closed locus without conjugate points, C its complement and O its interior. Residual means having meagre complement relative to the indicated space.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Compare the partial sum of any fixed metric's marked periods with the linear function supplied by [GE-S6-lower](GE-S6-lower.md).

### Step 1: Every partial sum grows at least linearly with the index

Justification: Fix $g$ and a sequence $\gamma_j$ of marked orbits. Take $b_g>0$ from GE-S6-lower, so each real period $T_j$ satisfies $b_g\le T_j$. Summing the pointwise inequality over $\{0,\ldots,n-1\}$ gives $(n:\mathbb R)b_g\le \sum_{j<n}T_j$, with both sides zero at $n=0$. The bound is independent of the choice of sequence and uses all marked traversals.

### Step 2: The total period tends to infinity

Justification: The real coercion of $n$ tends to $+\infty$ along the natural numbers and multiplication by $b_g>0$ preserves that limit. By the pointwise comparison in Step 1, the partial sums tend to $+\infty$. The choice of $\operatorname{range}(n)$ matches the divergence premise of [GE-S6-average](GE-S6-average.md).

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.tendsto_sum_period` from `formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:63` at `836d63c`.
- Import `GrassmannianEquidistribution.tendsto_length_sum` from `formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:21` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.exists_flow_ne` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Reversal.lean:65` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.exists_flow_ne` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:113` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
- 2026-12-13 | reviewer: ctx_ddebb33b4bd6 | scope: acceptance | verdict: pass | campaign/reviews/conclusion-four-proofs-acceptance.md
