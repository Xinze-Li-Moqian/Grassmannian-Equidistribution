---
id: GE-D1-normal
kind: definition
status: audited
source: "§1 eq:liouville (overleaf/sections/01-introduction.tex:17) · overleaf/sections/01-introduction.tex:17-23 · paper/sections/01-introduction.tex:21-27"
package: geometry
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.areaProbability
lean_module: GrassmannianYangyang.Frozen.Geometry.AreaProbability
lean_fingerprint: n1:0000000058e8e36e:0000000009c19fed
layer: paper
audited_by: milestone-20261214T0209Z-690435c4
---

# GE-D1-normal: Normalized area

## Statement

Divide dA_g by its finite strictly positive mass A_g.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen `GrassmannianYangyang.areaProbability` in `GrassmannianYangyang.Frozen.Geometry.AreaProbability`. Reused by a transparent abbreviation. Riemannian area divided by total area.

- Import `GrassmannianEquidistribution.SmoothMetric.areaProbability` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:86` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open GrassmannianYangyang
universe u v
example {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) (f : M → ℝ) : ℝ :=
  ∫ x, f x ∂(areaProbability g : Measure M)
end
```

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
