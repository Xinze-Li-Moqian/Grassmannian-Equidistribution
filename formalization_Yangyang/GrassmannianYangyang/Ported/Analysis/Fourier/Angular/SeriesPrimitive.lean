-- Ported from formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/SeriesPrimitive.lean (last changed d40ad8a47, sha256 b04b94eb8eb6b890a584fbff833a68a4fe46c1e53798f4db95ba4ca88e2ff621).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Fourier.Angular.ModeCalculus
public import TauCeti.Analysis.Distribution.ComplexPairing

/-!
# The second primitive of a bounded series of modes

The primitive converges absolutely almost everywhere. We integrate
against a compact test before undoing the two angular integrations.
-/

@[expose] public section

noncomputable section

open Filter Set MeasureTheory LineDeriv TopologicalSpace Distribution
open scoped Distributions

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} {f : ℕ → E → ℂ} {A : ℝ}

def seriesPrimitive (f : ℕ → E → ℂ) (z : E) : ℂ := ∑' k, primitiveWeight k * f k z

private theorem bound_series {z : E} (h : ∀ k, ‖f k z‖ ≤ A) :
    Summable (fun k ↦ primitiveWeight k * f k z) ∧
    ‖seriesPrimitive f z‖ ≤ ∑' k, ‖primitiveWeight k‖ * A := by
  have hs := summable_primitiveWeight.mul_right A
  have hb (k : ℕ) : ‖primitiveWeight k * f k z‖ ≤ ‖primitiveWeight k‖ * A := by
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_left (h k) (norm_nonneg _)
  have hu := hs.of_norm_bounded hb
  exact ⟨hu, (norm_tsum_le_tsum_norm hu.norm).trans (hu.norm.tsum_le_tsum hb hs)⟩

variable [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {Ω : Opens E}

theorem locallyIntegrable_seriesPrimitive (hm : ∀ k, AEStronglyMeasurable (f k) volume)
    (hb : ∀ k, ∀ᵐ z ∂volume, ‖f k z‖ ≤ A) :
    LocallyIntegrable (seriesPrimitive f) volume := by
  let C := ∑' k, ‖primitiveWeight k‖ * A
  refine (locallyIntegrable_const C).mono
    (AEStronglyMeasurable.tsum fun k ↦ (hm k).const_mul (primitiveWeight k)) ?_
  filter_upwards [ae_all_iff.mpr hb] with z hz
  exact (bound_series hz).2.trans (Real.le_norm_self _)

theorem seriesPrimitive_pairing (hm : ∀ k, AEStronglyMeasurable (f k) volume)
    (hb : ∀ k, ∀ᵐ z ∂volume, ‖f k z‖ ≤ A) (φ : 𝓓(Ω, ℂ)) :
    HasSum (fun k ↦ primitiveWeight k * ∫ z, f k z * φ z)
      ((ofFun Ω (seriesPrimitive f) volume ⊤).complexPairing φ) := by
  rw [complexPairing_ofFun ((locallyIntegrable_seriesPrimitive hm hb).locallyIntegrableOn _)]
  let D := fun k z ↦ ‖φ z‖ * (‖primitiveWeight k‖ * A)
  let F := fun k z ↦ φ z * (primitiveWeight k * f k z)
  have hi : Integrable (fun z ↦ ∑' k, D k z) := by
    simp only [D, tsum_mul_left]
    exact (φ.continuous.integrable_of_hasCompactSupport φ.hasCompactSupport).norm.mul_const _
  have hm' (k) : AEStronglyMeasurable (F k) volume :=
    φ.continuous.aestronglyMeasurable.mul ((hm k).const_mul _)
  have hb' (k) : ∀ᵐ z ∂volume, ‖F k z‖ ≤ D k z := by
    filter_upwards [hb k] with z hz
    simp only [F, D, norm_mul]
    gcongr
  have hs : ∀ᵐ z ∂(volume : Measure E), Summable (fun k ↦ D k z) :=
    .of_forall fun z ↦ (summable_primitiveWeight.mul_right A).mul_left (‖φ z‖)
  have he : ∀ᵐ z ∂volume, HasSum (fun k ↦ F k z) (φ z * seriesPrimitive f z) := by
    filter_upwards [ae_all_iff.mpr hb] with z hz
    exact (bound_series hz).1.hasSum.mul_left _
  refine (hasSum_integral_of_dominated_convergence D hm' hb' hs hi he).congr_fun fun k ↦ ?_
  rw [← integral_const_mul]
  refine integral_congr_ae (.of_forall fun z ↦ ?_)
  simp [F, mul_comm, mul_left_comm, mul_assoc]

/-- A distribution defined without assuming convergence of the original
series, by taking a second derivative of its primitive. -/
def modeDistribution (Ω : Opens E) (V : E) (f : ℕ → E → ℂ) : 𝓓'(Ω, ℂ) :=
  ∂_{V} (∂_{V} (ofFun Ω (seriesPrimitive f) volume ⊤))

theorem modeDistribution_pairing (hm : ∀ k, AEStronglyMeasurable (f k) volume)
    (hb : ∀ k, ∀ᵐ z ∂volume, ‖f k z‖ ≤ A) (V : E) (φ : 𝓓(Ω, ℂ)) :
    HasSum (fun k ↦ primitiveWeight k * ∫ z, f k z * (∂_{V} (∂_{V} φ)) z)
      ((modeDistribution Ω V f).complexPairing φ) := by
  rw [modeDistribution, complexPairing_lineDerivOp, complexPairing_lineDerivOp, neg_neg]
  exact seriesPrimitive_pairing hm hb _

end GrassmannianEquidistribution.Microlocal
