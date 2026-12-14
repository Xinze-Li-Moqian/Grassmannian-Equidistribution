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
import GrassmannianYangyang.Frozen.Paper.AdmissibleClusters
import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
import Mathlib.MeasureTheory.Measure.Prokhorov

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

private def averageWithPeriods {X : Type*} [MeasurableSpace X] {period : ℕ → ℝ}
    (positive : ∀ i : ℕ, 0 < period i) (laws : ℕ → ProbabilityMeasure X) (n : ℕ) :
    ProbabilityMeasure X :=
  GrassmannianEquidistribution.weightedProbability (Finset.range (n + 1)) period
    (fun i _ ↦ (positive i).le)
    (Finset.sum_pos (fun i _ ↦ positive i)
      (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n))) laws

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle
variable (g : SmoothMetric B M)
local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ,B)

/-- Admissible uniqueness gives cumulative weak convergence and the corresponding line tests. -/
theorem projectUnique
    (hu : admissible g = {liouville g}) (a : ℕ → MarkedOrbit g)
    (ha : ProjectedEquidistributed a (baseProjection g) (areaProbability g)) :
    Tendsto (fun n : ℕ ↦
      GrassmannianEquidistribution.weightedProbability (Finset.range (n + 1))
        (fun i ↦ (a i).period)
        (fun i _ ↦ (a i).period_pos.le)
        (Finset.sum_pos (fun i _ ↦ (a i).period_pos)
          (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
        (fun i ↦ symmetrizedOrbit (reversal g) (a i))) atTop (𝓝 (liouville g)) ∧
    ProjectedEquidistributed a (lineProjection g) (lineProbability g) := by
  let p := fun j : ℕ ↦ (a j).period_pos
  let η := fun j : ℕ ↦ symmetrizedOrbit (reversal g) (a j)
  have hlim : Tendsto (averageWithPeriods p η) atTop (𝓝 (liouville g)) := by
    apply tendsto_nhds_of_unique_mapClusterPt
    intro ν hν
    obtain ⟨k, hk, hsub⟩ := hν.tendsto_subseq
    have hmem := (_root_.GrassmannianYangyang.admissibleClusters g a ha).2 ν ⟨k, hk, hsub⟩
    rwa [hu, mem_singleton_iff] at hmem
  refine ⟨hlim, ?_⟩
  let q := lineProjection g
  change GrassmannianEquidistribution.ProjectedEquidistributed a q ((liouville g).map q)
  have hq (z : UnitSphere g) : q (reversal g z) = q z := g.line_reverse z
  rw [GrassmannianEquidistribution.projectedEquidistributed_iff a (reversal g) q hq]
  have hmap := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hlim q.continuous
  have hmaps (n : ℕ) : (averageWithPeriods p η n).map q =
      averageWithPeriods p (fun i ↦ (η i).map q) n :=
    GrassmannianEquidistribution.map_weightedProbability _ _ _ _ _ q.continuous.measurable
  simp only [hmaps] at hmap
  refine ⟨p, fun H ↦ ?_⟩
  have htest := ((ProbabilityMeasure.continuous_integral_continuousMap H).tendsto
    ((liouville g).map q)).comp hmap
  simpa only [Function.comp_def, averageWithPeriods,
    GrassmannianEquidistribution.integral_weightedProbability]
    using htest

end GrassmannianYangyang.Provider
