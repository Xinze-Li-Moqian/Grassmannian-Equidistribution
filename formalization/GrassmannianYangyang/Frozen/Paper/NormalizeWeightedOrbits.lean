module

public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Paper.UnnormalizedLiouville
public import GrassmannianYangyang.Frozen.Geometry.ReferenceOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.Reversal
import GrassmannianYangyang.Provider.Paper.NormalizeWeightedOrbits

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Section 5 (`prop:selection`, `paper/sections/05-selection.tex:200-202`),
cancelling positive weights by dividing by total mass converging to `A_g > 0`
on a fixed reference unit tangent bundle. -/
theorem normalizeWeightedOrbits
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (r g : SmoothMetric B M)
    (h : ℕ → SmoothMetric B M)
    (a : ∀ n : ℕ, MarkedOrbit (h n))
    (w : ℕ → ℝ)
    (hw : ∀ n : ℕ, (0 : ℝ) < w n)
    (hl : Tendsto
      (fun n : ℕ ↦
        (Real.toNNReal (w n * (a n).period) •
          (symmetrizedOrbit (reversal (h n)) (a n)).toFiniteMeasure).map
          (radial (h n) r))
      atTop (𝓝 ((unnormalizedLiouville g).map (radial g r)))) :
    Tendsto (fun n : ℕ ↦ referenceOrbit r (h n) (a n)) atTop
      (𝓝 ((liouville g).map (radial g r))) :=
  Provider.normalizeWeightedOrbits r g h a w hw hl

end GrassmannianYangyang
