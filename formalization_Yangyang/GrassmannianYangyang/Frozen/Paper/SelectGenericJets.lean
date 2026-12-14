module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import Mathlib.Topology.Baire.Lemmas
import GrassmannianYangyang.Provider.Paper.SelectGenericJets

@[expose] public noncomputable section

open Filter Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- The smooth surface jet and transverse-intersection conditions hold on a residual set. -/
theorem selectGenericJets
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [ConnectedSpace M] :
    ∀ᶠ g : SmoothMetric B M in residual (SmoothMetric B M),
      GenericJets g ∧ g.TransverseIntersections :=
  Provider.selectGenericJets

end GrassmannianYangyang
