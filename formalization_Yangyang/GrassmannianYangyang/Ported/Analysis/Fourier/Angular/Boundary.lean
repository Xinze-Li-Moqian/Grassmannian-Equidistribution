-- Ported from formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Boundary.lean (last changed 7f9e95840, sha256 96eae8db606830d09cca4f75ddca762bf7e911279081d4ea8be64c7b2f0ba36d).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Fourier.Angular.Herglotz
public import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Complex.RealDeriv

/-!
# Boundary derivatives of the Herglotz kernel off the diagonal

Angular differentiation acts on a holomorphic function by iz∂z.
No derivative with respect to the parameter of a measure is used.
-/

@[expose] public noncomputable section

open MeasureTheory Real
open scoped ComplexConjugate

namespace GrassmannianEquidistribution

local notation "Θ" => AddCircle (2 * π)

open Set Filter
open scoped Topology

private def differentiatedKernel : ℕ → ℂ → ℂ
  | 0 => fun z ↦ (1 + z) / (1 - z)
  | n + 1 => fun z ↦ z * Complex.I * deriv (differentiatedKernel n) z

private theorem analytic_differentiatedKernel (n : ℕ) {z : ℂ} (hz : z ≠ 1) :
    AnalyticAt ℂ (differentiatedKernel n) z := by
  induction n with
  | zero =>
    rw [differentiatedKernel]
    exact (analyticAt_const.add analyticAt_id).div (analyticAt_const.sub analyticAt_id)
      (sub_ne_zero.mpr hz.symm)
  | succ n ih =>
    rw [differentiatedKernel]
    exact (analyticAt_id.mul analyticAt_const).mul ih.deriv

theorem angularVector_add (θ φ : Θ) :
    angularVector (θ + φ) = angularVector θ * angularVector φ := by
  change (AddCircle.toCircle (θ + φ) : ℂ) = _
  rw [AddCircle.toCircle_add, Circle.coe_mul]
  rfl

theorem angularVector_injective : Function.Injective angularVector := by
  intro x y h
  have hp : 2 * π ≠ 0 := by positivity
  apply (AddCircle.homeomorphCircle hp).injective
  rw [AddCircle.homeomorphCircle_apply, AddCircle.homeomorphCircle_apply]
  exact Subtype.ext h

theorem angularVector_zero : angularVector 0 = 1 := by
  rw [← AddCircle.coe_zero, angularVector_coe]
  simp

