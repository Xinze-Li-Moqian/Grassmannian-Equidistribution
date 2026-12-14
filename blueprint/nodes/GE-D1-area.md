---
id: GE-D1-area
kind: definition
status: audited
source: "§1 eq:liouville (overleaf/sections/01-introduction.tex:17) · overleaf/sections/01-introduction.tex:9-10 · paper/sections/01-introduction.tex:15-17"
package: geometry
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: false
lean_target: GrassmannianYangyang.area
lean_module: GrassmannianYangyang.Frozen.Geometry.Area
lean_fingerprint: n1:000000007acc4aa7:000000006a21289c
layer: paper
audited_by: milestone-20261214T0209Z-690435c4
---

# GE-D1-area: Riemannian area

## Statement

Use the finite Riemannian volume measure dA_g, defined by the metric density without a choice of orientation. A_g is its total mass.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

The exported finite measure is the unnormalized metric-density volume. Consumers use its total mass, restriction and coercion to a measure for integration. `TauCeti.riemannianVolume_restrict_source` gives its chart-local density, whose change of frame uses the absolute determinant.

Existing definition and its local context, proposed for reuse.

```lean
open MeasureTheory TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty
namespace GrassmannianEquidistribution
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
local notation "I" => 𝓘(ℝ, B)
namespace SmoothMetric
variable (g : SmoothMetric B M)
variable [FiniteDimensional ℝ B]
variable [CompactSpace M]
variable [MeasurableSpace M] [BorelSpace M]
def area : FiniteMeasure M :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  letI := g.continuous_metric
  ⟨riemannianVolume I M, inferInstance⟩
```

- Import `GrassmannianEquidistribution.SmoothMetric.area` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Borel.lean:68` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory
open scoped ContDiff Manifold
open GrassmannianYangyang
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M)
example : NNReal := (area g).mass
example (s : Set M) : Measure M := (area g : Measure M).restrict s
example (F : M → ℝ) : ℝ := ∫ x, F x ∂(area g : Measure M)
end
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_a7ed88c6ef20 | scope: statement | verdict: pass | campaign/reviews/geometry-statement-v1-batch1.md
