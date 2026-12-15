module

public import Grassmannian.Geometry.Liouville.Probability
public import Grassmannian.Paper.Definitions.Cumulative
public import Grassmannian.MeasureTheory.OrbitalMeasures.Orbital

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

variable (B M) in
/-- Theorem 1.1. The cumulative probabilities converge on the actual unit bundle. -/
def Target11 : Prop :=
  ∀ᶠ g in residual (SmoothMetric B M), ∃ γ : ℕ → g.flow.PeriodicTrajectory,
    Tendsto (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ symmetrizedOrbit g.reverse (γ j)))
      atTop (𝓝 g.liouville)

end Grassmannian
