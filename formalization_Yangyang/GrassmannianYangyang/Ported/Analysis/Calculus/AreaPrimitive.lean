-- Ported from formalization/GrassmannianEquidistribution/Analysis/Calculus/AreaPrimitive.lean (last changed 7f9e95840, sha256 b26de3ae5c08815da66914236c546b5fb6367778f7dbb99e9e1ab29b82b56eed).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.InnerProductSpace.TwoDim
public import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.MeasureTheory.Integral.CurveIntegral.Poincare

/-! # Exactness of the change of radial primitive on a disk

Use twice the usual primitive, so its value on an angular velocity
of one radian per unit time is the squared radius.
-/

@[expose] public noncomputable section

open Filter Set Metric Complex
open scoped ComplexConjugate Topology ContDiff

namespace GrassmannianEquidistribution.Elliptic

attribute [local instance] Complex.finrank_real_complex_fact

local notation "Ω" => Complex.orientation.areaForm'

theorem area_apply (u v : ℂ) : Ω u v = (conj u * v).im := Complex.areaForm _ _

def PreservesAreaAt (F : ℂ → ℂ) (x : ℂ) : Prop :=
  ∀ u v, Ω (fderiv ℝ F x u) (fderiv ℝ F x v) = Ω u v

/-- Pullback of the radial primitive minus the same primitive. -/
def areaDefect (F : ℂ → ℂ) (x : ℂ) : ℂ →L[ℝ] ℝ :=
  (Ω (F x)).comp (fderiv ℝ F x) - Ω x

theorem closed_areaDefect {F : ℂ → ℂ} {x : ℂ} (h : ContDiffAt ℝ 2 F x)
    (ha : PreservesAreaAt F x) :
    DifferentiableAt ℝ (areaDefect F) x ∧
    ∀ u v, fderiv ℝ (areaDefect F) x u v = fderiv ℝ (areaDefect F) x v u := by
  have hf := h.differentiableAt (by norm_num)
  have hd := (h.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
  have hp := (((Ω).hasFDerivAt.comp x hf.hasFDerivAt).clm_comp hd.hasFDerivAt).sub
    (Ω).hasFDerivAt
  refine ⟨hp.differentiableAt,?_⟩
  intro u v
  have he : fderiv ℝ (areaDefect F) x = _ := hp.fderiv
  rw [he]
  change Ω (F x) (fderiv ℝ (fderiv ℝ F) x u v) +
      Ω (fderiv ℝ F x u) (fderiv ℝ F x v) - Ω u v =
    Ω (F x) (fderiv ℝ (fderiv ℝ F) x v u) +
      Ω (fderiv ℝ F x v) (fderiv ℝ F x u) - Ω v u
  rw [(h.isSymmSndFDerivAt (by simp)).eq u v,ha u v,ha v u,add_sub_cancel_right,add_sub_cancel_right]

theorem disk_primitive {F : ℂ → ℂ} {R : ℝ}
    (h : ∀ x ∈ ball (0 : ℂ) R, ContDiffAt ℝ 2 F x ∧ PreservesAreaAt F x) :
    ∃ A : ℂ → ℝ, ∀ x ∈ ball (0 : ℂ) R, HasFDerivAt A (areaDefect F x) x := by
  refine (convex_ball (0 : ℂ) R).exists_forall_hasFDerivAt_of_fderiv_symmetric
    isOpen_ball (fun x hx ↦ ?_) fun x hx ↦ ?_
  · exact (closed_areaDefect (h x hx).1 (h x hx).2).1.differentiableWithinAt
  · exact (closed_areaDefect (h x hx).1 (h x hx).2).2

end GrassmannianEquidistribution.Elliptic

