---
id: GE-S6-sum
kind: step
status: statement-frozen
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

Outline. Reference argument (paper/sections/06-conclusion.tex:27–29).

~~~tex
Fix one of these metrics. The sum of the lengths tends to infinity
since a nonconstant closed geodesic of a fixed compact metric has
a positive length lower bound given by the injectivity radius.
~~~

Use [GE-S6-lower](GE-S6-lower.md) for this implication. The detailed argument is located at paper/sections/06-conclusion.tex:25-29.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.tendsto_sum_period` from `formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:63` at `836d63c`.
- Import `GrassmannianEquidistribution.tendsto_length_sum` from `formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:21` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.exists_flow_ne` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Reversal.lean:65` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.exists_flow_ne` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:113` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
