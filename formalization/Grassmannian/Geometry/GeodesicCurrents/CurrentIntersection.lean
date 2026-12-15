module

public import Grassmannian.Geometry.GeodesicCurrents.GeodesicCurrent
public import Mathlib.MeasureTheory.Measure.Prod

@[expose] public noncomputable section

open MeasureTheory
open scoped ENNReal

namespace Grassmannian.Surfaces

universe u

/-- The ordered linked pairs and their intersection mass for a Borel transversal.
The determinant condition says that the second chord's ends lie on opposite sides
of the first chord. Both orders are included. The quotient mass is extended
nonnegative, so the finiteness proof can precede conversion to a real value. -/
def currentIntersection {Γ : Type u} [Group Γ] :
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    (action : Γ →* (E ≃ₜ E)) → Σ linked : Set (E × E),
      (D : {S : Set (E × E) // MeasurableSet S ∧ S ⊆ linked ∧
        ∀ e : E × E, e ∈ linked → ∃! z : E × E, z ∈ S ∧
          ∃ a : Γ, z = (action a e.1, action a e.2)}) →
      (α β : (geodesicCurrents action).1) → ℝ≥0∞ :=
  fun _action ↦
    let det : ℂ → ℂ → ℝ := fun z w ↦ z.re * w.im - z.im * w.re
    ⟨{x | ∃ a b c d : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ ‖c‖ = 1 ∧ ‖d‖ = 1 ∧
        (a + b, a * b) = x.1.val ∧ (c + d, c * d) = x.2.val ∧
        det (b - a) (c - a) * det (b - a) (d - a) < 0},
      fun D α β ↦ (α.val.prod β.val) D.val⟩

end Grassmannian.Surfaces
