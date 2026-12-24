module

public import Grassmannian.Analysis.Calculus.CriticalSelection.Secant

/-! Appendix A. A continuous selection of critical values with a positive
endpoint increment has a prescribed representation with nonnegative time
derivative. The prescription is a predicate with a witness at every interior time. -/

@[expose] public section

open Set
open scoped ContDiff

namespace Grassmannian.CriticalSelection

variable {ι : Type*} [Countable ι] (d : ι → ℕ)

/-- A permitted critical representation at time `t`. -/
def CriticalRepresentation (U : ∀ i, Set (ℝ × (Fin (d i) → ℝ))) (G : ∀ i, ℝ × (Fin (d i) → ℝ) → ℝ)
    (w : ℝ → ℝ) (t : ℝ) (i : ι) (x : (Fin (d i) → ℝ)) : Prop :=
  (t, x) ∈ U i ∧ G i (t, x) = w t ∧
    ∀ v : (Fin (d i) → ℝ), fderiv ℝ (G i) (t, x) (0, v) = 0

/-- The selection principle of Appendix A, allowing variable spatial dimensions
and arbitrary nonempty sets of prescribed representations. -/
theorem exists_prescribed_nonnegative_derivative
    {a b : ℝ} (hab : a < b) {w : ℝ → ℝ} (hw : ContinuousOn w (Icc a b))
    (hinc : w a < w b) {U : ∀ i, Set (ℝ × (Fin (d i) → ℝ))} (hU : ∀ i, IsOpen (U i))
    {G : ∀ i, ℝ × (Fin (d i) → ℝ) → ℝ} (hG : ∀ i, ContDiffOn ℝ ∞ (G i) (U i))
    (prescribed : ℝ → (i : ι) → (Fin (d i) → ℝ) → Prop)
    (hprescribed : ∀ t ∈ Ioo a b, ∃ i x,
      prescribed t i x ∧ CriticalRepresentation d U G w t i x) :
    ∃ t ∈ Ioo a b, ∃ i x, prescribed t i x ∧ CriticalRepresentation d U G w t i x ∧
      0 ≤ fderiv ℝ (G i) (t, x) (1, 0) := by
  by_contra hnone
  apply hinc.not_ge
  apply endpoint_le_of_descending (τ := fun i ↦ ContinuousLinearMap.fst ℝ ℝ ((Fin (d i) → ℝ)))
    (A := G) hab hw
  intro t ht
  obtain ⟨i, x, hp, hrep⟩ := hprescribed t ht
  obtain ⟨hx, he, hcrit⟩ := hrep
  let L := fderiv ℝ (G i) (t, x)
  refine ⟨i, (t, x), (hG i).contDiffAt ((hU i).mem_nhds hx), rfl, he,
    L (1, 0), lt_of_not_ge (fun hn ↦ hnone ⟨t, ht, i, x, hp, ⟨hx, he, hcrit⟩, hn⟩), ?_⟩
  intro v
  have hv : v = v.1 • ((1 : ℝ), (0 : Fin (d i) → ℝ)) + (0, v.2) := by
    ext <;> simp
  change L v = L (1, 0) * v.1
  calc
    L v = L (v.1 • ((1 : ℝ), (0 : Fin (d i) → ℝ)) + (0, v.2)) := congrArg L hv
    _ = L (1, 0) * v.1 := by
      rw [map_add, map_smul, show L (0, v.2) = 0 from hcrit v.2, add_zero]
      exact mul_comm _ _

end Grassmannian.CriticalSelection