private theorem kernel_rotation (n : ℕ) (z : ℂ) (x : ℝ)
    (hx : z * Complex.exp (x * Complex.I) ≠ 1) :
    iteratedDeriv n (fun t : ℝ ↦ differentiatedKernel 0 (z * Complex.exp (t * Complex.I))) x =
      differentiatedKernel n (z * Complex.exp (x * Complex.I)) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    let f := fun t : ℝ ↦ z * Complex.exp (t * Complex.I)
    have hd : HasDerivAt f (f x * Complex.I) x := by
      simpa only [f, Complex.ofReal_one, one_mul, mul_assoc] using
        (((hasDerivAt_id' x).ofReal_comp.mul_const Complex.I).cexp.const_mul z)
    have h := (analytic_differentiatedKernel n hx).differentiableAt.hasDerivAt
    have hstep : differentiatedKernel (n + 1) =
        fun z ↦ z * Complex.I * deriv (differentiatedKernel n) z := rfl
    rw [iteratedDeriv_succ, hstep]
    refine Eq.trans ?_ (h.scomp (h := f) x hd).deriv
    apply Filter.EventuallyEq.deriv_eq
    filter_upwards [hd.continuousAt.eventually_ne hx] with y hy
    exact ih y hy

/-- The nth angular derivative in the positively oriented direction. -/
def angularHerglotzDerivative (n : ℕ) (r : ℝ) (t : Θ) : ℂ :=
  iteratedDeriv n (fun s : ℝ ↦ radialHerglotz r (t + (s : Θ))) 0

theorem angularHerglotzDerivative_zero (r : ℝ) (t : Θ) :
    angularHerglotzDerivative 0 r t = radialHerglotz r t := by
  simp [angularHerglotzDerivative]

private theorem derivative_eq (n : ℕ) (r : ℝ) (t : Θ)
    (ht : (r : ℂ) * angularVector t ≠ 1) :
    angularHerglotzDerivative n r t = differentiatedKernel n (r * angularVector t) := by
  unfold angularHerglotzDerivative
  have hd := kernel_rotation n ((r : ℂ) * angularVector t) 0 (by simpa)
  simp only [Complex.ofReal_zero, zero_mul, Complex.exp_zero, mul_one] at hd
  simp_rw [radialHerglotz_eq, angularVector_add, angularVector_coe, ← mul_assoc]
  exact hd

theorem radial_off_diagonal {r : ℝ} (hr : 0 ≤ r) {t : Θ} (ht : t ≠ 0) :
    (r : ℂ) * angularVector t ≠ 1 := by
  intro he
  have hm := congrArg norm he
  simp only [norm_mul, Complex.norm_real, Real.norm_of_nonneg hr, angularVector_norm,
    norm_one, mul_one] at hm
  subst r
  apply ht
  apply angularVector_injective
  simpa only [angularVector_zero, Complex.ofReal_one, one_mul] using he

theorem continuousAt_angularHerglotzDerivative (n : ℕ) {r : ℝ} {t : Θ}
    (h : (r : ℂ) * angularVector t ≠ 1) :
    ContinuousAt (Function.uncurry (angularHerglotzDerivative n)) (r, t) := by
  have hc : Continuous (fun p : ℝ × Θ ↦ (p.1 : ℂ) * angularVector p.2) := by fun_prop
  refine ((analytic_differentiatedKernel n h).continuousAt.comp
    (f := fun p : ℝ × Θ ↦ (p.1 : ℂ) * angularVector p.2)
    (hc.continuousAt (x := (r, t)))).congr ?_
  filter_upwards [(hc.continuousAt (x := (r, t))).eventually_ne h] with p hp
  exact (derivative_eq n p.1 p.2 hp).symm

theorem continuousOn_herglotz_on_gap {J K : Set Θ} (hKJ : K ⊆ J) (n : ℕ) :
    ContinuousOn (fun p : ℝ × Θ × Θ ↦ angularHerglotzDerivative n p.1 (p.2.1 - p.2.2))
      (Icc 0 1 ×ˢ (K ×ˢ Jᶜ)) := by
  rintro ⟨r, θ, φ⟩ ⟨hr, hθ, hφ⟩
  have ht : θ - φ ≠ 0 := sub_ne_zero.mpr (fun h ↦ hφ (h ▸ hKJ hθ))
  have hd := continuousAt_angularHerglotzDerivative n (radial_off_diagonal hr.1 ht)
  have he : Continuous (fun p : ℝ × Θ × Θ ↦ (p.1, p.2.1 - p.2.2)) := by fun_prop
  exact (hd.comp (f := fun p : ℝ × Θ × Θ ↦ (p.1, p.2.1 - p.2.2))
    (he.continuousAt (x := (r, θ, φ)))).continuousWithinAt

theorem bounded_herglotz_on_gap {J K : Set Θ} (hJ : IsOpen J)
    (hK : IsCompact K) (hKJ : K ⊆ J) (n : ℕ) :
    ∃ C : ℝ, ∀ r ∈ Icc (0 : ℝ) 1, ∀ θ ∈ K, ∀ φ ∉ J,
      ‖angularHerglotzDerivative n r (θ - φ)‖ ≤ C := by
  obtain ⟨C, hC⟩ := (isCompact_Icc.prod (hK.prod hJ.isClosed_compl.isCompact)).exists_bound_of_continuousOn
    (continuousOn_herglotz_on_gap hKJ n)
  exact ⟨C, fun r hr θ hθ φ hφ ↦ hC (r, θ, φ) ⟨hr, hθ, hφ⟩⟩

/-- Uniform radial convergence, including all vertical derivatives, on
compact subarcs of the gap against its entire complement. -/
theorem uniform_herglotz_on_gap {J K : Set Θ} (hJ : IsOpen J)
    (hK : IsCompact K) (hKJ : K ⊆ J) (n : ℕ) :
    TendstoUniformlyOn (fun r : ℝ ↦ fun p : Θ × Θ ↦
      angularHerglotzDerivative n r (p.1 - p.2))
      (fun p ↦ angularHerglotzDerivative n 1 (p.1 - p.2))
      (𝓝[<] 1) (K ×ˢ Jᶜ) := by
  let F := fun (r : ℝ) (p : Θ × Θ) ↦ angularHerglotzDerivative n r (p.1 - p.2)
  have hc : ContinuousOn (Function.uncurry F) (Icc 0 1 ×ˢ (K ×ˢ Jᶜ)) := by
    exact continuousOn_herglotz_on_gap hKJ n
  have hu := (isCompact_Icc.prod (hK.prod hJ.isClosed_compl.isCompact)).uniformContinuousOn_of_continuous hc
  have hl := hu.tendstoUniformlyOn (F := F) (right_mem_Icc.mpr zero_le_one)
  rw [nhdsWithin_Icc_eq_nhdsLE (zero_lt_one' ℝ)] at hl
  exact fun u hu' ↦ (hl u hu').filter_mono (nhdsWithin_mono _ Iio_subset_Iic_self)

private theorem derivative_one {z : ℂ} (hz : z ≠ 1) :
    differentiatedKernel 1 z = z * Complex.I * (2 / (1 - z) ^ 2) := by
  have h : HasDerivAt (differentiatedKernel 0) (2 / (1 - z) ^ 2) z := by
    have e := ((hasDerivAt_id' z).const_add 1).fun_div ((hasDerivAt_id' z).const_sub 1)
      (sub_ne_zero.mpr hz.symm)
    convert! e using 1
    ring
  change z * Complex.I * deriv (differentiatedKernel 0) z = _
  rw [h.deriv]

theorem angularHerglotzDerivative_im {t : Θ} (ht : t ≠ 0) :
    (angularHerglotzDerivative 1 1 t).im * ‖1 - angularVector t‖ ^ 2 = -2 := by
  have h := radial_off_diagonal (r := 1) zero_le_one ht
  rw [derivative_eq _ _ _ h, derivative_one h, Complex.ofReal_one, one_mul]
  let z := angularVector t
  have hz : 1 - z ≠ 0 := sub_ne_zero.mpr (by simpa only [Complex.ofReal_one, one_mul, ne_comm] using h)
  have e : z * conj z = 1 := by rw [Complex.mul_conj', angularVector_norm, Complex.ofReal_one, one_pow]
  have he : z * Complex.I * (2 / (1 - z) ^ 2) * ((‖1 - z‖ ^ 2 : ℝ) : ℂ) =
      -2 * Complex.I := by
    rw [Complex.ofReal_pow, ← Complex.mul_conj', map_sub, map_one]
    field_simp
    linear_combination -e
  simpa only [Complex.im_mul_ofReal, Complex.neg_im, Complex.mul_I_im, Complex.neg_re,
    Complex.re_ofNat] using congrArg Complex.im he

theorem angularHerglotzDerivative_le {t : Θ} (ht : t ≠ 0) :
    (angularHerglotzDerivative 1 1 t).im ≤ -(1 / 2) := by
  have he := angularHerglotzDerivative_im ht
  have hn : ‖1 - angularVector t‖ ≤ 2 := by
    simpa only [norm_one, angularVector_norm, one_add_one_eq_two] using
      (norm_sub_le (1 : ℂ) (angularVector t))
  have h0 : 0 < ‖1 - angularVector t‖ ^ 2 := by
    exact lt_of_le_of_ne (sq_nonneg _) fun e ↦ by rw [← e, mul_zero] at he; norm_num at he
  apply le_of_mul_le_mul_right _ h0
  rw [he]
  nlinarith [norm_nonneg (1 - angularVector t)]

end GrassmannianEquidistribution
