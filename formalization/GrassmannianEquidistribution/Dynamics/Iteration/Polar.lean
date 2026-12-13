module

public import GrassmannianEquidistribution.Analysis.Calculus.AreaPrimitive
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Ring

/-! # Polar parametrization and the radial primitive -/

@[expose] public noncomputable section

open Filter Set Metric Complex
open scoped ComplexConjugate Topology ContDiff

namespace GrassmannianEquidistribution.Elliptic

attribute [local instance] Complex.finrank_real_complex_fact

local notation "Ω" => Complex.orientation.areaForm'
open Function

def unit (t : ℝ) := exp (t * I)
def ray (t r : ℝ) := (r : ℂ) * unit t

/-- Coordinates of the image in the frame of the input point. -/
def rotated (F : ℂ → ℂ) (t r : ℝ) := conj (unit t) * F (ray t r)

@[simp] theorem norm_unit (t : ℝ) : ‖unit t‖ = 1 := by
  simp [unit,Complex.norm_exp]

@[simp] theorem norm_ray (t r : ℝ) : ‖ray t r‖ = |r| := by simp [ray]

@[simp] theorem unit_conj (t : ℝ) : unit t * conj (unit t) = 1 := by
  rw [Complex.mul_conj,← Complex.sq_norm,norm_unit,one_pow,ofReal_one]

theorem periodic_unit : Periodic unit (2*Real.pi) := by
  intro t
  unfold unit
  rw [ofReal_add,ofReal_mul,ofReal_ofNat,add_mul,Complex.exp_periodic]

theorem periodic_ray {r : ℝ → ℝ} (hr : Periodic r (2*Real.pi)) :
    Periodic (fun t ↦ ray t (r t)) (2*Real.pi) := by
  intro t
  simp only [ray,hr t,periodic_unit t]

theorem periodic_rotated (F : ℂ → ℂ) (t r : ℝ) :
    rotated F (t+2*Real.pi) r = rotated F t r := by
  simp only [rotated,ray,periodic_unit t]

theorem image_ray {F : ℂ → ℂ} {t r : ℝ} (h : (rotated F t r).im = 0) :
    F (ray t r) = ray t (rotated F t r).re := by
  have he : ((rotated F t r).re : ℂ) = rotated F t r := Complex.ext rfl (by simp [h])
  change F (ray t r) = ((rotated F t r).re : ℂ) * unit t
  rw [he,mul_comm _ (unit t),rotated,← mul_assoc,unit_conj,one_mul]

theorem smooth_unit : ContDiff ℝ ∞ unit :=
  ((ofRealCLM.contDiff).mul (contDiff_const (c := I))).cexp

theorem deriv_unit (t : ℝ) : HasDerivAt unit (unit t * I) t := by
  unfold unit
  simpa using! (((hasDerivAt_id' t).ofReal_comp.mul_const I).cexp)

theorem smooth_ray : ContDiff ℝ ∞ (fun x : ℝ × ℝ ↦ ray x.1 x.2) :=
  (ofRealCLM.contDiff.comp contDiff_snd).mul (smooth_unit.comp contDiff_fst)

theorem deriv_ray {r : ℝ → ℝ} {t a : ℝ} (hr : HasDerivAt r a t) :
    HasDerivAt (fun x ↦ ray x (r x))
      ((a : ℂ)*unit t + (r t : ℂ)*(unit t * I)) t :=
  hr.ofReal_comp.mul (deriv_unit t)

theorem area_velocity (t r a : ℝ) :
    Ω (ray t r) ((a : ℂ)*unit t + (r : ℂ)*(unit t * I)) = r^2 := by
  rw [area_apply,ray,map_mul,conj_ofReal]
  have he : (r : ℂ) * conj (unit t) * ((a : ℂ) * unit t + (r : ℂ) * (unit t * I)) =
      (r : ℂ) * a + (r : ℂ) * r * I := by
    calc
      _ = (unit t * conj (unit t)) * ((r : ℂ) * a + (r : ℂ) * r * I) := by ring
      _ = _ := by rw [unit_conj,one_mul]
  rw [he]
  simp [sq]

end GrassmannianEquidistribution.Elliptic

