---
id: GE-D1-flow
kind: definition
status: audited
source: "§1 sec:jacobi (overleaf/sections/02-preliminaries.tex:62) · overleaf/sections/01-introduction.tex:45-46 · overleaf/sections/02-preliminaries.tex:64-73 · paper/sections/01-introduction.tex:139-140"
package: geometry
statement_inputs: [GE-D1-sphere, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.geodesicFlow
lean_module: GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
lean_fingerprint: n1:0000000074594bc4:000000009eb26a48
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D1-flow: Geodesic flow

## Statement

Use the complete real geodesic flow of g restricted to unit vectors. At time t the point is the velocity lift of the unit-speed geodesic with the given initial data.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.geodesicFlow` in `GrassmannianYangyang.Frozen.Geometry.GeodesicFlow`. Reused by a transparent abbreviation. The complete unit-speed geodesic flow.

- Import `GrassmannianEquidistribution.SmoothMetric.flow` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:104` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.flow` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean:75` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.sprayFlow` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean:44` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open GrassmannianYangyang
universe u v
example {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (t : ℝ) : Continuous (geodesicFlow g t) :=
  (geodesicFlow g).continuous_toFun t
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
