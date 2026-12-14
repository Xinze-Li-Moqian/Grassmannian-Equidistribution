---
id: GE-D1-sphere
kind: definition
status: audited
source: "§1 sec:intro (overleaf/sections/01-introduction.tex:1) · overleaf/sections/01-introduction.tex:9-12 · paper/sections/01-introduction.tex:15-18"
package: geometry
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.UnitSphere
lean_module: GrassmannianYangyang.Frozen.Geometry.UnitSphere
lean_fingerprint: n1:0000000014f60fca:00000000b0c6afd2
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D1-sphere: Unit tangent bundle

## Statement

For each metric g take the subspace of the tangent bundle consisting of (x,v) with gₓ(v,v)=1, with its Borel σ-algebra.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.UnitSphere` in `GrassmannianYangyang.Frozen.Geometry.UnitSphere`. Reused by a transparent abbreviation. The actual unit tangent bundle of g.

- Import `GrassmannianEquidistribution.SmoothMetric.Sphere` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:37` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean:28` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.sphereMeasurable` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:32` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.sphereBorel` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:36` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open GrassmannianYangyang
universe u v
example {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) (z : UnitSphere g) : TangentBundle 𝓘(ℝ, B) M := z.val
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
