---
id: GE-S6-lower
kind: step
status: scaffold
source: "§6 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/06-conclusion.tex:27-29 · paper/sections/06-conclusion.tex:69-71"
package: conclusion
statement_inputs: [GE-D1-flow, GE-D1-orbit]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S6-lower: Positive lower bound on periods

## Statement

A fixed compact unit geodesic flow has a positive lower bound on all marked periods, since there are no stationary points.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. The source argument is located at paper/sections/06-conclusion.tex:69-71. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.UnitTangent.exists_flow_ne` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Reversal.lean:65` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.exists_flow_ne` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:113` at `836d63c`.
- Import `GrassmannianEquidistribution.tendsto_sum_period` from `formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:63` at `836d63c`.

## Open issues



## Review log
