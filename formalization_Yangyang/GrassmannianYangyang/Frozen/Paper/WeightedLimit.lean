module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Topology.Instances.Real.Lemmas

import GrassmannianYangyang.Provider.Paper.WeightedLimit

public section

open Filter
open scoped Topology

namespace GrassmannianYangyang

/-- Positive weighted averages preserve limits when the total weight diverges.
This is the scalar averaging step in the proof of Theorem 1.1 (§6), with the type
of `GrassmannianEquidistribution.tendsto_weighted_averages`. -/
theorem weightedLimit {ℓ a : ℕ → ℝ} {L : ℝ}
    (hpos : ∀ j : ℕ, 0 < ℓ j)
    (hdiv : Tendsto (fun n : ℕ ↦ ∑ j ∈ Finset.range n, ℓ j) atTop atTop)
    (ha : Tendsto a atTop (𝓝 L)) :
    Tendsto (fun n : ℕ ↦ (∑ j ∈ Finset.range (n + 1), ℓ j * a j) /
      (∑ j ∈ Finset.range (n + 1), ℓ j)) atTop (𝓝 L) :=
  Provider.weightedLimit hpos hdiv ha

end GrassmannianYangyang
