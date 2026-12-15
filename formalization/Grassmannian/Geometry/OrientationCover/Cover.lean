module

public import Grassmannian.Geometry.UnitTangentBundle.OrientationLift
public import Grassmannian.Geometry.OrientationCover.LiftedDirections
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.UnitTangentBundle.Surface

@[expose] public noncomputable section

open MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric
open scoped Grassmannian.OrientationLift

namespace Grassmannian.Surfaces

universe u v

/-- Prescribed orientation double cover data for a smooth metric `g`:
base covering projection `p`, base deck involution `τ`, pullback metric `ĝ = p* g`,
induced unit-sphere covering `Π`, sphere deck involution `τ_S`, and equal-weight
probability lift `μ ↦ μ̂`. Reuses `Grassmannian.OrientationLift`
and `Grassmannian.TwoSheeted.lift`. -/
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
  (Grassmannian.OrientationLift.projection B M,
    Grassmannian.OrientationLift.deck B M,
    ⟨Grassmannian.OrientationLift.metric g,
      Grassmannian.OrientationLift.sphereProjection g,
      Grassmannian.OrientationLift.sphereDeck g,
      fun (μ : ProbabilityMeasure (UnitSphere g)) ↦
        (Grassmannian.OrientationLift.sphereTwoSheeted g).lift μ⟩)

end Grassmannian.Surfaces
