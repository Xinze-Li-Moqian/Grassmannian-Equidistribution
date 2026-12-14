module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianEquidistribution.MeasureTheory.Measure.WeightedProbability
import GrassmannianYangyang.Provider.Paper.ConjugateHit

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
variable (μ : ProbabilityMeasure (UnitSphere g))
variable (γ : ℕ → MarkedOrbit g)

/-- A conjugate direction in a cluster support forces a conjugate orbit in the sequence. -/
theorem conjugateHit :
    let avg := (fun n : ℕ ↦
      GrassmannianEquidistribution.weightedProbability (Finset.range (n+1)) (fun i ↦ (γ i).period)
        (fun i _ ↦ (γ i).period_pos.le)
        (Finset.sum_pos (fun i _ ↦ (γ i).period_pos)
          (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
        (fun i ↦ symmetrizedOrbit (reversal g) (γ i)))
    let cluster := fun ν : ProbabilityMeasure S ↦
      ∃ k : ℕ → ℕ, StrictMono k ∧ Tendsto (fun n ↦ avg (k n)) atTop (𝓝 ν)
    cluster μ → (∃ z : S, z ∈ (μ : Measure S).support ∧ HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))) →
      ∃ n : ℕ, HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (γ n).point)) :=
  Provider.conjugateHit g μ γ

end GrassmannianYangyang
