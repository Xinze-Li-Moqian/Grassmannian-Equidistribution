module
public import Optimization.Play
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.GCongr

/-!
# A single sequence with small positive discrepancies at every prefix
-/
@[expose] public noncomputable section
open Filter Finset TopologicalSpace
open scoped Topology
namespace Grassmannian.Optimization.Drift
variable {U : Type*} {L : U → ℝ} {d w : ℕ → U → ℝ}

private theorem estimate {n D T e ε : ℝ}
    (hD : 1 ≤ D) (hs : D^4 ≤ n) (hT : n ≤ 2 * T * D)
    (he : (max 0 e)^2 ≤ n * D) (hε : 0 < ε) (h : 4 ≤ ε^2 * D) :
    D / 2 ≤ T ∧ e ≤ ε * T := by
  have hd : 0 < D := zero_lt_one.trans_le hD
  have hn : 0 < n := (pow_pos hd 4).trans_le hs
  constructor
  · have hp : D^2 ≤ D^4 := pow_le_pow_right₀ hD (by decide)
    apply le_of_mul_le_mul_right _ hd
    linarith
  have he' : (max 0 e * D)^2 ≤ n*D^3 :=
    calc
      _ = (max 0 e)^2 * D^2 := mul_pow _ _ _
      _ ≤ n * D * D^2 := mul_le_mul_of_nonneg_right he (sq_nonneg _)
      _ = _ := by ring
  have hq : 4 * D^3 ≤ ε^2 * n :=
    calc
      _ ≤ ε^2 * D * D^3 := mul_le_mul_of_nonneg_right h (by positivity)
      _ = ε^2 * D^4 := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hs (sq_nonneg _)
  have hr : max 0 e * D ≤ ε * (n / 2) := by
    refine le_of_sq_le_sq (he'.trans ?_) (by positivity)
    nlinarith only [mul_le_mul_of_nonneg_left hq hn.le]
  apply (le_max_right 0 e).trans
  apply le_of_mul_le_mul_right _ hd
  rw [mul_assoc]
  exact hr.trans (mul_le_mul_of_nonneg_left (by linarith) hε.le)

/-- All one-sided discrepancies are small compared with the weight
of the same prefix. Every individual denominator diverges. -/
theorem all_constraints (hw : ∀ i u, 0 < w i u) (hf : Feasible L d) :
    ∃ u : ℕ → U, Tendsto (fun n ↦ L (u n)) atTop atTop ∧
      ∀ i, Tendsto (fun n ↦ ∑ j ∈ range n, w i (u j)) atTop atTop ∧
        ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop,
          (∑ j ∈ range n, d i (u j)) ≤ ε * (∑ j ∈ range n, w i (u j)) := by
  obtain ⟨c⟩ := slow_clock hw hf
  obtain ⟨u,hu,hstep,hdebt⟩ := c.run
  refine ⟨u,tendsto_atTop_mono (fun n ↦ (hu n).le) (tendsto_natCast_atTop_atTop.comp c.grow),
    fun i ↦ ?_⟩
  let T := fun n ↦ ∑ j ∈ range n, w i (u j)
  let X := fun n ↦ ∑ j ∈ range n, d i (u j)
  let Y := fun n ↦ ∑ j ∈ range n, if i ≤ c.k j then d i (u j) else 0
  obtain ⟨N,hN⟩ := eventually_atTop.mp (c.grow.eventually (eventually_ge_atTop i))
  have hlow (n : ℕ) (hn : 2*N ≤ n) : (n : ℝ) ≤ 2 * T n * c.D n := by
    have hne : N ≤ n := by omega
    have hl : (∑ _j ∈ Ico N n, (1:ℝ)) ≤ ∑ j ∈ Ico N n, w i (u j) * c.D n := by
      refine sum_le_sum fun j hj ↦ ?_
      obtain ⟨h₁,h₂⟩ := mem_Ico.mp hj
      exact (hstep j i (hN j h₁)).trans (mul_le_mul_of_nonneg_left
        (c.bounds h₂.le) (hw i (u j)).le)
    have hs : Ico N n ⊆ range n := fun j hj ↦ mem_range.mpr (mem_Ico.mp hj).2
    have hd : 0 ≤ c.D n := zero_le_one.trans (c.pos n)
    have he := hl.trans (sum_le_sum_of_subset_of_nonneg hs
      (fun j _ _ ↦ mul_nonneg (hw i (u j)).le hd))
    rw [sum_const,nsmul_eq_mul,Nat.card_Ico,Nat.cast_sub hne,mul_one,←sum_mul] at he
    have hnr : (2 : ℝ) * N ≤ n := by exact_mod_cast hn
    dsimp only [T]
    linarith
  have hdiff (n : ℕ) (hn : N ≤ n) : X n - Y n = X N - Y N := by
    induction n,hn using Nat.le_induction with
    | base => rfl
    | succ n hge ih =>
      unfold X Y at *
      rw [sum_range_succ,sum_range_succ,ite_eq_left (hN n hge),add_sub_add_right_eq_sub,ih]
  have hsmall (ε : ℝ) (hε : 0 < ε) :
      ∀ᶠ n in atTop, c.D n / 2 ≤ T n ∧ Y n ≤ ε * T n := by
    filter_upwards [eventually_ge_atTop (2*N),c.slow,c.unbounded.eventually
        (eventually_ge_atTop (4 / ε^2))] with n hn hs hd
    apply estimate (c.pos n) hs (hlow n hn) (hdebt n i (hN n (by omega))) hε
    rw [mul_comm]
    exact (div_le_iff₀ (by positivity : 0 < ε^2)).mp hd
  have ht : Tendsto T atTop atTop := by
    refine tendsto_atTop.2 fun b ↦ ?_
    filter_upwards [hsmall 1 zero_lt_one,c.unbounded.eventually (eventually_ge_atTop (2*b))]
      with n hn hb
    linarith [hn.1]
  refine ⟨ht,fun ε hε ↦ ?_⟩
  filter_upwards [eventually_ge_atTop N,hsmall (ε/2) (half_pos hε),
    ht.eventually (eventually_ge_atTop ((X N - Y N)/(ε/2)))] with n hn hs he
  have hd := (div_le_iff₀ (half_pos hε)).mp he
  change X n ≤ ε * T n
  linarith only [hd,hs.2,hdiff n hn]

end Grassmannian.Optimization.Drift

