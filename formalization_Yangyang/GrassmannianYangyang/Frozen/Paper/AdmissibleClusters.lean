module

public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianEquidistribution.MeasureTheory.Measure.WeightedProbability
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Provider.Paper.AdmissibleClusters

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
local notation "S" => UnitSphere g
variable (γ : ℕ → MarkedOrbit g)

/-- GE-S3-cluster. Nonempty cluster set contained in the admissible locus. -/
theorem admissibleClusters
    (he : ProjectedEquidistributed γ (baseProjection g) (areaProbability g)) :
    let avg := (fun n : ℕ ↦
      GrassmannianEquidistribution.weightedProbability (Finset.range (n+1)) (fun i ↦ (γ i).period)
        (fun i _ ↦ (γ i).period_pos.le)
        (Finset.sum_pos (fun i _ ↦ (γ i).period_pos)
          (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
        (fun i ↦ symmetrizedOrbit (reversal g) (γ i)))
    let cluster := fun ν : ProbabilityMeasure S ↦
      ∃ k : ℕ → ℕ, StrictMono k ∧ Tendsto (fun n ↦ avg (k n)) atTop (𝓝 ν)
    (∃ ν : ProbabilityMeasure S, cluster ν) ∧ ∀ ν : ProbabilityMeasure S, cluster ν → ν ∈ admissible g :=
  Provider.admissibleClusters g γ he

end GrassmannianYangyang
