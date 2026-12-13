module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
import GrassmannianEquidistribution.Paper.Section06.WeightedAverages.Proof

public section

open Filter
open scoped Topology

namespace GrassmannianYangyang.Provider

/-- The scalar averaging step of Theorem 1.1 (§6), using the strict library's
weighted-average theorem with the same hypotheses and index conventions. -/
theorem weightedLimit {ℓ a : ℕ → ℝ} {L : ℝ}
    (hpos : ∀ j : ℕ, 0 < ℓ j)
    (hdiv : Tendsto (fun n : ℕ ↦ ∑ j ∈ Finset.range n, ℓ j) atTop atTop)
    (ha : Tendsto a atTop (𝓝 L)) :
    Tendsto (fun n : ℕ ↦ (∑ j ∈ Finset.range (n + 1), ℓ j * a j) /
      (∑ j ∈ Finset.range (n + 1), ℓ j)) atTop (𝓝 L) :=
  GrassmannianEquidistribution.tendsto_weighted_averages hpos hdiv ha

end GrassmannianYangyang.Provider
