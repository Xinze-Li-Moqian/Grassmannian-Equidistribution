module

public import Grassmannian.Geometry.GeodesicCurrents.LiouvilleCurrent
public import Grassmannian.Geometry.GeodesicCurrents.CurrentIntersection

@[expose] public noncomputable section

open Module
open scoped ContDiff ENNReal Manifold

namespace Grassmannian.Surfaces

universe u v w

/-- The real length of any geodesic current, using the ordered intersection
mass paired with the unnormalized Liouville current for the given metric. -/
def currentLength
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    {Γ : Type w} [Group Γ]
    (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p) :
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    (action : Γ →* (E ≃ₜ E)) →
    (D : {S : Set (E × E) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
      ∀ e : E × E, e ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ S ∧
        ∃ a : Γ, z = (action a e.1, action a e.2)}) →
    (α C : (geodesicCurrents action).1) →
    (_hC : liouvilleCurrent g p hp C.val) → ℝ :=
  fun action D α C _hC ↦ (Real.pi / 2) * ((currentIntersection action).2 D α C).toReal

end Grassmannian.Surfaces
