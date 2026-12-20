module

public import Optimization.Selector
public import Grassmannian.Paper.Theorem_1_1.WeightedAverages
import Mathlib.MeasureTheory.Measure.Prokhorov

/-!
# Cumulative updates and the energy inequality
All identities use the physical weights of the chosen observations. No
upper bound on them, common denominator or restriction to block endpoints
is needed.
-/

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace
open scoped Topology
namespace Grassmannian.Optimization.Greedy

variable {M U : Type*} [TopologicalSpace M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
local notation "P" => ProbabilityMeasure M
local notation "A" => C(M, ℝ)

variable (ν : U → ProbabilityMeasure M) (ℓ : U → ℝ) (h : ∀ u, 0 < ℓ u)

def total (s : ℕ → U) (n : ℕ) : ℝ :=
  ∑ j ∈ Finset.range (n+1), ℓ (s j)

include h in
theorem total_pos (s : ℕ → U) (n : ℕ) : 0 < total ℓ s n :=
  Finset.sum_pos (fun i _ ↦ h (s i)) ⟨n,Finset.mem_range.mpr (Nat.lt_succ_self n)⟩

theorem total_succ (s : ℕ → U) (n : ℕ) :
    total ℓ s (n+1) = total ℓ s n + ℓ (s (n+1)) :=
  Finset.sum_range_succ _ _

def law (s : ℕ → U) : ℕ → P :=
  cumulative (fun j ↦ h (s j)) (fun j ↦ ν (s j))

theorem eval_law (s : ℕ → U) (n : ℕ) (H : A) :
    evalLaw (law ν ℓ h s n) H =
      (∑ j ∈ Finset.range (n+1), ℓ (s j) * evalLaw (ν (s j)) H) / total ℓ s n :=
  integral_cumulative (fun j ↦ h (s j)) (fun j ↦ ν (s j)) H n

theorem eval_law_succ (s : ℕ → U) (n : ℕ) (H : A) :
    total ℓ s (n+1) * evalLaw (law ν ℓ h s (n+1)) H =
      total ℓ s n * evalLaw (law ν ℓ h s n) H +
      ℓ (s (n+1)) * evalLaw (ν (s (n+1))) H := by
  rw [eval_law, eval_law, mul_div_cancel₀ _ (total_pos ℓ h s (n+1)).ne',
    mul_div_cancel₀ _ (total_pos ℓ h s n).ne', Finset.sum_range_succ]

theorem construct [HasOuterApproxClosed M] (rule : ℝ → P → U) (u₀ : U) :
    ∃ s : ℕ → U, ∀ n, s (n+1) = rule (total ℓ s n)⁻¹ (law ν ℓ h s n) := by
  let step : (n : ℕ) → ((i : ℕ) → i < n → U) → U
    | 0, _ => u₀
    | n+1, f =>
      let t := fun i ↦ if hi : i < n+1 then f i hi else u₀
      rule (total ℓ t n)⁻¹ (law ν ℓ h t n)
  let s := fun n ↦ Nat.strongRecOn (motive := fun _ ↦ U) n step
  refine ⟨s, fun n ↦ ?_⟩
  let t := fun i ↦ if i < n+1 then s i else u₀
  have hp : s (n+1) = rule (total ℓ t n)⁻¹ (law ν ℓ h t n) :=
    Nat.strongRecOn_eq (motive := fun _ ↦ U) step (n+1)
  have he (j) (hj : j ∈ Finset.range (n+1)) : t j = s j := ite_eq_left (Finset.mem_range.mp hj)
  have hw : total ℓ t n = total ℓ s n :=
    Finset.sum_congr rfl (fun j hj ↦ congrArg ℓ (he j hj))
  have hm : law ν ℓ h t n = law ν ℓ h s n := by
    apply ProbabilityMeasure.toMeasure_injective
    apply ext_of_forall_integral_eq_of_IsFiniteMeasure
    intro H
    change evalLaw _ H.toContinuousMap = evalLaw _ H.toContinuousMap
    rw [eval_law, eval_law, hw]
    congr 1
    exact Finset.sum_congr rfl (fun j hj ↦ by rw [he j hj])
  rw [hp,hw,hm]

variable (a : ProbabilityMeasure M) (F : ℕ → C(M, ℝ))

theorem pair_succ (s : ℕ → U) (n : ℕ) (m : P) :
    total ℓ s (n+1) * pair a F m (law ν ℓ h s (n+1)) =
      total ℓ s n * pair a F m (law ν ℓ h s n) +
      ℓ (s (n+1)) * pair a F m (ν (s (n+1))) := by
  obtain ⟨H,hH⟩ := pair_test a F m
  rw [hH,hH,hH,mul_sub,eval_law_succ,total_succ]
  ring

theorem energy_step (s : ℕ → U) (n : ℕ) {ε : ℝ} (he : 0 < ε)
    (hb : score a F ν ℓ (total ℓ s n)⁻¹ (law ν ℓ h s n) (s (n+1)) < ε) :
    total ℓ s (n+1) * pair a F (law ν ℓ h s (n+1)) (law ν ℓ h s (n+1)) ≤
    total ℓ s n * pair a F (law ν ℓ h s n) (law ν ℓ h s n) + ℓ (s (n+1)) * ε := by
  let T := total ℓ s n
  let L := ℓ (s (n+1))
  let x := law ν ℓ h s n
  let y := law ν ℓ h s (n+1)
  let z := ν (s (n+1))
  let b := pair a F
  have ht : 0 < T := total_pos ℓ h s n
  have hl : 0 < L := h _
  have h1 : (T + L) * b y y = T * b y x + L * b y z :=
    (total_succ ℓ s n) ▸ pair_succ ν ℓ h a F s n y
  have h2 : (T + L) * b x y = T * b x x + L * b x z :=
    (total_succ ℓ s n) ▸ pair_succ ν ℓ h a F s n x
  have h3 : (T + L) * b z y = T * b z x + L * b z z :=
    (total_succ ℓ s n) ▸ pair_succ ν ℓ h a F s n z
  have h4 : T * (2 * b x z) + L * b z z < T * ε := by
    change 2 * b x z + L * T⁻¹ * b z z < ε at hb
    have hh := mul_lt_mul_of_pos_left hb ht
    rw [mul_add, ← mul_assoc T (L * T⁻¹), mul_left_comm T L, mul_inv_cancel₀ ht.ne', mul_one] at hh
    exact hh
  rw [total_succ]
  change (T+L) * b y y ≤ T * b x x + L * ε
  have hs : ∀ p q, b p q = b q p := pair_comm a F
  rw [h1, hs y x, hs y z]
  rw [hs z x] at h3
  apply le_of_mul_le_mul_left _ (add_pos ht hl)
  have hnn : 0 ≤ b x x := pair_nonneg a F x
  linarith only [mul_le_mul_of_nonneg_left h4.le hl.le,
    mul_nonneg (mul_nonneg ht.le hl.le) hnn,
    mul_nonneg (mul_self_nonneg L) he.le, congrArg (T * ·) h2, congrArg (L * ·) h3]

end Grassmannian.Optimization.Greedy

