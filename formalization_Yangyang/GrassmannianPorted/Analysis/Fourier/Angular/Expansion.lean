-- Ported from formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Expansion.lean (last changed d40ad8a47, sha256 2241dcf1036884d68ad26dff6e1a2ad0dadb5b25e8747167bb97a9bed31e533e).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Analysis.Distribution.ComplexPairing

/-!
# Distributional expansion in strictly positive angular frequencies
-/

@[expose] public section

noncomputable section

open Complex MeasureTheory TopologicalSpace
open scoped Distributions

namespace GrassmannianEquidistribution.Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] {Ω : Opens E}

/-- Positive modes with uniformly locally essentially bounded coefficients.
The series identity is required on tests, with no pointwise assertion about u. -/
structure HasPositiveAngularExpansion (u : 𝓓'(Ω, ℂ)) (e : (B × ℝ) ≃L[ℝ] E)
    (a : ℕ → B → ℂ) : Prop where
  measurable : ∀ k, AEStronglyMeasurable (a k) volume
  bounded : ∀ K : Set B, IsCompact K → (∀ x ∈ K, ∃ θ : ℝ, e (x, θ) ∈ Ω) →
    ∃ A : ℝ, 0 ≤ A ∧ ∀ k, ∀ᵐ x ∂volume, x ∈ K → ‖a k x‖ ≤ A
  pairing : ∀ φ : 𝓓(Ω, ℂ), HasSum (fun k : ℕ ↦
    ∫ x : B, a k x * ∫ θ : ℝ, exp (I * ((k : ℂ) + 1) * θ) * φ (e (x, θ)))
    (u.complexPairing φ)

end GrassmannianEquidistribution.Microlocal
