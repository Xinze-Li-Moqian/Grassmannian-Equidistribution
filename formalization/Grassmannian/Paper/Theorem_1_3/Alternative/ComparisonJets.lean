module

public import Grassmannian.Paper.Theorem_1_3.Alternative.GenericRigidity
import Grassmannian.Paper.Theorem_1_3.Alternative.GenericReturns
import Grassmannian.Paper.Preliminaries.GenericBase

/-! # Comparison via the two pre-existing generic inputs -/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian

open Surfaces Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- The original shortcut using the all-period consequence of generic
return jets. The higher order conclusions are unused. -/
theorem theorem13_via_genericJets : Target13 B M :=
  target_of_base_and_approximation genericBase
    (genericNondegeneratePeriods.mono fun _ h ↦ h.somePeriod.approximation)

end Grassmannian
