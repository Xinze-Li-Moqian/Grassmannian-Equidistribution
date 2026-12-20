module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.AbsolutelyContinuousFun

/-!
# Scalar variation of an asymptotically constant sequence

For one-sided estimates on orbit averages, no common collection of test functions
is necessary. If the normalized spectral quantities at two parameter values have
the same limit, the derivative cannot be uniformly negative on a full measure set
between them. Neither convergence of derivatives nor a uniform Lipschitz constant
is required.
-/

@[expose] public noncomputable section

open Filter Set MeasureTheory
open scoped Topology NNReal

namespace Grassmannian

/-- A weighted mean cannot exceed every summand. -/
theorem exists_ge_weighted_mean {ι : Type*} {s : Finset ι} {w v : ι → ℝ}
    (hw : ∀ i ∈ s, 0 ≤ w i) (hm : 0 < ∑ i ∈ s, w i) :
    ∃ i ∈ s, (∑ j ∈ s, w j * v j) / (∑ j ∈ s, w j) ≤ v i := by
  have hs : s.Nonempty := by
    by_contra! h
    simp [h] at hm
  obtain ⟨i, hi, hmax⟩ := s.exists_max_image v hs
  refine ⟨i, hi, (div_le_iff₀ hm).mpr ?_⟩
  rw [mul_comm, Finset.sum_mul]
  exact Finset.sum_le_sum fun j hj ↦ mul_le_mul_of_nonneg_left (hmax j hj) (hw j hj)

/-- The parameter may also be required to meet any condition imposed almost
everywhere at differentiability points, possibly depending on the index. -/
theorem exists_derivative_gt_of_endpoint_limit {a b ε : ℝ} (hab : a < b) (hε : 0 < ε)
    {W : ℕ → ℝ → ℝ} (hW : ∀ n, ∃ C : ℝ≥0, LipschitzOnWith C (W n) (Icc a b))
    (hlim : Tendsto (fun n ↦ W n b - W n a) atTop (𝓝 0))
    {P : ℕ → ℝ → Prop}
    (hP : ∀ n, ∀ᵐ t ∂volume.restrict (Ioo a b), DifferentiableAt ℝ (W n) t → P n t) :
    ∀ᶠ n in atTop, ∃ t ∈ Ioo a b, DifferentiableAt ℝ (W n) t ∧ P n t ∧
      -ε < deriv (W n) t := by
  have hn : (b - a) * -ε < 0 := mul_neg_of_pos_of_neg (sub_pos.mpr hab) (neg_lt_zero.mpr hε)
  filter_upwards [hlim.eventually (lt_mem_nhds hn)] with n hn'
  obtain ⟨C, hC⟩ := hW n
  have hac : AbsolutelyContinuousOnInterval (W n) a b :=
    LipschitzOnWith.absolutelyContinuousOnInterval (K := C) (by rwa [uIcc_of_le hab.le])
  by_contra! h
  have hder : deriv (W n) ≤ᵐ[volume.restrict (Icc a b)] fun _ ↦ -ε := by
    rw [← Measure.restrict_congr_set Ioo_ae_eq_Icc]
    filter_upwards [hP n, ae_restrict_of_ae hac.ae_differentiableAt,
      ae_restrict_mem measurableSet_Ioo] with t ht hd ht'
    have hd' := hd (by rw [uIcc_of_le hab.le]; exact Ioo_subset_Icc_self ht')
    exact h t ht' hd' (ht hd')
  have hint := intervalIntegral.integral_mono_ae_restrict hab.le hac.intervalIntegrable_deriv
    intervalIntegrable_const hder
  rw [hac.integral_deriv_eq_sub, intervalIntegral.integral_const, smul_eq_mul] at hint
  exact hn'.not_ge hint

end Grassmannian
