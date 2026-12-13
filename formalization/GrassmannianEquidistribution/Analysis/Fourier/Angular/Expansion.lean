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
