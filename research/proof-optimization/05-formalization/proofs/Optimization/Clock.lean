module
public import Optimization.Menu
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.GCongr

/-!
# Activating tests slowly enough for every finite prefix
-/
@[expose] public noncomputable section
open Filter Finset TopologicalSpace
open scoped Topology
namespace Grassmannian.Optimization.Drift
variable {U : Type*} {L : U → ℝ} {d w : ℕ → U → ℝ}

structure Clock (L : U → ℝ) (d w : ℕ → U → ℝ) where
  k : ℕ → ℕ
  D : ℕ → ℝ
  levels : Monotone k
  bounds : Monotone D
  pos : ∀ n, 1 ≤ D n
  grow : Tendsto k atTop atTop
  unbounded : Tendsto D atTop atTop
  slow : ∀ᶠ n in atTop, D n ^ 4 ≤ (n : ℝ)
  step : ∀ n, Step L d w (k n) (D n)

theorem slow_clock (hw : ∀ i u, 0 < w i u) (hf : Feasible L d) :
    Nonempty (Clock L d w) := by
  choose B hB using menu L d w hw hf
  let D := fun k : ℕ ↦ (k:ℝ) + 1 + ∑ j ∈ active k, |B j|
  have hD (k : ℕ) : (k:ℝ)+1 ≤ D k :=
    le_add_of_nonneg_right (sum_nonneg fun j _ ↦ abs_nonneg (B j))
  have hm : Monotone D := by
    intro a b hab
    have hs : active a ⊆ active b :=
      fun i hi ↦ mem_active.mpr ((mem_active.mp hi).trans hab)
    exact add_le_add (add_le_add_left (Nat.cast_le.mpr hab) _)
      (sum_le_sum_of_subset_of_nonneg hs (fun j _ _ ↦ abs_nonneg (B j)))
  have hb (k : ℕ) : B k ≤ D k :=
    (le_abs_self _).trans ((single_le_sum (f := fun j ↦ |B j|) (fun j _ ↦ abs_nonneg _)
      (mem_active.mpr (le_refl k))).trans (le_add_of_nonneg_left (by positivity)))
  let k := fun n : ℕ ↦ Nat.findGreatest (fun i ↦ D i ^ 4 ≤ (n:ℝ)) n
  have hi : Monotone k :=
    fun _ _ h ↦ Nat.findGreatest_mono (fun _ hy ↦ hy.trans (Nat.cast_le.mpr h)) h
  have ht : Tendsto k atTop atTop := by
    refine tendsto_atTop.2 (fun j ↦ ?_)
    filter_upwards [eventually_ge_atTop j,tendsto_natCast_atTop_atTop.eventually
      (eventually_ge_atTop (D j ^ 4))] with n hn hnj
    exact Nat.le_findGreatest hn hnj
  refine ⟨k,D ∘ k,hi,hm.comp hi,fun n ↦
    (le_add_of_nonneg_left (Nat.cast_nonneg (k n))).trans (hD _),ht,?_,?_,?_⟩
  · exact (tendsto_atTop_mono (f := fun j : ℕ ↦ (j:ℝ))
      (fun j ↦ (le_add_of_nonneg_right zero_le_one).trans (hD j))
      tendsto_natCast_atTop_atTop).comp ht
  · filter_upwards [tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop
      (D 0 ^ 4))] with n hn
    exact Nat.findGreatest_spec (P := fun i ↦ D i ^ 4 ≤ (n:ℝ)) (Nat.zero_le n) hn
  · intro n a ha
    obtain ⟨u,hU,hs,hd,hW⟩ := hB (k n) a ha
    exact ⟨u,hU,hs,hd.trans (hb _),fun i hi ↦ (hW i hi).trans
      (mul_le_mul_of_nonneg_left (hb _) (hw i u).le)⟩

private theorem update_one (x d : ℝ) :
    max 0 (x+d) ^ 2 ≤ (max 0 x ^ 2 + 2 * (max 0 x * d)) + d^2 := by
  by_cases hx : 0 ≤ x
  · rw [max_eq_right hx]
    by_cases hy : 0 ≤ x + d
    · rw [max_eq_right hy]
      exact le_of_eq (by ring)
    · rw [max_eq_left (le_of_not_ge hy)]
      nlinarith [sq_nonneg (x+d)]
  · rw [max_eq_left (le_of_not_ge hx)]
    by_cases hy : 0 ≤ x + d
    · rw [max_eq_right hy]
      nlinarith
    · rw [max_eq_left (le_of_not_ge hy)]
      nlinarith [sq_nonneg d]

def energy (k : ℕ) (a : ℕ → ℝ) := ∑ i ∈ active k, (max 0 (a i))^2

theorem update (a e : ℕ → ℝ) (k : ℕ) (C : ℝ)
    (hn : ∑ i ∈ active k, max 0 (a i) * e i ≤ 0)
    (hd : ∑ i ∈ active k, (e i)^2 ≤ C) :
    energy k (a + e) ≤ energy k a + C := by
  have h := sum_le_sum (s := active k) (fun i _ ↦ update_one (a i) (e i))
  rw [sum_add_distrib,sum_add_distrib,←Finset.mul_sum] at h
  unfold energy
  simp only [Pi.add_apply]
  linarith

end Grassmannian.Optimization.Drift

