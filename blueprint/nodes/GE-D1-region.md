---
id: GE-D1-region
kind: definition
status: audited
source: "§1 eq:regions (overleaf/sections/01-introduction.tex:67) · overleaf/sections/01-introduction.tex:66-73 · overleaf/sections/02-preliminaries.tex:64-73 · paper/sections/01-introduction.tex:131-140"
package: geometry
statement_inputs: [GE-D1-flow, GE-D1-base, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.NoConjugatePoints
lean_module: GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
lean_fingerprint: n1:0000000046e56692:000000008132fef0
layer: paper
audited_by: milestone-20261214T0209Z-690435c4
---

# GE-D1-region: No conjugate points and metric regions

## Statement

N consists of the metrics for which no complete unit-speed geodesic has conjugate points. C is its complement and O its interior in the smooth topology. All relative residual filters use the respective subspace topology.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-base](GE-D1-base.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.NoConjugatePoints` in `GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints`. Reused by a transparent abbreviation. Absence of conjugate times on every complete geodesic.

- Import `GrassmannianEquidistribution.SmoothMetric.noConjugatePoints` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:118` at `836d63c`.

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
    (g : SmoothMetric B M) : Prop :=
  g ∈ interior {h : SmoothMetric B M | NoConjugatePoints h}
example {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) : Prop := ¬NoConjugatePoints g
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
