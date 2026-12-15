module

public import Grassmannian.Geometry.Liouville.Probability
public import Grassmannian.Paper.Definitions.Cumulative
public import Grassmannian.Paper.Definitions.ProjectedEquidistribution

@[expose] public section

open Filter MeasureTheory TopologicalSpace Module Set
open Grassmannian
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

variable (B M) in
/-- Theorem 1.3. Both conclusions hold on the same residual set in the
subspace of metrics admitting conjugate points on a complete geodesic. -/
def Target13 : Prop :=
  ∀ᶠ g : ↥Nᶜ in residual (↥Nᶜ), g.val.admissible = {g.val.liouville} ∧
    ∀ γ : ℕ → g.val.flow.PeriodicTrajectory,
      ProjectedEquidistributed γ g.val.base g.val.areaProbability →
      Tendsto (cumulative (fun j ↦ (γ j).period_pos)
        (fun j ↦ symmetrizedOrbit g.val.reverse (γ j))) atTop (𝓝 g.val.liouville)

end Grassmannian
