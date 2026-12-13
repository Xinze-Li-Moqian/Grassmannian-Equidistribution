module

public import GrassmannianEquidistribution.Dynamics.Iteration.Polar
public import GrassmannianEquidistribution.Dynamics.Iteration.AreaDerivative
public import GrassmannianEquidistribution.LinearAlgebra.Planar.Crossing
import Mathlib.Tactic.Linarith

/-! # Local lemma (`lem:hyperbolic-cycles`). The sign of the radial crossing -/

@[expose] public noncomputable section

open Filter Set Metric Complex
open scoped ComplexConjugate Topology ContDiff

namespace GrassmannianEquidistribution.Elliptic

attribute [local instance] Complex.finrank_real_complex_fact

local notation "Ω" => Complex.orientation.areaForm'

open Module

/-- Express the real derivative on the real and imaginary axes.
This is the matrix used for the complexified multiplier test. -/
def planarDerivative (F : ℂ → ℂ) (x : ℂ) : End ℝ (ℝ × ℝ) :=
  equivRealProdCLM.toLinearEquiv.conj (fderiv ℝ F x).toLinearMap

theorem derivative_hyperbolic {F : ℂ → ℂ} {x : ℂ} (ha : PreservesAreaAt F x)
    (hn : ¬ Planar.Multiplier (planarDerivative F x) 1)
    (hd : LinearMap.det (1-(fderiv ℝ F x).toLinearMap) ≤ 0) :
    ∀ z, Planar.Multiplier (planarDerivative F x) z → ‖z‖ ≠ 1 := by
  let L := equivRealProdCLM.toLinearEquiv
  have he : 1 - planarDerivative F x = L.conj (1-(fderiv ℝ F x).toLinearMap) := by
    have h1 : L.conj 1 = 1 := by
      apply LinearMap.ext
      intro v
      rw [LinearEquiv.conj_apply_apply, one_apply_eq_self, L.apply_symm_apply,one_apply_eq_self]
    rw [map_sub,h1]
    rfl
  refine Planar.hyperbolic_of_displacement ?_ hn ?_
  · exact (LinearMap.det_conj _ L).trans ha.det
  · rw [he]
    exact (LinearMap.det_conj _ L).le.trans hd

/-- Applying the area form to the radial direction and the graph velocity
gives r det(1-D) = -(s'-r') Im(conj(u) D u). -/
theorem crossing_identity (D : End ℝ ℂ) (t r a b : ℝ)
    (h : D ((a : ℂ)*unit t + (r : ℂ)*(unit t*I)) =
            (b : ℂ)*unit t + (r : ℂ)*(unit t*I)) :
    LinearMap.det (1-D) * r = -(b-a) * (conj (unit t) * D (unit t)).im := by
  let v := (a : ℂ)*unit t + (r : ℂ)*(unit t*I)
  have hv : (1-D : End ℝ ℂ) v = (a-b) • unit t := by
    change v - D v = _
    unfold v
    rw [h,real_smul,ofReal_sub]
    ring
  have hw : Ω (unit t) v = r := by
    have he : conj (unit t) * v = (a : ℂ) + (r : ℂ) * I := by
      calc
        _ = unit t * conj (unit t) * ((a : ℂ) + (r : ℂ) * I) := by unfold v; ring
        _ = _ := by rw [unit_conj,one_mul]
    rw [area_apply,he]
    simp
  have he := area_det (1-D) (unit t) v
  rw [hw,hv,map_smul,smul_eq_mul] at he
  rw [← he]
  change (a-b) * Ω (unit t - D (unit t)) (unit t) = _
  rw [map_sub]
  change (a-b) * (Ω (unit t) (unit t) - Ω (D (unit t)) (unit t)) = _
  simp only [area_apply,Complex.mul_im,Complex.conj_re,Complex.conj_im]
  ring

end GrassmannianEquidistribution.Elliptic

