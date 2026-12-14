-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/FlowBoxDerivative.lean (last changed 7f9e95840, sha256 7d90842eaf72324dcf35881b8969953d1ea46d7396cb5fb8b584ab464b0dfd3f).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
public import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul

/-! # The inverse function theorem on the time and section parameters -/

@[expose] public noncomputable section

open Set Filter
open scoped ContDiff Topology

namespace GrassmannianEquidistribution

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem flowBox_derivative (L : (ℝ × B) ≃L[ℝ] E) {K : ℝ × B → E}
    (hd : DifferentiableAt ℝ K 0)
    (ht : HasDerivAt (fun t ↦ K (t,0)) (L (1,0)) (0 : ℝ))
    (hs : ∀ᶠ y in 𝓝 (0 : B), K (0,y) = K 0 + L (0,y)) :
    HasFDerivAt K (L : (ℝ × B) →L[ℝ] E) 0 := by
  have hv (v : ℝ × B) : HasDerivAt (fun t : ℝ ↦ K (t • v)) (fderiv ℝ K 0 v) 0 := by
    have hh : HasDerivAt (fun t : ℝ ↦ t • v) v 0 := by
      simpa using (hasDerivAt_id' (0 : ℝ)).smul_const v
    exact hd.hasFDerivAt.comp_hasDerivAt_of_eq _ hh (by simp)
  have htime : fderiv ℝ K 0 (1,0) = L (1,0) := by
    have h : HasDerivAt (fun t ↦ K (t,0)) (fderiv ℝ K 0 (1,0)) (0 : ℝ) := by
      simpa [Prod.smul_mk] using hv (1,0)
    exact h.unique ht
  have hsect (y : B) : fderiv ℝ K 0 (0,y) = L (0,y) := by
    apply (hv (0,y)).unique
    have hh : HasDerivAt (fun t : ℝ ↦ K 0 + t • L (0,y)) (L (0,y)) 0 := by
      simpa using ((hasDerivAt_id' (0 : ℝ)).smul_const (L (0,y))).const_add (K 0)
    have hm : Tendsto (fun t : ℝ ↦ t • y) (𝓝 0) (𝓝 0) := by
      simpa using (show Continuous (fun t : ℝ ↦ t • y) by fun_prop).tendsto 0
    apply hh.congr_of_eventuallyEq
    filter_upwards [hm.eventually hs] with t h
    simpa only [← map_smul,Prod.smul_mk,smul_zero] using h
  have heq : fderiv ℝ K 0 = L.toContinuousLinearMap := by
    apply ContinuousLinearMap.ext
    rintro ⟨t,y⟩
    have h : (t,y) = t • ((1,0) : ℝ × B) + (0,y) := by simp [Prod.smul_mk]
    change fderiv ℝ K 0 (t,y) = L (t,y)
    rw [h,map_add,map_add,map_smul,map_smul,htime,hsect]
  exact heq ▸ hd.hasFDerivAt

variable [CompleteSpace B] [CompleteSpace E]

theorem analytic_flowBox_inverse (L : (ℝ × B) ≃L[ℝ] E)
    {x : E} {F : ℝ × E → E} (hf : AnalyticAt ℝ F (0,x))
    (ht : HasDerivAt (fun t ↦ F (t,x)) (L (1,0)) (0 : ℝ))
    (h0 : ∀ᶠ y in 𝓝 x, F (0,y) = y) :
    ∃ b : OpenPartialHomeomorph (ℝ × B) E, 0 ∈ b.source ∧ b 0 = x ∧
      (∀ z, b z = F (z.1,x + L (0,z.2))) ∧ AnalyticAt ℝ b.symm x := by
  let K : ℝ × B → E := fun z ↦ F (z.1,x + L (0,z.2))
  have hx : F (0,x) = x := h0.self_of_nhds
  have hk : K 0 = x := by
    change F (0,x + L 0) = x
    rw [map_zero,add_zero,hx]
  have ha : AnalyticAt ℝ K 0 := by
    refine hf.comp_of_eq (analyticAt_fst.prod
      (analyticAt_const.add (L.toContinuousLinearMap.analyticAt _ |>.comp
        (analyticAt_const.prod analyticAt_snd)))) ?_
    change ((0 : ℝ),x + L 0) = (0,x)
    rw [map_zero,add_zero]
  have hkt : HasDerivAt (fun t ↦ K (t,0)) (L (1,0)) (0 : ℝ) := by
    change HasDerivAt (fun t ↦ F (t,x + L 0)) _ _
    simpa using ht
  have hks : ∀ᶠ y in 𝓝 (0 : B), K (0,y) = K 0 + L (0,y) := by
    have h : Tendsto (fun y : B ↦ x + L (0,y)) (𝓝 0) (𝓝 x) := by
      have hc : Continuous (fun y : B ↦ x + L (0,y)) := by fun_prop
      simpa only [show L (0,0) = 0 from map_zero L,add_zero] using hc.tendsto 0
    rw [hk]
    exact h.eventually h0
  have hd := flowBox_derivative L ha.differentiableAt hkt hks
  have hc : ContDiffAt ℝ ω K 0 := ha.contDiffAt
  have hn : (ω : ℕ∞ω) ≠ 0 := by simp
  refine ⟨hc.toOpenPartialHomeomorph K hd hn,hc.mem_toOpenPartialHomeomorph_source hd hn,
    hk,fun _ ↦ rfl,?_⟩
  have hi := (hc.to_localInverse hd hn).analyticAt
  rw [hk] at hi
  exact hi

end GrassmannianEquidistribution
