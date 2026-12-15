module

public import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Support
public import Grassmannian.Geometry.Jacobi.Fundamental

/-!
# The scalar Jacobi equation and the index form on the real line

Here K is curvature along a parameterized geodesic. The argument uses only the
scalar equation on the parameter line and the compact support of the test.
-/

public section

open MeasureTheory

namespace Grassmannian.Microlocal

variable {j K b : ℝ → ℝ}

/-- A nonnegative component with nonvanishing Cauchy data is strictly positive.
The nonvanishing hypothesis is separated from the minimum argument. -/
theorem positive_of_nonnegative_cauchy (hn : ∀ t, 0 ≤ j t)
    (hc : ∀ t, j t = 0 → deriv j t ≠ 0) (t : ℝ) : 0 < j t := by
  refine lt_of_le_of_ne (hn t) fun he ↦ hc t he.symm ?_
  exact IsLocalMin.deriv_eq_zero (Filter.Eventually.of_forall fun s ↦ he ▸ hn s)

private theorem jacobi_square (t : ℝ) (ht : j t ≠ 0)
    (d : HasDerivAt j (deriv j t) t)
    (d' : HasDerivAt (deriv j) (-K t * j t) t)
    (db : HasDerivAt b (deriv b t) t) :
    (deriv b t) ^ 2 - K t * b t ^ 2 =
      deriv (fun s ↦ b s ^ 2 * (deriv j s / j s)) t +
        j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2 := by
  rw [((db.fun_pow 2).fun_mul (d'.fun_div d ht)).deriv, (db.fun_div d ht).deriv]
  norm_num
  field_simp
  ring

/-- The index identity for a positive scalar Jacobi solution. It holds already
for C¹ compactly supported tests. The derivative of b² j'/j integrates to zero. -/
theorem index_eq_on_support (hj : ContDiff ℝ 2 j) (hp : ∀ t ∈ tsupport b, j t ≠ 0)
    (heq : ∀ t, deriv (deriv j) t = -K t * j t)
    (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b) :
    (∫ t : ℝ, (deriv b t) ^ 2 - K t * b t ^ 2) =
      ∫ t : ℝ, j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2 := by
  have hj' : ContDiff ℝ 1 (deriv j) := hj.deriv'
  have hj₁ : ContDiff ℝ 1 j := hj.of_le (by norm_num)
  let F := fun t ↦ b t ^ 2 * (deriv j t / j t)
  have off (t) (ht : t ∉ tsupport b) : (F =ᶠ[nhds t] fun _ ↦ 0) ∧
      (fun s ↦ b s / j s) =ᶠ[nhds t] fun _ ↦ 0 := by
    have hz := notMem_tsupport_iff_eventuallyEq.mp ht
    constructor <;> apply hz.mono <;> intro s h <;> simp [F, show b s = 0 from h]
  have hf : ContDiff ℝ 1 F := by
    refine contDiff_iff_contDiffAt.mpr fun t ↦ ?_
    by_cases ht : t ∈ tsupport b
    · exact (hb.contDiffAt.pow 2).mul (hj'.contDiffAt.div hj₁.contDiffAt (hp t ht))
    · exact contDiffAt_const.congr_of_eventuallyEq (off t ht).1
  have hfs : HasCompactSupport F :=
    (hs.comp_left (g := fun x : ℝ ↦ x ^ 2) (by simp)).mul_right
      (f' := fun t ↦ deriv j t / j t)
  have hfi : Integrable (deriv F) :=
    (hf.continuous_deriv le_rfl).integrable_of_hasCompactSupport hfs.deriv
  have hzero : ∫ t : ℝ, deriv F t = 0 :=
    integral_eq_zero_of_hasDerivAt_of_integrable
      (fun t ↦ (hf.differentiable one_ne_zero t).hasDerivAt) hfi
      (hf.continuous.integrable_of_hasCompactSupport hfs)
  have hqs : HasCompactSupport (fun t ↦ b t / j t) := by
    simp only [div_eq_mul_inv]
    exact hs.mul_right (f' := fun t ↦ (j t)⁻¹)
  have hq : ContDiff ℝ 1 (fun t ↦ b t / j t) := by
    refine contDiff_iff_contDiffAt.mpr fun t ↦ ?_
    by_cases ht : t ∈ tsupport b
    · exact hb.contDiffAt.div hj₁.contDiffAt (hp t ht)
    · exact contDiffAt_const.congr_of_eventuallyEq (off t ht).2
  have hqi : Integrable (fun t ↦ j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2) := by
    apply Continuous.integrable_of_hasCompactSupport
    · exact (hj.continuous.pow 2).mul ((hq.continuous_deriv le_rfl).pow 2)
    · exact (hqs.deriv.comp_left (g := fun x : ℝ ↦ x ^ 2) (by simp)).mul_left
        (f := fun t ↦ j t ^ 2)
  have hpt (t : ℝ) : (deriv b t) ^ 2 - K t * b t ^ 2 =
      deriv F t + j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2 := by
    by_cases ht : t ∈ tsupport b
    case neg =>
      simp [deriv_of_notMem_tsupport ht, image_eq_zero_of_notMem_tsupport ht,
        (off t ht).1.deriv_eq, (off t ht).2.deriv_eq]
    apply jacobi_square t (hp t ht) (hj₁.differentiable one_ne_zero t).hasDerivAt
      _ (hb.differentiable one_ne_zero t).hasDerivAt
    rw [← heq t]
    exact (hj'.differentiable one_ne_zero t).hasDerivAt
  simp_rw [hpt]
  rw [integral_add hfi hqi, hzero, zero_add]

theorem index_eq_of_positive_jacobi (hj : ContDiff ℝ 2 j) (hp : ∀ t, 0 < j t)
    (heq : ∀ t, deriv (deriv j) t = -K t * j t)
    (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b) :
    (∫ t : ℝ, (deriv b t) ^ 2 - K t * b t ^ 2) =
      ∫ t : ℝ, j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2 :=
  index_eq_on_support hj (fun t _ ↦ (hp t).ne') heq hb hs

/-- Start the normalized column before the compact variation. A negative
index forces it to vanish on the support itself. -/
theorem scalarReturn (hK : Continuous K) (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b)
    (hneg : (∫ t : ℝ, (deriv b t) ^ 2 - K t * b t ^ 2) < 0) :
    ∃ s, ScalarConjugate K s := by
  obtain ⟨a, ha⟩ := (show IsCompact (tsupport b) from hs).bddBelow
  have H := fundamental_of_continuous hK (a - 1)
  refine ⟨_, H.conjugate_iff.mpr ?_⟩
  by_contra! hn
  let u := scalarSolution K (a - 1) (0, 1)
  have du : Differentiable ℝ u := fun t ↦ (H.right t).1
  have eq : deriv (deriv u) = fun t ↦ -K t * u t := funext fun t ↦ (H.right t).2.deriv
  have hu : ContDiff ℝ 2 u := by
    refine (contDiff_succ_iff_deriv (n := 1)).mpr ⟨du, by simp, contDiff_one_iff_deriv.mpr
      ⟨fun t ↦ (H.right t).2.differentiableAt, ?_⟩⟩
    rw [eq]
    exact hK.neg.mul du.continuous
  rw [index_eq_on_support hu (fun t ht ↦ hn t ((sub_one_lt a).trans_le (ha ht)))
    (congrFun eq) hb hs] at hneg
  exact hneg.not_ge (integral_nonneg fun _ ↦ mul_nonneg (sq_nonneg _) (sq_nonneg _))

/-- A strict compact index inequality rules out this nonnegative transported
component, provided the Jacobi equation and nonzero Cauchy data are supplied. -/
theorem no_nonnegative_jacobi_of_negative_index (hj : ContDiff ℝ 2 j)
    (heq : ∀ t, deriv (deriv j) t = -K t * j t) (hc : ∀ t, j t = 0 → deriv j t ≠ 0)
    (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b)
    (hneg : (∫ t : ℝ, (deriv b t) ^ 2 - K t * b t ^ 2) < 0) :
    ¬ ∀ t, 0 ≤ j t := by
  intro hn
  rw [index_eq_of_positive_jacobi hj (positive_of_nonnegative_cauchy hn hc) heq hb hs] at hneg
  exact hneg.not_ge (integral_nonneg fun _ ↦ mul_nonneg (sq_nonneg _) (sq_nonneg _))

end Grassmannian.Microlocal
