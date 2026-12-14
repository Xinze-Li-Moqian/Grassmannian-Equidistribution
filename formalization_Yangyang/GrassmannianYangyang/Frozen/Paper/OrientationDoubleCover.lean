module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
import GrassmannianYangyang.Provider.Paper.OrientationDoubleCover

@[expose] public noncomputable section

open MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang

universe u v

/-- Lemma 2.2 (`lem:orientation-lift`, §2), equal-weight lift of admissible
probabilities to the orientation double cover, area doubling and base marginal,
pushforward of admissible probabilities and Liouville probability, and descent
of admissible uniqueness from the orientation cover. -/
theorem orientationDoubleCover
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [Nonempty M] [Nonempty (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    (g : SmoothMetric B M) :
    let c := orientationCover g
    (∀ (μ : ProbabilityMeasure (UnitSphere g)),
      μ ∈ admissible g →
      c.2.2.2.2.2 μ ∈ admissible c.2.2.1 ∧
      (c.2.2.2.2.2 μ).map (baseProjection c.2.2.1) = areaProbability c.2.2.1 ∧
      (c.2.2.2.2.2 μ).map c.2.2.2.1 = μ) ∧
    ((area c.2.2.1).mass = 2 * (area g).mass) ∧
    (∀ (ν : ProbabilityMeasure (UnitSphere c.2.2.1)),
      ν ∈ admissible c.2.2.1 → ν.map c.2.2.2.1 ∈ admissible g) ∧
    ((liouville c.2.2.1).map c.2.2.2.1 = liouville g) ∧
    (admissible c.2.2.1 = {liouville c.2.2.1} → admissible g = {liouville g}) :=
  Provider.orientationDoubleCover g

end GrassmannianYangyang
