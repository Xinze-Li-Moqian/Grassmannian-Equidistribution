module

public import Grassmannian.Geometry.Liouville.Probability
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

local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

variable (B M) in
/-- Theorem 1.4. Distinct images on M rule out repetitions and iterates. -/
def Target14 : Prop :=
  ∀ᶠ g : interior N in residual (interior N), ∃ γ : ℕ → g.val.flow.PeriodicTrajectory,
    Function.Injective (fun j ↦ g.val.base '' g.val.flow.orbit (γ j).point) ∧
    Tendsto (fun j ↦ symmetrizedOrbit g.val.reverse (γ j)) atTop (𝓝 g.val.liouville)

end Grassmannian
