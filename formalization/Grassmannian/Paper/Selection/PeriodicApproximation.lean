module

public import Grassmannian.Paper.Preliminaries.ReturnGeometry
public import Grassmannian.Paper.Preliminaries.EquidistributionUpgrade
import Grassmannian.Paper.Preliminaries.ClosedNoConjugate
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# A residual criterion for both conclusions

The approximation condition only concerns the periodic vectors which
already exist. Both routes use the same upgrade from uniqueness.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

open Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M)

local notation "S" => UnitSphere g
local notation "K" => Set.ofPred (fun z : UnitSphere g ↦ g.conjugateDirection z)
local notation "G" => SmoothMetric B M
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

/-- The required approximation need only hold at periodic points. -/
def PeriodicApproximation : Prop :=
  ∀ p : S, (∃ T : ℝ, 0 < T ∧ g.flow T p = p) → p ∈ closure (NondegenerateVectors g)

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
theorem SomeNondegeneratePeriod.approximation {g : G} (h : SomeNondegeneratePeriod g) :
    PeriodicApproximation g :=
  fun p hp ↦ subset_closure (h p hp)

end Grassmannian.Surfaces.Alternative
