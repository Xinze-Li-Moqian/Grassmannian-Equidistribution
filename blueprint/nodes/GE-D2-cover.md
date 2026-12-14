---
id: GE-D2-cover
kind: definition
status: audited
source: "§2 lem:orientation-lift (overleaf/sections/02-preliminaries.tex:36) · overleaf/sections/02-preliminaries.tex:36-59 · paper/sections/02-preliminaries.tex:26-38"
package: measures
statement_inputs: [GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.orientationCover
lean_module: GrassmannianYangyang.Frozen.Paper.OrientationCover
layer: paper
lean_fingerprint: n1:000000000a7ace4a:0000000044ffb96a
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D2-cover: Prescribed orientation cover

## Statement

Use the connected orientation double cover for nonorientable M, its deck involution, the pullback metric and induced tangent projection Π.

For nonorientable M set ĝ=p* g, Π(x̂,v̂)=(p(x̂),dp v̂) and define the lift of μ by ∫F dμ̂=∫(½ ∑_{Πŵ=w} F(ŵ)) dμ(w) for every continuous F.

## Conventions

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.orientationCover` in `GrassmannianYangyang.Frozen.Paper.OrientationCover`. Transparent `abbrev` bundling the orientation double cover base projection `p`, base deck involution `τ`, pullback metric `ĝ = p* g`, induced unit-sphere covering `Π`, sphere deck involution `τ_S`, and equal-weight probability lift `μ ↦ μ̂`.

- Import `GrassmannianEquidistribution.OrientationLift.projection` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:27` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.deck` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:31` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.metric` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:79` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.sphereProjection` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:103` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.sphereDeck` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:108` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.sphereTwoSheeted` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean:39` at `836d63c`.
- Import `GrassmannianEquidistribution.TwoSheeted.lift` from `formalization/GrassmannianEquidistribution/MeasureTheory/Measure/TwoSheeted.lean:68` at `836d63c`.

```lean consumer-uses
noncomputable section
open MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift
open GrassmannianYangyang
universe u v

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

example (g : SmoothMetric B M) :
    C(TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M, M) :=
  (orientationCover g).1

example (g : SmoothMetric B M) :
    C(TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M,
      TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) :=
  (orientationCover g).2.1

example (g : SmoothMetric B M) :
    SmoothMetric B (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) :=
  (orientationCover g).2.2.1

example (g : SmoothMetric B M) :
    C(UnitSphere (orientationCover g).2.2.1, UnitSphere g) :=
  (orientationCover g).2.2.2.1

example (g : SmoothMetric B M) :
    C(UnitSphere (orientationCover g).2.2.1, UnitSphere (orientationCover g).2.2.1) :=
  (orientationCover g).2.2.2.2.1

example [CompactSpace M] [T2Space M] (g : SmoothMetric B M)
    (μ : ProbabilityMeasure (UnitSphere g)) :
    ProbabilityMeasure (UnitSphere (orientationCover g).2.2.1) :=
  (orientationCover g).2.2.2.2.2 μ

example [CompactSpace M] [T2Space M] (g : SmoothMetric B M)
    (μ : ProbabilityMeasure (UnitSphere g))
    (F : C(UnitSphere (orientationCover g).2.2.1, ℝ)) : ℝ :=
  ∫ z, F z ∂((orientationCover g).2.2.2.2.2 μ : Measure (UnitSphere (orientationCover g).2.2.1))

example [CompactSpace M] [T2Space M] (g : SmoothMetric B M)
    (μ : ProbabilityMeasure (UnitSphere g)) :
    ProbabilityMeasure (UnitSphere g) :=
  ((orientationCover g).2.2.2.2.2 μ).map (orientationCover g).2.2.2.1

end
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md
