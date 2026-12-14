-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Sequence.lean (last changed 7f9e95840, sha256 5a6feb32cbe185938d9dbef313ae13effd95726fbc23e48fe54c0a051c1ff7a9).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TauCeti.Analysis.Calculus.ContinuousMap.Local
import Mathlib.Topology.Instances.Nat

/-! # A linear operator on convergent sequences for a planar saddle

Read the value at the point at infinity as the limit. Given a boundary
value p and two sequences y and x, the stable coordinate is updated
forward using y. The unstable coordinate is corrected backwards with
factor 1/b. Substitution of y = F(x) imposes the whole recursion.
-/

public noncomputable section

open Set Filter
open scoped ContDiff Topology

namespace GrassmannianEquidistribution.Saddle

local notation "P" => ℝ × ℝ
local notation "K" => OnePoint ℕ
local notation "X" => C(K,P)

theorem converges (x : X) :
    Tendsto (fun n : ℕ ↦ x n) atTop (𝓝 (x OnePoint.infty)) := by
  have h := (OnePoint.continuous_iff_from_discrete x).mp x.continuous
  rwa [Nat.cofinite_eq_atTop] at h

theorem ext_nat {x y : X} (h : ∀ n : ℕ, x n = y n) : x = y :=
  DFunLike.coe_injective (OnePoint.denseRange_coe.equalizer x.continuous y.continuous (funext h))

theorem norm_le_of_nat {x : X} {r : ℝ} (hr : 0 ≤ r) (h : ∀ n : ℕ, ‖x n‖ ≤ r) :
    ‖x‖ ≤ r := by
  rw [ContinuousMap.norm_le _ hr, OnePoint.forall]
  exact ⟨le_of_tendsto (converges x).norm (Eventually.of_forall h),h⟩

/-- Linear insertion of the parameter into every term of a sequence. -/
def withParameter : (ℝ × X) →L[ℝ] C(K,ℝ × P) where
  toFun v := ⟨fun n ↦ (v.1,v.2 n),by fun_prop⟩
  map_add' a b := by ext n <;> rfl
  map_smul' r a := by ext n <;> rfl
  cont := ContinuousMap.continuous_of_continuous_uncurry _ (by
    change Continuous (fun p : (ℝ × X) × K ↦ (p.1.1,p.1.2 p.2))
    fun_prop)

theorem withParameter_apply (v : ℝ × X) (n : K) : withParameter v n = (v.1,v.2 n) := (rfl)

private def nextTerm (b p : ℝ) (y x : X) (n : ℕ) : P :=
  (Nat.casesOn n p (fun j ↦ (y j).1),
    (x n).2 + b⁻¹ * ((x (n+1 : ℕ)).2 - (y n).2))

private def step (b p : ℝ) (y x : X) : X :=
  OnePoint.continuousMapMkDiscrete (nextTerm b p y x)
    ((y OnePoint.infty).1, (x OnePoint.infty).2 +
      b⁻¹ * ((x OnePoint.infty).2 - (y OnePoint.infty).2)) (by
        rw [Nat.cofinite_eq_atTop, ← tendsto_add_atTop_iff_nat 1]
        have hx := (converges x).comp (tendsto_add_atTop_nat 1)
        have hy := (converges y).comp (tendsto_add_atTop_nat 1)
        exact (converges y).fst_nhds.prodMk_nhds (hx.snd_nhds.add
          (tendsto_const_nhds.mul ((hx.comp (tendsto_add_atTop_nat 1)).snd_nhds.sub hy.snd_nhds))))

private theorem step_apply (b p : ℝ) (y x : X) (n : ℕ) :
    step b p y x n = nextTerm b p y x n := (rfl)

private def updateLinear (b : ℝ) : (ℝ × X × X) →ₗ[ℝ] X where
  toFun v := step b v.1 v.2.1 v.2.2
  map_add' u v := by
    apply ext_nat
    intro n
    change step b _ _ _ n = step b _ _ _ n + step b _ _ _ n
    cases n <;> simp [step_apply,nextTerm,Prod.ext_iff] <;> ring
  map_smul' c v := by
    apply ext_nat
    intro n
    change step b _ _ _ n = c • step b _ _ _ n
    cases n <;> simp [step_apply,nextTerm,Prod.ext_iff] <;> ring

private theorem updateLinear_apply (b : ℝ) (v : ℝ × X × X) (n : ℕ) :
    updateLinear b v n = nextTerm b v.1 v.2.1 v.2.2 n := (rfl)

def update (b : ℝ) : (ℝ × X × X) →L[ℝ] X :=
  (updateLinear b).mkContinuous (1 + 2 * |b⁻¹|) (by
    intro v
    have hx (n : ℕ) : ‖v.2.2 n‖ ≤ ‖v‖ :=
      ((v.2.2).norm_coe_le_norm n).trans ((norm_snd_le _).trans (norm_snd_le _))
    have hy (n : ℕ) : ‖v.2.1 n‖ ≤ ‖v‖ :=
      ((v.2.1).norm_coe_le_norm n).trans ((norm_fst_le _).trans (norm_snd_le _))
    apply norm_le_of_nat (by positivity)
    intro n
    rw [updateLinear_apply,Prod.norm_def]
    refine max_le ?_ ?_
    · have h : ‖v‖ ≤ (1 + 2 * |b⁻¹|) * ‖v‖ := by
        nlinarith [mul_nonneg (abs_nonneg b⁻¹) (norm_nonneg v)]
      cases n with
      | zero => exact (norm_fst_le v).trans h
      | succ n => exact ((norm_fst_le _).trans (hy n)).trans h
    · apply (norm_add_le _ _).trans
      rw [norm_mul,Real.norm_eq_abs]
      have hu := (norm_sub_le (v.2.2 (n+1 : ℕ)).2 (v.2.1 n).2).trans
        (add_le_add ((norm_snd_le _).trans (hx (n+1))) ((norm_snd_le _).trans (hy n)))
      have hk := add_le_add ((norm_snd_le _).trans (hx n))
        (mul_le_mul_of_nonneg_left hu (norm_nonneg b⁻¹))
      simpa only [Real.norm_eq_abs,one_mul,add_mul,two_mul,mul_add] using hk)

theorem update_fst_zero (b p : ℝ) (y x : X) :
    (update b (p,y,x) (0 : ℕ)).1 = p := (rfl)

theorem update_fst_succ (b p : ℝ) (y x : X) (n : ℕ) :
    (update b (p,y,x) (n+1 : ℕ)).1 = (y n).1 := (rfl)

theorem update_snd (b p : ℝ) (y x : X) (n : ℕ) :
    (update b (p,y,x) n).2 = (x n).2 + b⁻¹ * ((x (n+1 : ℕ)).2 - (y n).2) := (rfl)

end GrassmannianEquidistribution.Saddle
