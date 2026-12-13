module

public import Mathlib.Analysis.Distribution.TestFunction

/-!
# Sequences of test functions with a common plateau
-/

@[expose] public section

noncomputable section

open Filter Set TopologicalSpace
open scoped Distributions Topology

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Test functions supported in a single compact subset of the chart and equal
to one on a single neighborhood. Each fixed derivative order is bounded uniformly
in the sequence. The bound may depend arbitrarily on that fixed order. -/
structure CutoffSequence (Ω : Opens E) (p : E) where
  K : Compacts E
  subset : (K : Set E) ⊆ Ω
  φ : ℕ → 𝓓(Ω, ℂ)
  support : ∀ n, tsupport (φ n) ⊆ K
  plateau : ∀ᶠ z in 𝓝 p, ∀ n, φ n z = 1
  bounded : ∀ m : ℕ, ∃ A : ℝ, 0 ≤ A ∧ ∀ n j, j ≤ m → ∀ z,
    ‖iteratedFDeriv ℝ j (φ n : E → ℂ) z‖ ≤ A

end GrassmannianEquidistribution.Microlocal
