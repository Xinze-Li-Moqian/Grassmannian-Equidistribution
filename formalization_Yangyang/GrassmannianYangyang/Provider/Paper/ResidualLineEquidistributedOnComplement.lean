module

public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Frozen.Paper.ClosedNoConjugate
import GrassmannianYangyang.Frozen.Paper.GenericBase
import GrassmannianYangyang.Frozen.Paper.Theorem13
import Mathlib.Topology.Baire.BaireMeasurable

public noncomputable section

open Filter Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

/-- Restrict the generic base event to the open complement and apply rigidity
to the sequence it supplies. -/
theorem residualLineEquidistributedOnComplement
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    ∀ᶠ g : ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ in
      residual (↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ),
      ∃ γ : ℕ → MarkedOrbit g.val,
        ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val) := by
  have hopen := (GrassmannianYangyang.closedNoConjugate (B := B) (M := M)).isOpen_compl
  have hbase := (tendsto_residual_of_isOpenMap continuous_subtypeVal
    hopen.isOpenMap_subtypeVal).eventually (GrassmannianYangyang.genericBase (B := B) (M := M))
  have hrigid := GrassmannianYangyang.theorem13 (B := B) (M := M)
  filter_upwards [hbase, hrigid] with g hsequence hrigidity
  obtain ⟨γ, hγ⟩ := hsequence
  exact ⟨γ, hrigidity.2 γ hγ⟩

end GrassmannianYangyang.Provider
