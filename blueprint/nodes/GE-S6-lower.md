---
id: GE-S6-lower
kind: step
status: audited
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
provider_target: GrassmannianYangyang.Provider.existsUniformPeriodLowerBound
provider_module: GrassmannianYangyang.Provider.Paper.UniformPeriodLowerBound
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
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

Outline. Use compactness of the unit bundle and the absence of stationary unit geodesics to get a uniform lower bound on all positive periods. This is the project route for the bound used at paper/sections/06-conclusion.tex:27–29.

### Step 1: The compact unit-speed flow has no stationary point

Justification: For a fixed compact smooth metric $g$, the unit tangent bundle is compact Hausdorff. Its flow is jointly continuous. For any initial unit vector $z$, the base geodesic has velocity $z$ at time zero. If the flow fixed $z$ for all times, its projected geodesic would be constant and have zero initial velocity, contrary to the unit norm. The strict library's unit-geodesic movement lemma supplies an actual time that moves each $z$.

### Step 2: One positive bound applies to every marked return time

Justification: Apply Tau Ceti's compact-flow period bound to the entire unit tangent bundle and the pointwise movement in Step 1. It gives one constant $b_g>0$ below the period of every closed orbit with its marked period. To see why such a bound is uniform, at each $z$ choose a time that moves $z$ and use joint continuity and Hausdorffness to get a product of a time interval and a neighborhood of $z$ on which all times move all points. If a nearby point had a positive period shorter than that interval's length, an integer multiple would fall in the interval and would fix that point. Compactness gives finitely many neighborhoods and a positive minimum of their period bounds. Represent each marked trajectory by its closed orbit using its full marked period, which is preserved by this passage. The bound therefore applies including iterates.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.UnitTangent.exists_flow_ne` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Reversal.lean:65` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.exists_flow_ne` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:113` at `836d63c`.
- Import `GrassmannianEquidistribution.tendsto_sum_period` from `formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:63` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
- 2026-12-13 | reviewer: ctx_ddebb33b4bd6 | scope: acceptance | verdict: pass | campaign/reviews/conclusion-four-proofs-acceptance.md
