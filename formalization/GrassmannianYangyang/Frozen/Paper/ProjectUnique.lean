module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianEquidistribution.MeasureTheory.Measure.WeightedProbability
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.TangentLines
import GrassmannianYangyang.Provider.Paper.ProjectUnique

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle
variable (g : SmoothMetric B M)
local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ,B)

/-- GE-S3-project. Both cumulative laws use the same sequence. -/
theorem projectUnique
    (hu : admissible g = {liouville g}) (a : ℕ → MarkedOrbit g)
    (ha : ProjectedEquidistributed a (baseProjection g) (areaProbability g)) :
    Tendsto (fun n : ℕ ↦
      GrassmannianEquidistribution.weightedProbability (Finset.range (n+1)) (fun i ↦ (a i).period)
        (fun i _ ↦ (a i).period_pos.le)
        (Finset.sum_pos (fun i _ ↦ (a i).period_pos)
          (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
        (fun i ↦ symmetrizedOrbit (reversal g) (a i))) atTop (𝓝 (liouville g)) ∧
    ProjectedEquidistributed a (lineProjection g) (lineProbability g) :=
  Provider.projectUnique g hu a ha

end GrassmannianYangyang
