-- Ported from formalization/GrassmannianEquidistribution/Paper/Equidistribution.lean (last changed d40ad8a47, sha256 ad2a29b378cc8433b9ee54d5e146a7020a256f56c537fc83c2fa9d895b180622).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.MeasureTheory.Measure.ProbabilityMeasure

/-!
# Cumulative equidistribution

Take `Z` to be the surface or its bundle of unoriented tangent lines. Each `η j` is
the projection to `Z` of an orbit probability. Length counts every traversal.
-/

@[expose] public section

open Filter MeasureTheory
open scoped Topology

namespace GrassmannianEquidistribution

/-- The cumulative convergence in `eq:grassmannian`, indexed from zero.
Use `Tendsto η atTop (𝓝 μ)` for individual weak convergence. -/
def LengthEquidistributed {Z : Type*} [TopologicalSpace Z] [CompactSpace Z]
    [MeasurableSpace Z] [BorelSpace Z] (ℓ : ℕ → ℝ)
    (η : ℕ → ProbabilityMeasure Z) (μ : ProbabilityMeasure Z) : Prop :=
  (∀ j, 0 < ℓ j) ∧ ∀ H : C(Z, ℝ),
    Tendsto (fun n : ℕ ↦
      (∑ j ∈ Finset.range (n + 1), ℓ j * ∫ z, H z ∂(η j : Measure Z)) /
        (∑ j ∈ Finset.range (n + 1), ℓ j))
      atTop (𝓝 (∫ z, H z ∂(μ : Measure Z)))

end GrassmannianEquidistribution
