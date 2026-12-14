module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Conformal

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)

/-- Smooth conformal changes with log length scale given by a finite linear combination. -/
def conformalFamily {m : ℕ} [NeZero m] (f : Fin m → C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯)
    (t : Fin m → ℝ) : SmoothMetric B M :=
  g.conformal (∑ i, t i • f i)

end GrassmannianYangyang
