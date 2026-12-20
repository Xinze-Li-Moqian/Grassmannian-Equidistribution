module
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import Mathlib.Topology.Order.Compact
public import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finite menus for simultaneous weighted discrepancies
-/

@[expose] public noncomputable section
open Filter Finset TopologicalSpace
open scoped Topology
namespace Grassmannian.Optimization.Drift
variable {U : Type*}
def active (k : ℕ) := Finset.range (k+1)

@[simp] theorem mem_active {i k : ℕ} : i ∈ active k ↔ i ≤ k := by
  simp [active]

def simplex (k : ℕ) : Set (ℕ → ℝ) :=
  Set.Icc 0 1 ∩ {a | ∑ i ∈ active k, a i = 1}

/-- Any nonzero nonnegative combination of the first k+1 conditions
can be strictly beaten by a single observation well into the tail. -/
def Feasible (L : U → ℝ) (d : ℕ → U → ℝ) : Prop :=
  ∀ k, ∀ a ∈ simplex k, ∃ u, (k : ℝ) < L u ∧ ∑ i ∈ active k, a i * d i u < 0

theorem normalize (k : ℕ) (a : ℕ → ℝ) (ha : ∀ i, 0 ≤ a i) :
    ∃ b ∈ simplex k, ∀ x : ℕ → ℝ, (∑ i ∈ active k, b i * x i) < 0 →
      ∑ i ∈ active k, a i * x i ≤ 0 := by
  let S := ∑ i ∈ active k, a i
  have hS : 0 ≤ S := sum_nonneg fun i _ ↦ ha i
  rcases hS.eq_or_lt with h|h
  · have ha' := (sum_eq_zero_iff_of_nonneg (s := active k) (f := a)
      (fun i _ ↦ ha i)).mp h.symm
    refine ⟨fun i ↦ if i = 0 then 1 else 0, ?_, ?_⟩
    · exact ⟨⟨fun i ↦ by simp; split <;> simp, fun i ↦ by simp; split <;> simp⟩,by simp⟩
    · intro x _
      exact le_of_eq (sum_eq_zero (fun i hi ↦ by rw [ha' i hi, zero_mul]))
  let b := fun i ↦ if i ∈ active k then S⁻¹ * a i else 0
  have hb : b ∈ simplex k := by
    refine ⟨⟨?_,?_⟩,?_⟩
    · intro i
      exact ite_nonneg (mul_nonneg (inv_nonneg.mpr h.le) (ha i)) le_rfl
    · intro i
      change b i ≤ 1
      unfold b
      split
      · rename_i hi
        rw [inv_mul_le_iff₀ h, mul_one]
        exact single_le_sum (fun j _ ↦ ha j) hi
      · exact zero_le_one
    · change ∑ i ∈ active k, b i = 1
      rw [sum_congr (s₂ := active k) (g := fun i ↦ S⁻¹ * a i) rfl
        (fun i hi ↦ ite_eq_left hi),← Finset.mul_sum]
      exact inv_mul_cancel₀ h.ne'
  refine ⟨b,hb,fun x hx ↦ ?_⟩
  rw [sum_congr (s₂ := active k) (g := fun i ↦ S⁻¹ * (a i * x i)) rfl
      (fun i hi ↦ by simp only [b,ite_eq_left hi,mul_assoc]),← Finset.mul_sum] at hx
  exact nonpos_of_mul_nonpos_right hx.le (inv_pos.mpr h)

def Step (L : U → ℝ) (d w : ℕ → U → ℝ) (k : ℕ) (D : ℝ) : Prop :=
  ∀ a : ℕ → ℝ, (∀ i, 0 ≤ a i) → ∃ u, (k : ℝ) < L u ∧
    (∑ i ∈ active k, a i * d i u) ≤ 0 ∧ (∑ i ∈ active k, (d i u)^2) ≤ D ∧
    ∀ i ∈ active k, 1 ≤ w i u * D

/-- Compactness of the simplex gives one finite menu, hence a uniform
upper bound on the increments and a lower bound on all the weights. -/
theorem menu (L : U → ℝ) (d w : ℕ → U → ℝ) (hw : ∀ i u, 0 < w i u)
    (hf : Feasible L d) (k : ℕ) : ∃ D : ℝ, Step L d w k D := by
  let V (u : U) := {a : ℕ → ℝ | (k : ℝ) < L u ∧ (∑ i ∈ active k, a i * d i u) < 0}
  have ho (u : U) : IsOpen (V u) := (isOpen_const).inter
    (isOpen_lt (continuous_finsetSum _ fun i _ ↦
      (continuous_apply i).mul continuous_const) continuous_const)
  have hc : IsCompact (simplex k) := isCompact_Icc.inter_right
    (isClosed_eq (continuous_finsetSum _ fun i _ ↦ continuous_apply i) continuous_const)
  obtain ⟨E,hE⟩ := hc.elim_finite_subcover V ho (fun a ha ↦ Set.mem_iUnion.mpr (hf k a ha))
  let bound := fun u ↦ (∑ i ∈ active k, (d i u)^2) + ∑ i ∈ active k, (w i u)⁻¹
  obtain ⟨D,hD⟩ := (E.finite_toSet.image bound).bddAbove
  refine ⟨D,fun a ha ↦ ?_⟩
  obtain ⟨b,hb,he⟩ := normalize k a ha
  obtain ⟨u,hu,hk,hd⟩ := Set.mem_iUnion₂.mp (hE hb)
  have huD : bound u ≤ D := hD ⟨u,hu,rfl⟩
  have hw' (i : ℕ) (_ : i ∈ active k) : 0 ≤ (w i u)⁻¹ := inv_nonneg.mpr (hw i u).le
  refine ⟨u,hk,he (fun i ↦ d i u) hd,(le_add_of_nonneg_right (sum_nonneg hw')).trans huD,?_⟩
  intro i hi
  have hwi : (w i u)⁻¹ ≤ D := (single_le_sum hw' hi).trans
    ((le_add_of_nonneg_left (sum_nonneg fun j _ ↦ sq_nonneg (d j u))).trans huD)
  rw [mul_comm]
  exact (inv_le_iff_one_le_mul₀ (hw i u)).mp hwi

end Grassmannian.Optimization.Drift

