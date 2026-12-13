module

public import GrassmannianEquidistribution.Paper.Section03.HyperbolicCycles.Crossing
public import GrassmannianEquidistribution.Analysis.Calculus.PeriodicMinimum
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.Linarith

/-! # Local lemma (`lem:hyperbolic-cycles`). Exactness on the zero graph

The periodic primitive attains a minimum after multiplication by the
signed twist parameter. This gives the required direction of crossing
without choosing a minimizing periodic orbit.
-/

@[expose] public noncomputable section

open Filter Set Metric Complex
open scoped ComplexConjugate Topology ContDiff

namespace GrassmannianEquidistribution.Elliptic

attribute [local instance] Complex.finrank_real_complex_fact

local notation "Ω" => Complex.orientation.areaForm'

open Function

variable {r s : ℝ → ℝ} {F : ℂ → ℂ} {A : ℂ → ℝ}

theorem graph_derivative (he : ∀ t, F (ray t (r t)) = ray t (s t)) {t a b : ℝ}
    (hr : HasDerivAt r a t) (hs : HasDerivAt s b t)
    (hd : DifferentiableAt ℝ F (ray t (r t))) :
    fderiv ℝ F (ray t (r t)) ((a : ℂ)*unit t + (r t : ℂ)*(unit t*I)) =
      (b : ℂ)*unit t + (s t : ℂ)*(unit t*I) := by
  have hh := hd.hasFDerivAt.comp_hasDerivAt t (deriv_ray hr)
  have hh' : F ∘ (fun u ↦ ray u (r u)) = fun u ↦ ray u (s u) := funext he
  rw [hh'] at hh
  exact hh.unique (deriv_ray hs)

theorem action_derivative (he : ∀ t, F (ray t (r t)) = ray t (s t)) {t a b : ℝ}
    (hr : HasDerivAt r a t) (hs : HasDerivAt s b t)
    (hd : DifferentiableAt ℝ F (ray t (r t)))
    (hA : HasFDerivAt A (areaDefect F (ray t (r t))) (ray t (r t))) :
    HasDerivAt (fun u ↦ A (ray u (r u))) (s t ^ 2 - r t ^ 2) t := by
  have hh := hA.comp_hasDerivAt t (deriv_ray hr)
  have ha : ∀ v, areaDefect F (ray t (r t)) v =
      Ω (F (ray t (r t))) (fderiv ℝ F (ray t (r t)) v) - Ω (ray t (r t)) v := fun _ ↦ rfl
  rw [ha,he,graph_derivative he hr hs hd,area_velocity,area_velocity] at hh
  exact hh

theorem action_minimum {b : ℝ} (hb : b ≠ 0) (hp : Periodic r (2*Real.pi))
    (hR : Differentiable ℝ r) (hS : Differentiable ℝ s)
    (hr : ∀ t, 0 < r t) (hs : ∀ t, 0 < s t)
    (he : ∀ t, F (ray t (r t)) = ray t (s t))
    (hd : ∀ t, DifferentiableAt ℝ F (ray t (r t)))
    (hA : ∀ t, HasFDerivAt A (areaDefect F (ray t (r t))) (ray t (r t))) :
    ∃ t, s t = r t ∧ 0 ≤ b * (deriv s t - deriv r t) := by
  have hp' : Periodic (fun t ↦ b * A (ray t (r t))) (2*Real.pi) :=
    fun t ↦ congrArg (fun x ↦ b * A x) (periodic_ray hp t)
  obtain ⟨t,ht,hmin⟩ := periodic_minimum (g := fun u ↦ b * (s u^2 - r u^2))
    Real.two_pi_pos hp' (fun u ↦ (action_derivative he (hR u).hasDerivAt
      (hS u).hasDerivAt (hd u) (hA u)).const_mul b)
  have heq := (sq_eq_sq₀ (hs t).le (hr t).le).mp
    (sub_eq_zero.mp ((mul_eq_zero.mp ht).resolve_left hb))
  refine ⟨t,heq,?_⟩
  have hn := hmin _ ((((hS t).hasDerivAt.pow 2).sub ((hR t).hasDerivAt.pow 2)).const_mul b)
  rw [heq] at hn
  apply nonneg_of_mul_nonneg_left _ (show 0 < 2 * r t by linarith [hr t])
  norm_num at hn
  linarith

theorem graph_crossing {b : ℝ} (hb : b ≠ 0) (hp : Periodic r (2*Real.pi))
    (hR : Differentiable ℝ r) (hS : Differentiable ℝ s)
    (hr : ∀ t, 0 < r t) (hs : ∀ t, 0 < s t)
    (he : ∀ t, F (ray t (r t)) = ray t (s t))
    (hd : ∀ t, DifferentiableAt ℝ F (ray t (r t)))
    (hA : ∀ t, HasFDerivAt A (areaDefect F (ray t (r t))) (ray t (r t)))
    (htwist : ∀ t, 0 < b * (conj (unit t) * fderiv ℝ F (ray t (r t)) (unit t)).im) :
    ∃ t, F (ray t (r t)) = ray t (r t) ∧
      LinearMap.det (1-(fderiv ℝ F (ray t (r t))).toLinearMap) ≤ 0 := by
  obtain ⟨t,ht,hmin⟩ := action_minimum hb hp hR hS hr hs he hd hA
  refine ⟨t,by rw [he,ht],?_⟩
  have hh := graph_derivative he (hR t).hasDerivAt (hS t).hasDerivAt (hd t)
  rw [ht] at hh
  have hdet := crossing_identity (fderiv ℝ F (ray t (r t))).toLinearMap t (r t)
    (deriv r t) (deriv s t) hh
  apply nonpos_of_mul_nonpos_left _ (hr t)
  rw [hdet,neg_mul,neg_nonpos]
  apply nonneg_of_mul_nonneg_left _ (sq_pos_of_ne_zero hb)
  convert mul_nonneg hmin (htwist t).le using 1
  ring!

end GrassmannianEquidistribution.Elliptic

