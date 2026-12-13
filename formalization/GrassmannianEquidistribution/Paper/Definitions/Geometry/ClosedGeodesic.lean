module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.SmoothMetric

/-!
# A closed geodesic parametrized by arclength, as in `eq:grassmannian`

Its period ℓ counts all traversals. No embeddedness or orientability
hypothesis is imposed.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold

namespace GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  (g : SmoothMetric B M)

local notation "IB" => 𝓘(ℝ, B)

def IsClosedGeodesic (c : ℝ → M) (ℓ : ℝ) : Prop :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  0 < ℓ ∧ Function.Periodic c ℓ ∧ IsGeodesicCurveOn IB c univ ∧
    ∀ t, ‖curveVelocity IB c t‖ = 1

variable {g} {c : ℝ → M} {ℓ : ℝ}

def IsClosedGeodesic.lift (hc : g.IsClosedGeodesic c ℓ) (t : ℝ) : g.Sphere :=
  ⟨⟨c t, curveVelocity IB c t⟩, hc.2.2.2 t⟩

end GrassmannianEquidistribution.SmoothMetric
