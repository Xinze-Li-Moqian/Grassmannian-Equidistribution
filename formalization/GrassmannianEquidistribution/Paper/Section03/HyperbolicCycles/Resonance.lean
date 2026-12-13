module

public import GrassmannianEquidistribution.Dynamics.Iteration.Twist
public import GrassmannianEquidistribution.Dynamics.Iteration.Polar
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-! # Local lemma (`lem:hyperbolic-cycles`). A resonant circle of the limiting twist

Pass to a convergent subsequence of the unit complex numbers ζ^n.
This avoids taking a branch of the argument in the rescaled annulus.
-/

@[expose] public noncomputable section

open Filter Set Metric Function Complex
open scoped Topology ContDiff ComplexConjugate

namespace GrassmannianEquidistribution.Elliptic

variable {ζ : ℂ} {b : ℝ}

theorem limiting_phase (hζ : ‖ζ‖ = 1) :
    ∃ w : ℂ, ‖w‖ = 1 ∧ ∃ q : ℕ → ℕ, Tendsto q atTop atTop ∧
      Tendsto (fun n ↦ ζ^(q n)) atTop (𝓝 w) := by
  obtain ⟨w,hw,q,hq,ht⟩ := (isCompact_sphere (0 : ℂ) 1).tendsto_subseq
    (x := fun n : ℕ ↦ ζ ^ n) (fun n ↦ by simp [hζ])
  exact ⟨w,by simpa [mem_sphere] using hw,q,hq.tendsto_atTop,ht⟩

theorem resonant_radius (hζ : ‖ζ‖ = 1) (hb : b ≠ 0) :
    ∃ c : ℝ, 0 < c ∧ ζ * unit (b*c^2) = 1 := by
  have he := norm_mul_exp_arg_mul_I (conj ζ)
  rw [norm_conj,hζ,ofReal_one,one_mul] at he
  have hc : ζ * unit (arg (conj ζ)) = 1 := by
    rw [unit,he,mul_conj,← Complex.sq_norm,hζ,one_pow,ofReal_one]
  obtain ⟨a,ha,hm⟩ : ∃ a : ℝ, 0 < a / b ∧ ζ * unit a = 1 := by
    rcases hb.lt_or_gt with hb|hb
    · refine ⟨arg (conj ζ) - 2*Real.pi,
        div_pos_of_neg_of_neg (by linarith [arg_le_pi (conj ζ),Real.pi_pos]) hb,?_⟩
      rw [periodic_unit.sub_eq,hc]
    · refine ⟨arg (conj ζ) + 2*Real.pi,
        div_pos (by linarith [neg_pi_lt_arg (conj ζ),Real.pi_pos]) hb,?_⟩
      rw [periodic_unit,hc]
  exact ⟨Real.sqrt (a/b),Real.sqrt_pos.mpr ha,
    by rw [Real.sq_sqrt ha.le,mul_div_cancel₀ _ hb,hm]⟩

/-- In the frame of the original ray, the comparison map is independent
of the angular variable. -/
def profile (ζ : ℂ) (b r : ℝ) : ℂ := ζ * unit (b*r^2) * r

theorem rotated_twist (ζ : ℂ) (b t r : ℝ) :
    rotated (twist ζ b) t r = profile ζ b r := by
  rw [rotated,twist,norm_ray,sq_abs,ray,profile]
  calc
    _ = unit t * conj (unit t) * (ζ * exp (↑(b*r^2) * I) * r) := by ring
    _ = _ := by rw [unit_conj,one_mul]; rfl

theorem profile_deriv (ζ : ℂ) (b r : ℝ) :
    HasDerivAt (profile ζ b) (ζ * unit (b*r^2) * (1 + 2*(b : ℂ)*r^2*I)) r := by
  have h := ((hasDerivAt_id' r).pow 2).const_mul b
  have hd := ((deriv_unit _).scomp r h).const_mul ζ
  have hp := hd.mul (hasDerivAt_id' r).ofReal_comp
  convert hp using 1
  · rfl
  · simp only [Function.comp_apply,Pi.pow_apply,mul_one,Nat.cast_ofNat,
      Nat.reduceSub,pow_one,real_smul,ofReal_mul,ofReal_ofNat,ofReal_one]
    ring

theorem profile_has_twist {c : ℝ} (hb : b ≠ 0) (hc : 0 < c)
    (he : ζ * unit (b*c^2) = 1) :
    (profile ζ b c).re = c ∧ (profile ζ b c).im = 0 ∧
      0 < b * (deriv (profile ζ b) c).im := by
  rw [(profile_deriv ζ b c).deriv,he,one_mul,profile,he,one_mul]
  refine ⟨ofReal_re c,ofReal_im c,?_⟩
  rw [← ofReal_pow,← ofReal_ofNat,← ofReal_mul,← ofReal_mul]
  simp only [add_im,one_im,mul_im,I_re,I_im,ofReal_re,ofReal_im,mul_one,mul_zero,add_zero,zero_add]
  have : 0 < 2*b^2*c^2 := by positivity
  linarith

end GrassmannianEquidistribution.Elliptic

