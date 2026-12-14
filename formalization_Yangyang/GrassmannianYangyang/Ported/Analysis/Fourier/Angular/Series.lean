-- Ported from formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Series.lean (last changed d40ad8a472, sha256 003b8bc5b8402475934fdbcf3c0cae63c4fd9c14e643b53e6eef2210661f3a5c).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Fourier.Angular.Expansion
public import GrassmannianYangyang.Ported.Analysis.Fourier.Angular.SeriesPrimitive

/-!
# Constructing a positive-mode distribution

A uniformly essentially bounded measurable family of coefficients defines a
distribution by two angular derivatives. In volume coordinates its action is
the positive-mode series on every complex test, without any pointwise
convergence requirement on that series.
-/

@[expose] public section

noncomputable section

open Filter Set MeasureTheory LineDeriv TopologicalSpace
open scoped Distributions

namespace GrassmannianEquidistribution.Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {Ω : Opens E} {e : (B × ℝ) ≃L[ℝ] E}
  {a : ℕ → B → ℂ} {A : ℝ}

def angularTerm (e : (B × ℝ) ≃L[ℝ] E) (a : ℕ → B → ℂ) (k : ℕ) (z : E) : ℂ :=
  a k (baseCoord e z) * mode k (angleCoord e z)

def angularSeries (Ω : Opens E) (e : (B × ℝ) ≃L[ℝ] E) (a : ℕ → B → ℂ) : 𝓓'(Ω, ℂ) :=
  modeDistribution Ω (e (0, 1)) (angularTerm e a)

private theorem base_quasi (he : MeasurePreserving e volume volume) :
    QuasiMeasurePreserving (baseCoord e) volume volume := by
  have hi : MeasurePreserving e.symm volume volume :=
    MeasurePreserving.symm e.toHomeomorph.toMeasurableEquiv he
  exact Measure.quasiMeasurePreserving_fst.comp hi.quasiMeasurePreserving

theorem angularTerm_measurable (he : MeasurePreserving e volume volume)
    (hm : ∀ k, AEStronglyMeasurable (a k) volume) (k : ℕ) :
    AEStronglyMeasurable (angularTerm e a k) volume := by
  have hc : Continuous (fun z ↦ mode k (angleCoord e z)) := by unfold mode; fun_prop
  exact ((hm k).comp_quasiMeasurePreserving (base_quasi he)).mul hc.aestronglyMeasurable

theorem angularTerm_bound (he : MeasurePreserving e volume volume)
    (hb : ∀ k, ∀ᵐ x ∂volume, ‖a k x‖ ≤ A) (k : ℕ) :
    ∀ᵐ z ∂volume, ‖angularTerm e a k z‖ ≤ A := by
  filter_upwards [(base_quasi he).ae (hb k)] with z hz
  simpa [angularTerm] using hz

theorem angularTerm_integral (he : MeasurePreserving e volume volume)
    (hm : ∀ k, AEStronglyMeasurable (a k) volume)
    (hb : ∀ k, ∀ᵐ x ∂volume, ‖a k x‖ ≤ A) (k : ℕ) (φ : 𝓓(Ω, ℂ)) :
    (∫ z, angularTerm e a k z * φ z) =
      ∫ x : B, a k x * ∫ t, mode k t * φ (e (x, t)) := by
  have hi : Integrable (fun z ↦ angularTerm e a k z * φ z) := by
    refine ((φ.continuous.integrable_of_hasCompactSupport φ.hasCompactSupport).norm.const_mul
      A).mono' ((angularTerm_measurable he hm k).mul φ.continuous.aestronglyMeasurable) ?_
    filter_upwards [angularTerm_bound he hb k] with z hz
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_right hz (norm_nonneg _)
  have hi' := he.integrable_comp_of_integrable hi
  rw [← he.integral_comp e.toHomeomorph.measurableEmbedding, Measure.volume_eq_prod]
  rw [Measure.volume_eq_prod] at hi'
  have hi'' : Integrable (fun z : B × ℝ ↦ angularTerm e a k (e z) * φ (e z))
      (volume.prod volume) := hi'
  rw [integral_prod _ hi'']
  simp only [angularTerm, baseCoord_apply, angleCoord_apply, mul_assoc,
    integral_const_mul]

theorem hasSum_angularSeries (he : MeasurePreserving e volume volume)
    (hm : ∀ k, AEStronglyMeasurable (a k) volume)
    (hb : ∀ k, ∀ᵐ x ∂volume, ‖a k x‖ ≤ A) (φ : 𝓓(Ω, ℂ)) :
    HasSum (fun k ↦ ∫ z, angularTerm e a k z * φ z)
      ((angularSeries Ω e a).complexPairing φ) := by
  have hm' := angularTerm_measurable he hm
  have hb' := angularTerm_bound he hb
  refine (modeDistribution_pairing hm' hb' (e (0, 1)) φ).congr_fun (fun k ↦ ?_)
  rw [angularTerm_integral he hm hb, angularTerm_integral he hm hb, ← integral_const_mul]
  refine integral_congr_ae (.of_forall fun x ↦ ?_)
  dsimp only
  rw [mul_left_comm (primitiveWeight k), integral_mode_second_vertical]

theorem angularSeries_expansion (Ω : Opens E) (he : MeasurePreserving e volume volume)
    (hm : ∀ k, AEStronglyMeasurable (a k) volume) (hA : 0 ≤ A)
    (hb : ∀ k, ∀ᵐ x ∂volume, ‖a k x‖ ≤ A) :
    HasPositiveAngularExpansion (angularSeries Ω e a) e a := by
  refine ⟨hm, fun _ _ _ ↦ ⟨A, hA, fun k ↦ (hb k).mono fun _ h _ ↦ h⟩, fun φ ↦ ?_⟩
  exact (hasSum_angularSeries he hm hb φ).congr_fun
    (fun k ↦ (angularTerm_integral he hm hb k φ).symm)

end GrassmannianEquidistribution.Microlocal
