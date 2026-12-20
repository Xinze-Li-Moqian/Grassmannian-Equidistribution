module
public import Optimization.Ratios
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.GCongr

/-!
# Dominance of the largest exponent in a finite family
-/
@[expose] public noncomputable section
open Filter Finset TopologicalSpace
open scoped Topology
namespace Grassmannian.Optimization.Drift
variable {U : Type*} {L : U → ℝ} {d w : ℕ → U → ℝ}

/-- There is a uniform negative margin for every given positive
combination, and witnesses exist beyond every length cutoff. -/
def Margin (L : U → ℝ) (d : ℕ → U → ℝ) : Prop :=
  ∀ s : Finset ℕ, s.Nonempty → ∀ a : ℕ → ℝ, (∀ i ∈ s, 0 < a i) →
    ∃ b : ℝ, 0 < b ∧ ∀ T : ℝ, ∃ u, T < L u ∧ (∑ i ∈ s, a i * d i u) < -b

/-- Power weights need neither a common sign nor a bound on the exponents. -/
theorem powers_feasible (hL : ∀ u, 0 < L u) (q : ℕ → ℝ)
    (hb : ∀ i, ∃ b, ∀ u, d i u ≤ b) (hm : Margin L d) :
    Feasible L (fun i u ↦ L u ^ q i * d i u) := by
  choose B hB using hb
  intro k a ha
  have hpos (i : ℕ) : 0 ≤ a i := ha.1.1 i
  have h1 : ∑ i ∈ active k, a i = 1 := ha.2
  let s := (active k).filter (fun i ↦ 0 < a i)
  have hs : s.Nonempty := by
    obtain ⟨i,hi,hn⟩ := exists_ne_zero_of_sum_ne_zero (h1.trans_ne one_ne_zero)
    exact ⟨i,mem_filter.mpr ⟨hi,lt_of_le_of_ne (hpos i) (Ne.symm hn)⟩⟩
  have hp (i) (hi : i ∈ s) : 0 < a i := (mem_filter.mp hi).2
  obtain ⟨j,hj,hmax⟩ := exists_max_image s q hs
  let A := s.filter (fun i ↦ q i = q j)
  let C := s.filter (fun i ↦ ¬ q i = q j)
  have hA : A.Nonempty := ⟨j,mem_filter.mpr ⟨hj,rfl⟩⟩
  obtain ⟨b,hb,hw⟩ := hm A hA a (fun i hi ↦ hp i (mem_filter.mp hi).1)
  let F := fun i (x : ℝ) ↦ x ^ (q i - q j) * (a i * B i)
  have ht : Tendsto (fun x ↦ ∑ i ∈ C, F i x) atTop (𝓝 0) := by
    have h (i : ℕ) (hi : i ∈ C) : Tendsto (F i) atTop (𝓝 0) := by
      obtain ⟨hi,hne⟩ := mem_filter.mp hi
      have hl := lt_of_le_of_ne (hmax i hi) hne
      simpa [F,neg_sub] using (tendsto_rpow_neg_atTop (sub_pos.mpr hl)).mul_const (a i * B i)
    simpa using tendsto_finsetSum (a := fun _ ↦ (0:ℝ)) C h
  obtain ⟨T,hT⟩ := eventually_atTop.mp (ht.eventually (gt_mem_nhds hb))
  obtain ⟨u,hu,he⟩ := hw (max (k:ℝ) T)
  refine ⟨u,(le_max_left _ _).trans_lt hu,?_⟩
  let V := fun i ↦ a i * (L u ^ q i * d i u)
  have hsum : ∑ i ∈ s, V i = ∑ i ∈ active k, V i := by
    refine sum_subset (filter_subset _ _) (fun i hi hn ↦ ?_)
    have ha0 : a i = 0 := le_antisymm
      (le_of_not_gt (fun h ↦ hn (mem_filter.mpr ⟨hi,h⟩))) (hpos _)
    simp [V,ha0]
  have hq := Real.rpow_pos_of_pos (hL u) (q j)
  have htop : ∑ i ∈ A, V i < L u ^ q j * (-b) := by
    apply lt_of_eq_of_lt _ (mul_lt_mul_of_pos_left he hq)
    rw [mul_sum]
    exact sum_congr rfl fun i hi ↦ by
      dsimp only [V]
      rw [(mem_filter.mp hi).2]
      ring
  have hlow : ∑ i ∈ C, V i < L u ^ q j * b := by
    refine lt_of_le_of_lt ?_ (mul_lt_mul_of_pos_left
      (hT (L u) ((le_max_right _ _).trans hu.le)) hq)
    rw [mul_sum]
    refine sum_le_sum fun i hi ↦ ?_
    have heq : L u ^ q j * F i (L u) = a i * (L u ^ q i * B i) := by
      dsimp only [F]
      rw [←mul_assoc,← Real.rpow_add (hL u),add_sub_cancel]
      ring
    rw [heq]
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (hB i u)
      (Real.rpow_pos_of_pos (hL u) _).le) (hpos i)
  change ∑ i ∈ active k, V i < 0
  rw [←hsum,←sum_filter_add_sum_filter_not s (fun i ↦ q i = q j)]
  exact lt_of_lt_of_le (add_lt_add htop hlow) (by ring_nf; exact le_rfl)

end Grassmannian.Optimization.Drift

