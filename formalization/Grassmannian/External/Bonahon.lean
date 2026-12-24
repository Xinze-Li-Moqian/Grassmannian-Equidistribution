module

public import Grassmannian.Geometry.GeodesicCurrents.ClosedCurveCurrent

/-! Bonahon (1988), Proposition 2, in the Klein disk model of a closed
oriented hyperbolic surface. The hypothesis of a compact disk quotient
restricts this density input to the Fuchsian case. Lemma 5.15 of the manuscript
cites Bonahon's more general 1991 theorem for hyperbolic groups. The
orientation double cover supplies the required surface case in Lean. -/

@[expose] public noncomputable section

open MeasureTheory Set
open scoped CompactlySupported ComplexConjugate ENNReal NNReal Topology

namespace Grassmannian.Surfaces

universe u

/-- Weighted closed geodesic currents are vaguely dense in the geodesic
currents of a closed orientable hyperbolic surface. The Klein line model
records the foot of the line and the square of its unit direction. -/
theorem externalBonahon {Γ : Type u} [Group Γ] [Countable Γ] :
    let D := Metric.ball (0 : ℂ) 1
    let L := {l : ℂ × ℂ // ‖l.1‖ < 1 ∧ ‖l.2‖ = 1 ∧ l.2 * conj l.1 = -l.1}
    let onLine := fun (l : L) (z : D) ↦
      l.val.2 * conj (z.val - l.val.1) = z.val - l.val.1
    let area := fun (z w : ℂ) ↦ z.re * w.im - z.im * w.re
    let coshSq := fun (x y : D) ↦
      (1 - (x.val * conj y.val).re) ^ 2 / ((1 - ‖x.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2))
    ∀ (d : Γ →* (D ≃ₜ D)) (a : Γ →* (L ≃ₜ L)),
      (∀ (b : Γ) (x y : D), coshSq (d b x) (d b y) = coshSq x y) →
      (∀ (b : Γ) (x y z : D), 0 < area (y.val - x.val) (z.val - x.val) →
        0 < area ((d b y).val - (d b x).val) ((d b z).val - (d b x).val)) →
      (∀ (b : Γ) (x : D), d b x = x → b = 1) →
      (∀ K : Set D, IsCompact K → {b : Γ | (d b '' K ∩ K).Nonempty}.Finite) →
      (∀ (b : Γ) (l : L) (x : D), onLine (a b l) (d b x) ↔ onLine l x) →
      (∃ K : Set D, IsCompact K ∧ ∀ x : D, ∃ b : Γ, d b x ∈ K) →
      let C := {α : Measure L | α.Regular ∧ ∀ b : Γ, α.map (a b) = α}
      letI : TopologicalSpace (Measure L) := TopologicalSpace.induced
        (fun α : Measure L ↦ fun f : L →C_c ℝ ↦ ∫ l, f l ∂α) inferInstance
      let closedLeaf := fun l : L ↦ ∃ b : Γ, b ≠ 1 ∧ a b l = l
      let lifts := fun l : L ↦ range (fun b : Γ ↦ a b l)
      let leaf := fun l : L ↦ (Measure.count : Measure L).restrict (lifts l)
      ∀ α ∈ C, ∀ U ∈ 𝓝 α, ∃ (w : ℝ≥0) (l : L), 0 < w ∧ closedLeaf l ∧
        leaf l ∈ C ∧ (w : ℝ≥0∞) • leaf l ∈ U := by sorry

end Grassmannian.Surfaces
