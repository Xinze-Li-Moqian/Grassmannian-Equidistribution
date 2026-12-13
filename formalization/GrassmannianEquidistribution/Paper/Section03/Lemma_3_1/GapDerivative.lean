module

public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Boundary
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-!
# The strict sign in the support gap (`lem:support`, `eq:gap`)

For each angular probability separately we differentiate the boundary
integral at *every* point of the open gap, even when the probability on
the complementary arc is singular.
-/

@[expose] public noncomputable section

open MeasureTheory Real
open scoped ComplexConjugate

namespace GrassmannianEquidistribution

local notation "Θ" => AddCircle (2 * π)

open Set Filter
open scoped Topology

theorem measurable_radialHerglotz (r : ℝ) : Measurable (radialHerglotz r) := by
  simp_rw [show radialHerglotz r =
      fun t ↦ (1 + r * angularVector t) / (1 - r * angularVector t) from
    funext (radialHerglotz_eq r)]
  fun_prop

theorem hasDerivAt_herglotz_boundary (t : ℝ) (φ : Θ) (h : (t : Θ) ≠ φ) :
    HasDerivAt (fun s : ℝ ↦ radialHerglotz 1 ((s : Θ) - φ))
      (angularHerglotzDerivative 1 1 ((t : Θ) - φ)) t := by
  let θ := (t : Θ) - φ
  let f := fun s : ℝ ↦ radialHerglotz 1 (θ + (s : Θ))
  have hd : DifferentiableAt ℝ f 0 := by
    unfold f
    simp_rw [radialHerglotz_eq, angularVector_add, angularVector_coe]
    refine DifferentiableAt.div (by fun_prop) (by fun_prop) ?_
    simpa using sub_ne_zero.mpr
      (radial_off_diagonal (r := 1) zero_le_one (sub_ne_zero.mpr h)).symm
  have he : HasDerivAt f (angularHerglotzDerivative 1 1 θ) (t - t) := by
    rw [sub_self, angularHerglotzDerivative, iteratedDeriv_one]
    exact hd.hasDerivAt
  have ef : (fun s ↦ f (s - t)) =
      (fun s : ℝ ↦ radialHerglotz 1 ((s : Θ) - φ)) := by
    funext s
    unfold f θ
    rw [AddCircle.coe_sub]
    congr 1
    abel
  rw [← ef]
  exact he.comp_sub_const t t

variable {J : Set Θ} {ν : Measure Θ} [IsProbabilityMeasure ν]

theorem boundary_herglotz_derivative (hJ : IsOpen J) (hν : ∀ᵐ φ ∂ν, φ ∉ J)
    {t : ℝ} (ht : (t : Θ) ∈ J) :
    Integrable (fun φ ↦ angularHerglotzDerivative 1 1 ((t : Θ) - φ)) ν ∧
      HasDerivAt (fun s : ℝ ↦ ∫ φ, radialHerglotz 1 ((s : Θ) - φ) ∂ν)
        (∫ φ, angularHerglotzDerivative 1 1 ((t : Θ) - φ) ∂ν) t := by
  obtain ⟨K, hK, hθ, hKJ⟩ := exists_compact_subset hJ ht
  have hθ' := interior_subset hθ
  have he : (1 : ℝ) ∈ Icc 0 1 := ⟨zero_le_one, le_rfl⟩
  obtain ⟨C, hC⟩ := bounded_herglotz_on_gap hJ hK hKJ 1
  obtain ⟨C₀, hC₀⟩ := bounded_herglotz_on_gap hJ hK hKJ 0
  have hs : {s : ℝ | (s : Θ) ∈ K} ∈ 𝓝 t :=
    (AddCircle.continuous_mk' (2 * π)).continuousAt.preimage_mem_nhds
      (mem_interior_iff_mem_nhds.mp hθ)
  have hm (s : ℝ) : Measurable (fun φ ↦ radialHerglotz 1 ((s : Θ) - φ)) :=
    (measurable_radialHerglotz 1).comp (by fun_prop)
  refine hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := ν)
    (F := fun s : ℝ ↦ fun φ ↦ radialHerglotz 1 ((s : Θ) - φ))
    (F' := fun s : ℝ ↦ fun φ ↦ angularHerglotzDerivative 1 1 ((s : Θ) - φ))
    hs (Eventually.of_forall fun s ↦ (hm s).aestronglyMeasurable) ?_ ?_
    (hν.mono fun φ hφ x hx ↦ hC 1 he _ hx φ hφ)
    (integrable_const C) ?_
  · apply Integrable.of_bound (hm t).aestronglyMeasurable C₀
    filter_upwards [hν] with φ hφ
    exact (angularHerglotzDerivative_zero 1 ((t : Θ) - φ)) ▸
      hC₀ 1 he _ hθ' φ hφ
  · have hc : ContinuousOn (fun φ ↦ angularHerglotzDerivative 1 1 ((t : Θ) - φ)) Jᶜ := by
      refine (continuousOn_herglotz_on_gap hKJ 1).comp
        (f := fun φ ↦ ((1 : ℝ), (t : Θ), φ)) (by fun_prop) ?_
      exact fun _ h ↦ ⟨he, hθ', h⟩
    have ha := hc.aestronglyMeasurable (μ := ν) hJ.measurableSet.compl
    rwa [Measure.restrict_eq_self_of_ae_mem (show ∀ᵐ φ ∂ν, φ ∈ Jᶜ from hν)] at ha
  · filter_upwards [hν] with φ hφ
    exact fun x hx ↦ hasDerivAt_herglotz_boundary x φ (fun e ↦ hφ (e ▸ hKJ hx))

/-- The boundary derivative has a sign independent of the angular law. -/
theorem im_herglotz_derivative_le (hJ : IsOpen J) (hν : ∀ᵐ φ ∂ν, φ ∉ J)
    {t : ℝ} (ht : (t : Θ) ∈ J) :
    (deriv (fun s : ℝ ↦ ∫ φ, radialHerglotz 1 ((s : Θ) - φ) ∂ν) t).im ≤ -(1 / 2) := by
  obtain ⟨hi, hd⟩ := boundary_herglotz_derivative hJ hν ht
  rw [hd.deriv]
  rw [← Complex.imCLM_apply, ← Complex.imCLM.integral_comp_comm hi]
  have h := integral_mono_ae (Complex.imCLM.integrable_comp hi) (integrable_const (-(1 / 2) : ℝ))
    (hν.mono fun φ hφ ↦ angularHerglotzDerivative_le (sub_ne_zero.mpr
      (show (t : Θ) ≠ φ from fun e ↦ hφ (e ▸ ht))))
  simpa only [integral_const, probReal_univ, one_smul] using h

end GrassmannianEquidistribution
