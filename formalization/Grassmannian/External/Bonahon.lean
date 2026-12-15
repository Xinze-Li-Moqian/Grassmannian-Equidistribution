module

public import Grassmannian.Geometry.GeodesicCurrents.ClosedCurveCurrent
public import Grassmannian.Geometry.GeodesicCurrents.CurrentIntersection
public import Mathlib.Analysis.Convex.Hull

@[expose] public noncomputable section

open MeasureTheory Set
open scoped CompactlySupported ComplexConjugate ENNReal NNReal Topology

namespace Grassmannian.Surfaces

universe u

/-- Bonahon, *Ends of hyperbolic 3–manifolds*, IV, Propositions 4.4 and 4.5
(Irmer–Przytycki–Tapie translation, pp. 5, 7–8). The lifted transversal
records the Klein foot and the square of a unit tangent direction. A base
fundamental set counts each crossing with its two lines in order. -/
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
      let o : D := ⟨0, Metric.mem_ball_self zero_lt_one⟩
      let Λ := Metric.sphere (0 : ℂ) 1 ∩ closure (range (fun b : Γ ↦ (d b o).val))
      let core := {x : D | x.val ∈ closure (convexHull ℝ Λ)}
      (interior core).Nonempty →
      (∃ K : Set D, IsCompact K ∧ K ⊆ core ∧ ∀ x ∈ core, ∃ b : Γ, d b x ∈ K) →
      let C := {α : Measure L | α.Regular ∧ (∀ b : Γ, α.map (a b) = α) ∧
        ∀ᵐ l ∂α, ∀ x : D, onLine l x → x ∈ core}
      letI : TopologicalSpace (Measure L) := TopologicalSpace.induced
        (fun α : Measure L ↦ fun f : L →C_c ℝ ↦ ∫ l, f l ∂α) inferInstance
      let closedLeaf := fun l : L ↦ ∃ b : Γ, b ≠ 1 ∧ a b l = l
      let lifts := fun l : L ↦ range (fun b : Γ ↦ a b l)
      let leaf := fun l : L ↦ (Measure.count : Measure L).restrict (lifts l)
      (∀ α ∈ C, ∀ U ∈ 𝓝 α, ∃ (w : ℝ≥0) (l : L), 0 < w ∧ closedLeaf l ∧
        leaf l ∈ C ∧ (w : ℝ≥0∞) • leaf l ∈ U) ∧
      ∀ W : Set D, MeasurableSet W → (∀ x : D, ∃! y : D, y ∈ W ∧ ∃ b : Γ, y = d b x) →
        let X := {q : L × L | q.1 ≠ q.2 ∧ ∃ x ∈ W, onLine q.1 x ∧ onLine q.2 x}
        let i := fun α β : Measure L ↦ (α.prod β) X
        (∀ α ∈ C, ∀ β ∈ C, i α β ≠ ⊤ ∧ i α β = i β α) ∧
        ContinuousOn (fun q : Measure L × Measure L ↦ i q.1 q.2) (C ×ˢ C) ∧
        (∀ α ∈ C, ∀ β ∈ C, ∀ γ ∈ C, ∀ r : ℝ≥0,
          i (α + β) γ = i α γ + i β γ ∧ i γ (α + β) = i γ α + i γ β ∧
          i ((r : ℝ≥0∞) • α) γ = (r : ℝ≥0∞) * i α γ ∧
          i γ ((r : ℝ≥0∞) • α) = (r : ℝ≥0∞) * i γ α) ∧
        ∀ l k : L, closedLeaf l → closedLeaf k →
          i (leaf l) (leaf k) = Measure.count (X ∩ (lifts l ×ˢ lifts k)) := by sorry

end Grassmannian.Surfaces
