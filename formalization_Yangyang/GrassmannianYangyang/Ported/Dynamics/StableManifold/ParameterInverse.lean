-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/ParameterInverse.lean (last changed 7f9e95840, sha256 ab00276d41b0340d992779ae3b8728d6d8c23588872e44dfcb8d066ffdab1f27).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.Calculus.ImplicitContDiff
import Mathlib.Analysis.Calculus.FDeriv.Add

/-! # A local inverse with parameters, in the form of an identity of germs -/

@[expose] public section

open Filter
open scoped Topology ContDiff

namespace GrassmannianEquidistribution

variable {B E L : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup L] [NormedSpace ℝ L]
  [CompleteSpace B] [CompleteSpace E] [CompleteSpace L]

theorem parameter_inverse {K : B → L → E} {x : E}
    (ha : ContDiffAt ℝ 1 (Function.uncurry K) 0) (h0 : K 0 0 = x)
    {A : L ≃L[ℝ] E} (hd : HasFDerivAt (K 0) A.toContinuousLinearMap 0) :
    ∃ π : B × E → L, π (0,x) = 0 ∧ ContDiffAt ℝ 1 π (0,x) ∧
      ∀ᶠ v : (B × E) × L in 𝓝 ((0,x),0),
        K v.1.1 v.2 = v.1.2 ↔ π v.1 = v.2 := by
  let f := fun v : (B × E) × L ↦ K v.1.1 v.2 - v.1.2
  let u : (B × E) × L := ((0,x),0)
  have hf : ContDiffAt ℝ 1 f u :=
    (ha.comp (f := fun v : (B × E) × L ↦ (v.1.1,v.2)) u
      (contDiffAt_fst.fst.prodMk contDiffAt_snd)).sub contDiffAt_fst.snd
  have hi : (fderiv ℝ f u ∘L ContinuousLinearMap.inr ℝ (B × E) L).IsInvertible := by
    have hp : HasFDerivAt (fun y : L ↦ ((0,x),y))
        (ContinuousLinearMap.inr ℝ (B × E) L) 0 :=
      (hasFDerivAt_const ((0 : B),x) (0 : L)).prodMk (hasFDerivAt_id _)
    have hh : HasFDerivAt (fun y ↦ K 0 y - x)
        (fderiv ℝ f u ∘L ContinuousLinearMap.inr ℝ (B × E) L) 0 :=
      (hf.differentiableAt one_ne_zero).hasFDerivAt.comp (0 : L)
        (f := fun y : L ↦ ((0,x),y)) hp
    rw [hh.unique (hd.sub_const x)]
    exact ContinuousLinearMap.isInvertible_equiv
  refine ⟨hf.implicitFunction one_ne_zero hi,hf.implicitFunction_apply_self one_ne_zero hi,
    hf.contDiffAt_implicitFunction one_ne_zero hi,?_⟩
  filter_upwards [hf.eventually_apply_eq_iff_implicitFunction one_ne_zero hi] with v hv
  simpa only [f,u,h0,sub_self,sub_eq_zero] using hv

end GrassmannianEquidistribution
