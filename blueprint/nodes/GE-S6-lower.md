---
id: GE-S6-lower
kind: step
status: statement-frozen
source: "§6 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/06-conclusion.tex:27-29"
package: conclusion
statement_inputs: [GE-D1-flow, GE-D1-orbit, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.existsUniformPeriodLowerBound
lean_module: GrassmannianYangyang.Frozen.Paper.UniformPeriodLowerBound
lean_fingerprint: n1:000000007b476250
---

# GE-S6-lower: Positive lower bound on periods

## Statement

A fixed compact unit geodesic flow has a positive lower bound on all marked periods, since there are no stationary points.

There exists b_g>0 independent of orbit and multiplicity with T≥b_g for every period T>0.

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

The source uses injectivity radius at paper 6:27–29. Alternative project proof. If periods tend to zero, compactness gives convergent initial vectors along a subsequence. Approximate each real time by an integral multiple of the corresponding period. Joint continuity makes the limit stationary, contradicting unit speed.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.UnitTangent.exists_flow_ne` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Reversal.lean:65` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.exists_flow_ne` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:113` at `836d63c`.
- Import `GrassmannianEquidistribution.tendsto_sum_period` from `formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:63` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
