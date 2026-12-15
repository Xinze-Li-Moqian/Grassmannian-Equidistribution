module

public import Grassmannian.MeasureTheory.OrbitalMeasures.Orbital
public import Grassmannian.MeasureTheory.Probability.Borel
public import Grassmannian.Geometry.UnitTangentBundle.Radial

/-! # Individual orbital probabilities on the reference sphere -/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

namespace SmoothMetric

/-- The symmetrized probability for the entire marked period transported to SᵣM. -/
def referenceOrbit (r g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory) :
    ProbabilityMeasure r.Sphere :=
  (symmetrizedOrbit g.reverse γ).map (g.radial r)

end SmoothMetric
end Grassmannian
