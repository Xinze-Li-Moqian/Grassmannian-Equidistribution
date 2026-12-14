module

public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ReferenceOrbit
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Provider.Paper.Proposition53

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Proposition 5.3, §5, lines 21–28, nearby individual approximation.
Adapted from GrassmannianEquidistribution’s `theorem14_of_selection`. -/
theorem proposition53
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (hχ : surfaceEuler B M < 0) (r : SmoothMetric B M) :
    ∀ g : interior {g : SmoothMetric B M | NoConjugatePoints g},
      ∃ (h : ℕ → interior {g : SmoothMetric B M | NoConjugatePoints g})
        (a : ∀ n : ℕ, MarkedOrbit (h n).val),
        Tendsto h atTop (𝓝 g) ∧
        Tendsto (fun n : ℕ ↦ referenceOrbit r (h n).val (a n)) atTop
          (𝓝 ((liouville g.val).map (radial g.val r))) :=
  Provider.proposition53 hχ r

end GrassmannianYangyang
