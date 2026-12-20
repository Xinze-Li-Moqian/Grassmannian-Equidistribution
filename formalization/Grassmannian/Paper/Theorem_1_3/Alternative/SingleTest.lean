module

public import Grassmannian.Paper.Theorem_1_3.Alternative.GenericApproximation
public import Grassmannian.Paper.Theorem_1_3.Alternative.GenericRigidity
public import Grassmannian.Paper.Theorem_1_3.Alternative.MixtureSeparation

/-! # A scalar variational input for Theorem 1.3

Separation gives one admissible law supported on the closure of periodic
vectors. This is enough for the density step. There is no need to choose
an equidistributing sequence simultaneously for all smooth tests.
-/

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


/-- A different orbit may be selected for each smooth function and tolerance. -/
theorem theorem13_of_single_test
    (h : ∀ᶠ g : SmoothMetric B M in residual (SmoothMetric B M), SingleTestUpper g) :
    Target13 B M := by
  apply target_of_generic_input _ (h.and genericPeriodicApproximation)
  rintro g hg ⟨hs,ha⟩
  obtain ⟨μ,hm,hc⟩ := hs.exists_admissible
  exact fixedMetric g hg (((Alternative.supportInclusion g μ hm).trans hc).trans
    (closure_minimal (fun p hp ↦ ha p hp) isClosed_closure))

end Grassmannian
