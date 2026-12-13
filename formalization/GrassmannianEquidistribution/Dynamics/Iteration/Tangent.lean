module

public import Mathlib.Analysis.Calculus.ContDiff.Comp
public import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Tactic.FunProp

/-! # Tangent iteration and dilation on a vector space -/

@[expose] public noncomputable section

open Filter Set Metric Function
open scoped Topology ContDiff

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The tangent map in the trivialization of a vector space. -/
def tangentStep (F : E → E) (z : E × E) : E × E := (F z.1,fderiv ℝ F z.1 z.2)

variable {F G : E → E} {x : E} {s : ℝ}

theorem tangentStep_comp (h : DifferentiableAt ℝ F x)
    (h' : DifferentiableAt ℝ G (F x)) (v : E) :
    tangentStep (G ∘ F) (x,v) = tangentStep G (tangentStep F (x,v)) := by
  simp only [tangentStep,fderiv_comp x h' h,ContinuousLinearMap.comp_apply,comp_apply]

@[simp] theorem tangentStep_fst (F : E → E) (z : E × E) (m : ℕ) :
    ((tangentStep F)^[m] z).1 = F^[m] z.1 := by
  induction m with
  | zero => rfl
  | succ m ih => rw [iterate_succ_apply',iterate_succ_apply']; exact congrArg F ih

theorem tangentStep_iterate {m : ℕ}
    (h : ∀ k < m, DifferentiableAt ℝ F (F^[k] x)) (v : E) :
    DifferentiableAt ℝ (F^[m]) x ∧
      (tangentStep F)^[m] (x,v) = tangentStep (F^[m]) (x,v) := by
  induction m with
  | zero => exact ⟨differentiableAt_id,by simp [tangentStep,fderiv_id]⟩
  | succ m ih =>
    obtain ⟨hd,he⟩ := ih fun k hk ↦ h k (by omega)
    rw [iterate_succ_apply',he,← tangentStep_comp hd (h m (by omega)),iterate_succ']
    exact ⟨(h m (by omega)).comp _ hd,rfl⟩

/-- Conjugation by the dilation by s. -/
def rescaled (s : ℝ) (F : E → E) (x : E) : E := s⁻¹ • F (s • x)

theorem rescaled_deriv (hs : s ≠ 0) (h : DifferentiableAt ℝ F (s • x)) :
    HasFDerivAt (rescaled s F) (fderiv ℝ F (s • x)) x := by
  let L : E →L[ℝ] E := s • ContinuousLinearMap.id ℝ E
  have ho : HasFDerivAt F (fderiv ℝ F (s • x)) (L x) := h.hasFDerivAt
  have hm := (ho.comp x L.hasFDerivAt).const_smul s⁻¹
  have he : s⁻¹ • ((fderiv ℝ F (s • x)).comp L) = fderiv ℝ F (s • x) := by
    ext v
    change s⁻¹ • fderiv ℝ F (s • x) (s • v) = _
    rw [map_smul,inv_smul_smul₀ hs]
  exact he ▸ hm

theorem rescaled_iterate (hs : s ≠ 0) (F : E → E) (x : E) (m : ℕ) :
    (rescaled s F)^[m] x = rescaled s (F^[m]) x := by
  induction m with
  | zero => simp [rescaled,inv_smul_smul₀ hs]
  | succ m ih =>
    rw [iterate_succ_apply',ih]
    simp only [rescaled,smul_inv_smul₀ hs,iterate_succ_apply']

end GrassmannianEquidistribution

