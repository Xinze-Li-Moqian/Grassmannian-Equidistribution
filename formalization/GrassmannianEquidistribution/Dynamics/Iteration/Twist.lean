module

public import GrassmannianEquidistribution.Dynamics.Iteration.Tangent
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-! # The cubic twist model in complex coordinates -/

@[expose] public noncomputable section

open Filter Set Metric Function Complex
open scoped Topology ContDiff ComplexConjugate

namespace GrassmannianEquidistribution.Elliptic

/-- The first parameter is a unit complex number, the second is in
radians per squared radius. Smoothly extend the formula off the circle. -/
def twist (ζ : ℂ) (b : ℝ) (z : ℂ) : ℂ :=
  ζ * exp ((b * ‖z‖^2 : ℝ) * I) * z

@[simp] theorem twist_zero (ζ : ℂ) (b : ℝ) : twist ζ b 0 = 0 := by simp [twist]

theorem smooth_twist :
    ContDiff ℝ ∞ (fun x : (ℂ × ℝ) × ℂ ↦ twist x.1.1 x.1.2 x.2) := by
  have co : ContDiff ℝ ∞ ((↑) : ℝ → ℂ) := ofRealCLM.contDiff
  have ns : ContDiff ℝ ∞ (fun z : ℂ ↦ ‖z‖ ^ 2) := contDiff_norm_sq ℝ
  exact (contDiff_fst.fst.mul ((co.comp (contDiff_fst.snd.mul
    (ns.comp contDiff_snd))).mul (contDiff_const (c := I))).cexp).mul contDiff_snd

theorem contDiff_twist (ζ : ℂ) (b : ℝ) : ContDiff ℝ ∞ (twist ζ b) :=
  smooth_twist.comp ((contDiff_const (c := (ζ,b))).prodMk contDiff_id)

theorem smooth_tangent_twist :
    ContDiff ℝ 1 (fun x : (ℂ × ℝ) × (ℂ × ℂ) ↦ tangentStep (twist x.1.1 x.1.2) x.2) := by
  let f : ((ℂ × ℝ) × (ℂ × ℂ)) → ℂ → ℂ := fun x ↦ twist x.1.1 x.1.2
  have hf : ContDiff ℝ ∞ (uncurry f) :=
    smooth_twist.comp (contDiff_fst.fst.prodMk contDiff_snd)
  apply ContDiff.of_le (n := ∞) _ (by simp : (1 : ℕ∞ω) ≤ ∞)
  exact (smooth_twist.comp (contDiff_fst.prodMk contDiff_snd.fst)).prodMk
    (hf.fderiv_apply contDiff_snd.fst contDiff_snd.snd (by simp))

variable {ζ : ℂ} (hζ : ‖ζ‖ = 1)

include hζ in
theorem norm_twist (b : ℝ) (z : ℂ) : ‖twist ζ b z‖ = ‖z‖ := by
  rw [twist,norm_mul,norm_mul,hζ,Complex.norm_exp]
  simp only [Complex.mul_re,Complex.ofReal_im,I_re,zero_mul,mul_zero,sub_zero,
    Real.exp_zero,one_mul]

include hζ in
theorem iterate_twist (b : ℝ) (m : ℕ) :
    (twist ζ b)^[m] = twist (ζ^m) (m*b) := by
  induction m with
  | zero => funext z; simp [twist]
  | succ m ih =>
    rw [iterate_succ,ih]
    funext z
    change twist (ζ^m) (m*b) (twist ζ b z) = _
    rw [twist,norm_twist hζ,twist,twist,Nat.cast_succ,add_mul,one_mul,add_mul,
      Complex.ofReal_add,add_mul,Complex.exp_add,pow_succ]
    ring

theorem rescaled_twist {s : ℝ} (hs : 0 < s) (ζ : ℂ) (b : ℝ) :
    rescaled s (twist ζ b) = twist ζ (s^2 * b) := by
  funext z
  rw [rescaled,twist,norm_smul,Real.norm_eq_abs,abs_of_pos hs,mul_pow,
    show b * (s^2 * ‖z‖^2) = s^2 * b * ‖z‖^2 by ring,twist,
    mul_smul_comm,inv_smul_smul₀ hs.ne']

include hζ in
theorem iterate_tangent_twist (b : ℝ) (m : ℕ) (z : ℂ × ℂ) :
    (tangentStep (twist ζ b))^[m] z = tangentStep (twist (ζ^m) (m*b)) z := by
  rw [← iterate_twist hζ]
  exact (tangentStep_iterate (x := z.1) (m := m) (fun _ _ ↦
    (contDiff_twist ζ b).differentiable (by simp) _) z.2).2

end GrassmannianEquidistribution.Elliptic

