module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric

@[expose] public noncomputable section

open Bundle TauCeti.Manifold
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- A unit-speed geodesic on the real line with the given positive period. -/
def IsClosedGeodesic
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) (c : ℝ → M) (ℓ : ℝ) : Prop :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  0 < ℓ ∧ Function.Periodic c ℓ ∧ IsGeodesicCurveOn 𝓘(ℝ, B) c Set.univ ∧
    ∀ t : ℝ, ‖curveVelocity 𝓘(ℝ, B) c t‖ = 1

end GrassmannianYangyang
