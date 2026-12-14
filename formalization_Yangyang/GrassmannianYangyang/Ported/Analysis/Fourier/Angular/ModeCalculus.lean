-- Ported from formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/ModeCalculus.lean (last changed d40ad8a47, sha256 cc0af5a64b1917f30a538634b887b460ff40e10ba32128a9ac560c4481f2300d).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Fourier.Angular.Transform
public import GrassmannianYangyang.Ported.Analysis.Normed.Module.ProductCoordinates
public import TauCeti.Analysis.Distribution.TestFunction.LineDeriv
import Mathlib.Analysis.Fourier.FourierTransformDeriv
import Mathlib.Analysis.PSeries

/-!
# Two angular integrations by parts

For k starting at zero, mode k has frequency k+1. Its second primitive
has coefficient −(k+1)⁻². The sum of the norms of these multipliers is
finite, which lets us construct distributions from bounded coefficients.
-/

@[expose] public section

noncomputable section

open Filter Complex Set MeasureTheory LineDeriv TopologicalSpace
open scoped Distributions ContDiff FourierTransform

namespace GrassmannianEquidistribution.Microlocal

def mode (k : ℕ) (t : ℝ) : ℂ := exp (I * ((k : ℂ) + 1) * t)

def primitiveWeight (k : ℕ) : ℂ := -(((k : ℂ) + 1) ^ 2)⁻¹

@[simp] theorem norm_mode (k : ℕ) (t : ℝ) : ‖mode k t‖ = 1 := by
  rw [mode, mul_assoc, ← ofReal_natCast, ← ofReal_one, ← ofReal_add, ← ofReal_mul,
    norm_exp_I_mul_ofReal]

theorem summable_primitiveWeight : Summable fun k ↦ ‖primitiveWeight k‖ := by
  have h := (summable_nat_add_iff 1).mpr (Real.summable_nat_pow_inv.mpr (show 1 < 2 by decide))
  exact h.congr fun k ↦ by
    simp only [primitiveWeight, norm_neg, norm_inv, norm_pow]
    rw [← ofReal_natCast, ← ofReal_one, ← ofReal_add, norm_real, Real.norm_eq_abs,
      abs_of_nonneg (by positivity)]
    push_cast
    rfl

private theorem integral_mode_deriv (k : ℕ) (φ : 𝓓((⊤ : Opens ℝ), ℂ)) :
    (∫ t, mode k t * ∂_{(1 : ℝ)} φ t) =
      (-I * ((k : ℂ) + 1)) * ∫ t, mode k t * φ t := by
  have h (ψ : 𝓓((⊤ : Opens ℝ), ℂ)) :
      (∫ t, mode k t * ψ t) = angularFourier ψ (-((k : ℝ) + 1)) := by
    rw [angularFourier_eq_integral]
    refine integral_congr_ae (.of_forall fun t ↦ ?_)
    simp only [mode, ofReal_neg, ofReal_add, ofReal_natCast, ofReal_one, neg_mul_neg]
  have he : (⇑(∂_{(1 : ℝ)} φ : 𝓓((⊤ : Opens ℝ), ℂ))) = deriv φ :=
    funext fun t ↦ TestFunction.lineDerivOp_one_apply_eq_deriv φ t
  have hi := ((∂_{(1 : ℝ)} φ).continuous.integrable_of_hasCompactSupport
    (μ := volume) (∂_{(1 : ℝ)} φ).hasCompactSupport)
  rw [he] at hi
  rw [h, h, he, angularFourier, Real.fourier_deriv
    (φ.continuous.integrable_of_hasCompactSupport φ.hasCompactSupport)
    (φ.contDiff.differentiable (by simp)) hi, angularFourier]
  simp only [smul_eq_mul]
  congr 1
  push_cast
  have hp : (Real.pi : ℂ) ≠ 0 := ofReal_ne_zero.mpr Real.pi_ne_zero
  field_simp

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E] {Ω : Opens E}

private def sliceAngle (e : (B × ℝ) ≃L[ℝ] E) (φ : 𝓓(Ω, ℂ)) (x : B) :
    𝓓((⊤ : Opens ℝ), ℂ) := by
  refine ⟨fun t ↦ φ (e (x, t)), φ.contDiff.comp
    (e.contDiff.comp (contDiff_const.prodMk contDiff_id)), ?_, Set.subset_univ _⟩
  have hc := φ.hasCompactSupport.isCompact.image (angleCoord e).continuous
  apply hc.of_isClosed_subset (isClosed_tsupport _)
  apply closure_minimal _ hc.isClosed
  intro t ht
  exact ⟨e (x, t), subset_tsupport φ ht, angleCoord_apply e x t⟩

private theorem sliceAngle_derivative (e : (B × ℝ) ≃L[ℝ] E) (φ : 𝓓(Ω, ℂ)) (x : B) :
    sliceAngle e (∂_{e (0, 1)} φ) x = ∂_{(1 : ℝ)} (sliceAngle e φ x) := by
  ext t
  have h : HasDerivAt (fun y ↦ e (x, y)) (e (0, 1)) t :=
    (e.hasFDerivAt.comp t ((hasFDerivAt_const x t).prodMk (hasFDerivAt_id t))).hasDerivAt
  have hh := ((φ.contDiff.differentiable (by simp) _).hasFDerivAt.comp_hasDerivAt t h).deriv
  rw [TestFunction.lineDerivOp_one_apply_eq_deriv]
  change (∂_{e (0, 1)} φ) (e (x, t)) = _
  rw [TestFunction.lineDerivOp_apply_eq_fderiv]
  exact hh.symm

/-- The vertical derivative is the derivative along the angle line
even if the coordinate identification is not an isometry. -/
theorem integral_mode_second_vertical (e : (B × ℝ) ≃L[ℝ] E)
    (φ : 𝓓(Ω, ℂ)) (k : ℕ) (x : B) :
    primitiveWeight k * (∫ t, mode k t * (∂_{e (0, 1)} (∂_{e (0, 1)} φ)) (e (x, t))) =
      ∫ t, mode k t * φ (e (x, t)) := by
  change primitiveWeight k * (∫ t, mode k t *
    sliceAngle e (∂_{e (0, 1)} (∂_{e (0, 1)} φ)) x t) = ∫ t, mode k t * sliceAngle e φ x t
  rw [sliceAngle_derivative, sliceAngle_derivative, integral_mode_deriv, integral_mode_deriv,
    primitiveWeight, ← mul_assoc, ← mul_assoc, mul_assoc (-(_ : ℂ)⁻¹), ← pow_two, mul_pow,
    neg_sq, I_sq]
  have hk : (k : ℂ) + 1 ≠ 0 := by exact_mod_cast (Nat.succ_ne_zero k)
  field_simp

end GrassmannianEquidistribution.Microlocal
