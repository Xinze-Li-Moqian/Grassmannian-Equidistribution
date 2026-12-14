-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/CutoffTest.lean (last changed d40ad8a47, sha256 93546357d80a49796848f458cc608f85c0bcea34654974c42330f79a39984bfa).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.TestFunction.CutoffSequence
public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.FourierConvention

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
