module

public import Grassmannian.Geometry.Liouville.Probability
public import Grassmannian.Geometry.Riemannian.Conformal
public import Grassmannian.Paper.Definitions.Cumulative
public import Grassmannian.MeasureTheory.OrbitalMeasures.Orbital
public import Mathlib.Topology.GDelta.Basic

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
/-- Theorem 1.1. A single dense Gδ works in the smooth topology and in every
conformal class. Each oriented trajectory is taken at its least positive period. -/
def Target11 : Prop :=
  ∃ R : Set (SmoothMetric B M), Dense R ∧ IsGδ R ∧
    (∀ g : SmoothMetric B M,
      let S : Set g.conformalClass := Subtype.val ⁻¹' R
      Dense S ∧ IsGδ S) ∧
    ∀ g ∈ R, ∃ γ : ℕ → g.flow.PeriodicTrajectory,
      (∀ j, (γ j).period = (γ j).primitive.period) ∧
      Tendsto (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ orbitProbability (γ j)))
        atTop (𝓝 g.liouville)

end Grassmannian
