module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Measure.Regular
public import Mathlib.Topology.ContinuousMap.CompactlySupported

@[expose] public noncomputable section

open MeasureTheory
open scoped CompactlySupported

namespace Grassmannian.Surfaces

universe u

/-- The space of geodesic currents for a fixed action on distinct, unordered pairs of
ideal boundary points. The two polynomial coefficients realize the quotient by
interchanging the endpoints, with the subspace topology. The first projection selects
the invariant positive Radon measures. The second gives the vague topology on measures,
to be restricted to this set, using all real compactly supported continuous tests. -/
def geodesicCurrents {Γ : Type u} [Group Γ] :
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    (Γ →* (E ≃ₜ E)) → Set (Measure E) × TopologicalSpace (Measure E) :=
  fun action ↦
    ( {μ | μ.Regular ∧ ∀ a : Γ, μ.map (action a) = μ},
      TopologicalSpace.induced (fun μ (f : _ →C_c ℝ) ↦ ∫ x, f x ∂μ) inferInstance )

end Grassmannian.Surfaces
