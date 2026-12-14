-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/ReferenceOrbit.lean (last changed 7f9e95840c, sha256 110f327407884834dc4e4a9e9e0575c8056579c6b29c28eff425553a68c908a7).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Measures.Orbital
public import GrassmannianYangyang.Ported.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Ported.Paper.Definitions.Geometry.Radial

/-! # Individual orbital probabilities on the reference sphere -/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

namespace SmoothMetric

/-- The symmetrized probability for the entire marked period transported to SᵣM. -/
def referenceOrbit (r g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory) :
    ProbabilityMeasure r.Sphere :=
  (symmetrizedOrbit g.reverse γ).map (g.radial r)

end SmoothMetric
end GrassmannianEquidistribution
