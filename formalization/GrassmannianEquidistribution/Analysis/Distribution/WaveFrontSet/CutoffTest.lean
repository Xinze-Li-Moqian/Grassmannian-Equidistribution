module

public import GrassmannianEquidistribution.Analysis.Distribution.TestFunction.CutoffSequence
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.FourierConvention

/-!
# A conic estimate for products with a cutoff sequence
-/

@[expose] public section

noncomputable section

open Set TopologicalSpace
open scoped Distributions

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {Ω : Opens E}

/-- The cutoff test in one chart uses products φₙu. Its equivalence to the
bounded-sequence test is proved in isAnalyticDirection_iff_hasAnalyticCutoffs. -/
def HasAnalyticCutoffs (u : 𝓓'(Ω, ℂ)) (p ξ : E) : Prop :=
  ∃ χ : CutoffSequence Ω p, ∃ Γ : Set E, IsOpen Γ ∧ ξ ∈ Γ ∧
    (∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ) ∧
    ∃ D : ℝ, 0 < D ∧ ∀ N : ℕ, 1 ≤ N → ∀ η ∈ Γ,
      (1 + ‖η‖) ^ N * ‖cutoffFourier u (χ.φ N) η‖ ≤ D * (D * N) ^ N

end GrassmannianEquidistribution.Microlocal
