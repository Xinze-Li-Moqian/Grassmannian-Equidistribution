-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Continuation.lean (last changed 7f9e95840c, sha256 7afb5c610f132e83ef468c873ec0243e301132b28bf1d3ad24bceabf3ef749c3).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.Saddle
import TauCeti.Analysis.Calculus.ImplicitFunction.FixedPoint
import TauCeti.Analysis.Normed.Operator.Banach

/-! # Continuation of a saddle fixed point -/

@[expose] public section

open Filter Set
open scoped Topology ContDiff

namespace GrassmannianEquidistribution.Saddle

local notation "P" => ℝ × ℝ

variable {R : ℝ → (ℝ × ℝ) → ℝ × ℝ}

theorem continue_fixedPoint (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0)
    (h0 : R 0 0 = 0) (hd : DiagonalSaddle (R 0)) :
    ∃ c : ℝ → P, c 0 = 0 ∧ ContDiffAt ℝ 1 c 0 ∧
      ∀ᶠ v : ℝ × P in 𝓝 0, R v.1 v.2 = v.2 ↔ c v.1 = v.2 := by
  refine hR.exists_contDiffAt_and_eventually_apply_eq_iff one_ne_zero h0 ?_
  obtain ⟨a,b,_,ha,hb,h⟩ := hd
  let A := ContinuousLinearMap.id ℝ P -
    fderiv ℝ (Function.uncurry R) 0 ∘L ContinuousLinearMap.inr ℝ ℝ P
  have hD : HasFDerivAt (R 0)
      (fderiv ℝ (Function.uncurry R) 0 ∘L ContinuousLinearMap.inr ℝ ℝ P) 0 := by
    have h' : HasFDerivAt (ContinuousLinearMap.inr ℝ ℝ P)
        (ContinuousLinearMap.inr ℝ ℝ P) 0 := ContinuousLinearMap.hasFDerivAt _
    exact (hR.differentiableAt one_ne_zero).hasFDerivAt.comp (f := (ContinuousLinearMap.inr ℝ ℝ P)) (0 : P) h'
  have hi : Function.Injective A := by
    intro x y he
    have hh : (x-y) - fderiv ℝ (R 0) 0 (x-y) = 0 := by
      rw [hD.fderiv]
      change A (x-y) = 0
      rw [map_sub,he,sub_self]
    rw [h] at hh
    have heq := sub_eq_zero.mp hh
    have ha' : 1 - a ≠ 0 := sub_ne_zero.mpr (ne_of_gt ((le_abs_self _).trans_lt ha))
    have hb' : 1 - b ≠ 0 := by
      intro he'
      rw [← sub_eq_zero.mp he',abs_one] at hb
      exact lt_irrefl _ hb
    apply sub_eq_zero.mp
    apply Prod.ext
    · apply mul_left_cancel₀ ha'
      rw [Prod.fst_zero,mul_zero,sub_mul,one_mul]
      exact sub_eq_zero.mpr (congrArg Prod.fst heq)
    · apply mul_left_cancel₀ hb'
      rw [Prod.snd_zero,mul_zero,sub_mul,one_mul]
      exact sub_eq_zero.mpr (congrArg Prod.snd heq)
  exact ContinuousLinearMap.isInvertible_iff_bijective.mpr
    ⟨hi,(LinearMap.injective_iff_surjective (f := A.toLinearMap)).mp hi⟩

theorem isolated_fixedPoint (hR : ContDiffAt ℝ 1 (Function.uncurry R) 0)
    (h0 : ∀ᶠ s in 𝓝 0, R s 0 = 0) (hd : DiagonalSaddle (R 0)) :
    ∀ᶠ v : ℝ × P in 𝓝 0, R v.1 v.2 = v.2 → v.2 = 0 := by
  obtain ⟨c,_,_,hs⟩ := continue_fixedPoint hR h0.self_of_nhds hd
  have h : Tendsto (fun v : ℝ × P ↦ (v.1,(0 : P))) (𝓝 0) (𝓝 0) :=
    continuousAt_fst.tendsto.prodMk_nhds tendsto_const_nhds
  filter_upwards [hs,h.eventually hs,continuousAt_fst.eventually h0] with v hv hw ht hr
  exact (hv.mp hr).symm.trans (hw.mp ht)

end GrassmannianEquidistribution.Saddle
