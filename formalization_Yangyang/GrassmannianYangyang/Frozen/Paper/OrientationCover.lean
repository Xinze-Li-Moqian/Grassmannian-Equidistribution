module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.OrientationLift
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_2.Directions
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere

@[expose] public noncomputable section

open MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang

universe u v

/-- Prescribed orientation double cover data for a smooth metric `g`:
base covering projection `p`, base deck involution `τ`, pullback metric `ĝ = p* g`,
induced unit-sphere covering `Π`, sphere deck involution `τ_S`, and equal-weight
probability lift `μ ↦ μ̂`. Reuses `GrassmannianEquidistribution.OrientationLift`
and `GrassmannianEquidistribution.TwoSheeted.lift`. -/
abbrev orientationCover
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) :
    C(TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M, M) ×
    C(TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M,
      TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) ×
    (Σ (ghat : SmoothMetric B (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)),
      C(UnitSphere ghat, UnitSphere g) ×
      C(UnitSphere ghat, UnitSphere ghat) ×
      ([CompactSpace M] → [T2Space M] →
        ProbabilityMeasure (UnitSphere g) → ProbabilityMeasure (UnitSphere ghat))) :=
  (GrassmannianEquidistribution.OrientationLift.projection B M,
    GrassmannianEquidistribution.OrientationLift.deck B M,
    ⟨GrassmannianEquidistribution.OrientationLift.metric g,
      GrassmannianEquidistribution.OrientationLift.sphereProjection g,
      GrassmannianEquidistribution.OrientationLift.sphereDeck g,
      fun (μ : ProbabilityMeasure (UnitSphere g)) ↦
        (GrassmannianEquidistribution.OrientationLift.sphereTwoSheeted g).lift μ⟩)

end GrassmannianYangyang
