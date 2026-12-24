module

public import Grassmannian.Geometry.Jacobi.Fundamental
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-! A forcing supported on a prescribed interior time interval realizes any
endpoint data of the scalar normal equation. -/

@[expose] public noncomputable section

open Filter Set
open scoped ContDiff Topology

namespace Grassmannian

private theorem smooth_deriv {f : ℝ → ℝ} (hf : ContDiff ℝ ∞ f) :
    ContDiff ℝ ∞ (deriv f) :=
  contDiff_infty.mpr fun n ↦
    ((contDiff_succ_iff_deriv (n := n)).mp (hf.of_le (by
      rw [← Nat.cast_succ]
      exact_mod_cast le_top))).2.2

private theorem Jacobi.contDiff_of_smooth_coefficient {K j : ℝ → ℝ}
    (hj : Jacobi K j) (hK : ContDiff ℝ ∞ K) : ContDiff ℝ ∞ j := by
  have hderiv : deriv (deriv j) = fun t ↦ -K t * j t := funext fun t ↦ (hj t).2.deriv
  have hs (n : ℕ) : ContDiff ℝ n j ∧ ContDiff ℝ n (deriv j) := by
    induction n with
    | zero =>
      exact ⟨contDiff_zero.mpr (continuous_iff_continuousAt.mpr fun t ↦ (hj t).1.continuousAt),
        contDiff_zero.mpr (continuous_iff_continuousAt.mpr fun t ↦ (hj t).2.continuousAt)⟩
    | succ n ih =>
      simp only [Nat.cast_succ, contDiff_succ_iff_deriv]
      refine ⟨⟨fun t ↦ (hj t).1, by simp, ih.2⟩,
        ⟨fun t ↦ (hj t).2.differentiableAt, by simp, ?_⟩⟩
      rw [hderiv]
      exact ((hK.of_le (by exact_mod_cast le_top)).neg.mul ih.1)
  exact contDiff_infty.mpr fun n ↦ (hs n).1

/-- Forcing the scalar Jacobi equation on an interior subarc can prescribe
both the normal displacement and the normal velocity at the endpoint.
Cut off a homogeneous solution prescribed at the endpoint, then use its
inhomogeneous term as the forcing. -/
theorem exists_forced_jacobi_endpoint {K : ℝ → ℝ} (hK : ContDiff ℝ ∞ K)
    {a b T : ℝ} (ha : 0 < a) (hab : a < b) (hb : b < T) (v : ℝ × ℝ) :
    ∃ (ρ j : ℝ → ℝ), ContDiff ℝ ∞ ρ ∧ tsupport ρ ⊆ Icc a b ∧
      ContDiff ℝ ∞ j ∧ j 0 = 0 ∧ deriv j 0 = 0 ∧
      j T = v.1 ∧ deriv j T = v.2 ∧
      ∀ t, deriv (deriv j) t + K t * j t = ρ t := by
  let u := scalarSolution K T v
  obtain ⟨hu, huT, hduT⟩ := scalarSolution_data hK.continuous T v
  let χ := fun t : ℝ ↦ Real.smoothTransition ((t - a) / (b - a))
  let j := fun t ↦ χ t * u t
  let ρ := fun t ↦ deriv (deriv j) t + K t * j t
  have hχ : ContDiff ℝ ∞ χ := Real.smoothTransition.contDiff.comp
    ((contDiff_id.sub contDiff_const).div_const _)
  have hj : ContDiff ℝ ∞ j := hχ.mul (hu.contDiff_of_smooth_coefficient hK)
  have hj' : ContDiff ℝ ∞ (deriv j) := smooth_deriv hj
  have hj'' : ContDiff ℝ ∞ (deriv (deriv j)) := smooth_deriv hj'
  have hρ : ContDiff ℝ ∞ ρ := hj''.add (hK.mul hj)
  have hleft (t : ℝ) (ht : t < a) : j =ᶠ[𝓝 t] fun _ ↦ 0 := by
    filter_upwards [Iio_mem_nhds ht] with s hs
    have hz : χ s = 0 := Real.smoothTransition.zero_of_nonpos
      (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hs.le) (sub_nonneg.mpr hab.le))
    simp [j, hz]
  have hright (t : ℝ) (ht : b < t) : j =ᶠ[𝓝 t] u := by
    filter_upwards [Ioi_mem_nhds ht] with s hs
    have hz : χ s = 1 := Real.smoothTransition.one_of_one_le
      ((le_div_iff₀ (sub_pos.mpr hab)).mpr (by linarith [show b < s from hs]))
    simp [j, hz]
  refine ⟨ρ, j, hρ, ?_, hj, (hleft 0 ha).eq_of_nhds, ?_, ?_, ?_, fun _ ↦ rfl⟩
  · apply closure_minimal _ isClosed_Icc
    intro t ht
    by_contra htab
    apply ht
    rcases lt_or_gt_of_ne (show t ≠ a by rintro rfl; exact htab ⟨le_rfl, hab.le⟩) with h | h
    · have he := hleft t h
      simp [ρ, he.eq_of_nhds, he.deriv.deriv.eq_of_nhds]
    · have hbt : b < t := lt_of_not_ge fun htb ↦ htab ⟨h.le, htb⟩
      have he := hright t hbt
      change deriv (deriv j) t + K t * j t = 0
      rw [he.eq_of_nhds, he.deriv.deriv.eq_of_nhds]
      change deriv (deriv u) t + K t * u t = 0
      rw [(hu t).2.deriv]
      ring
  · simpa using (hleft 0 ha).deriv.eq_of_nhds
  · exact (hright T hb).eq_of_nhds.trans huT
  · exact (hright T hb).deriv.eq_of_nhds.trans hduT

end Grassmannian
