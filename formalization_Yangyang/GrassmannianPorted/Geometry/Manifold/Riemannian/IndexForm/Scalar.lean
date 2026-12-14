-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/IndexForm/Scalar.lean (last changed d40ad8a47, sha256 81a0898a9a5952eda9194a9b06ada9fb8a016ba2e9f7391d54db75cdc695b7d4).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.Calculus.Deriv.Pow

/-!
# The scalar Jacobi equation and the index form on the real line

Here K is curvature along a parameterized geodesic. The argument uses only the
scalar equation on the parameter line and the compact support of the test.
-/

public section

open MeasureTheory

namespace GrassmannianEquidistribution.Microlocal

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
theorem index_eq_of_positive_jacobi (hj : ContDiff ℝ 2 j) (hp : ∀ t, 0 < j t)
    (heq : ∀ t, deriv (deriv j) t = -K t * j t)
    (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b) :
    (∫ t : ℝ, (deriv b t) ^ 2 - K t * b t ^ 2) =
      ∫ t : ℝ, j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2 := by
  have hj' : ContDiff ℝ 1 (deriv j) := hj.deriv'
  have hj₁ : ContDiff ℝ 1 j := hj.of_le (by norm_num)
  have hne : ∀ t, j t ≠ 0 := fun t ↦ (hp t).ne'
  let F := fun t ↦ b t ^ 2 * (deriv j t / j t)
  have hf : ContDiff ℝ 1 F := (hb.pow 2).mul (hj'.div hj₁ hne)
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
  have hq : ContDiff ℝ 1 (fun t ↦ b t / j t) := hb.div hj₁ hne
  have hqi : Integrable (fun t ↦ j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2) := by
    apply Continuous.integrable_of_hasCompactSupport
    · exact (hj.continuous.pow 2).mul ((hq.continuous_deriv le_rfl).pow 2)
    · exact (hqs.deriv.comp_left (g := fun x : ℝ ↦ x ^ 2) (by simp)).mul_left
        (f := fun t ↦ j t ^ 2)
  have hpt (t : ℝ) : (deriv b t) ^ 2 - K t * b t ^ 2 =
      deriv F t + j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2 := by
    apply jacobi_square t (hne t) (hj₁.differentiable one_ne_zero t).hasDerivAt
      _ (hb.differentiable one_ne_zero t).hasDerivAt
    rw [← heq t]
    exact (hj'.differentiable one_ne_zero t).hasDerivAt
  simp_rw [hpt]
  rw [integral_add hfi hqi, hzero, zero_add]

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

end GrassmannianEquidistribution.Microlocal
