module

public import Mathlib.Analysis.Complex.Isometry
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import TauCeti.Geometry.Manifold.Orientation.Preserving
import Mathlib.Analysis.Complex.OperatorNorm
import Mathlib.Analysis.Normed.Affine.MazurUlam

@[expose] public noncomputable section

open Complex TauCeti
open scoped ContDiff Manifold

namespace GrassmannianYangyang.Provider.ParallelLaw

/-- A positively oriented plane isometry without nontrivial fixed points is a translation. -/
theorem isometry_eq_add_of_preserving {ι : Type*} [Fintype ι]
    (o : Manifold.Orientation 𝓘(ℝ, ℂ) ℂ ι) (f : ℂ ≃ᵢ ℂ)
    (ho : Manifold.Orientation.IsOrientationPreservingAt o o f 0)
    (hfixed : ∀ z, f z = z → ∀ w, f w = w) (z : ℂ) : f z = z + f 0 := by
  let L := f.toRealLinearIsometryEquiv
  have hformula (w : ℂ) : f w = L w + f 0 := by
    rw [IsometryEquiv.toRealLinearIsometryEquiv_apply, sub_add_cancel]
  have hder : fderiv ℝ f (0 : ℂ) = L.toContinuousLinearEquiv.toContinuousLinearMap := by
    have h := (L.toContinuousLinearEquiv.toContinuousLinearMap.hasFDerivAt (x := 0)).add_const (f 0)
    exact (h.congr_of_eventuallyEq (Filter.Eventually.of_forall hformula)).fderiv
  obtain ⟨a, ha | ha⟩ := linear_isometry_complex L
  · by_cases hone : (a : ℂ) = 1
    · simpa [ha, rotation_apply, hone] using hformula z
    · let p := f 0 / (1 - (a : ℂ))
      have hp : (1 - (a : ℂ)) * p = f 0 := by
        rw [mul_comm, div_mul_cancel₀ _ (sub_ne_zero.mpr (Ne.symm hone))]
      have hfix : f p = p := by
        rw [hformula, ha, rotation_apply]
        rw [sub_mul, one_mul] at hp
        linear_combination -hp
      rw [hfixed p hfix z, hfixed p hfix 0, add_zero]
  · have hneg : (fderiv ℝ f (0 : ℂ)).det < 0 := by
      rw [hder, ha]
      change LinearMap.det (((rotation a).toLinearEquiv : ℂ →ₗ[ℝ] ℂ).comp
        (conjLIE.toLinearEquiv : ℂ →ₗ[ℝ] ℂ)) < 0
      rw [LinearMap.det_comp, det_rotation, Complex.det_conjLIE]
      norm_num
    exact False.elim
      (Manifold.Orientation.not_isOrientationPreservingAt_and_isOrientationReversingAt o o f 0
        ⟨ho, Manifold.Orientation.isOrientationReversingAt_of_det_fderiv_neg o hneg⟩)

end GrassmannianYangyang.Provider.ParallelLaw
