---
id: GE-S2-generator
kind: step
status: scaffold
source: "§2 lem:closed-graph (overleaf/sections/02-preliminaries.tex:23) · paper/sections/02-preliminaries.tex:14-24 · overleaf/sections/02-preliminaries.tex:141-144"
package: measures
statement_inputs: [GE-D1-flow, GE-D2-radial]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-generator: Infinitesimal invariance criterion

## Statement

For a finite measure on a compact unit bundle, vanishing on Xφ for every smooth φ is equivalent to flow invariance. Uniform convergence of the varying generators on each test passes this identity to weak limits.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. The source argument is located at overleaf/sections/02-preliminaries.tex:141-144. Expansion is pending.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.Surface.integral_flowDerivative_zero` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Generator.lean:72` at `836d63c`.
- Adapt `GrassmannianEquidistribution.continuous_metricSpray` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MetricDependence.lean:91` at `836d63c`.

## Open issues

- [doubt] The strict closed-graph route instead passes finite time maps to the limit. The full converse in this formulation remains separate.

## Review log
