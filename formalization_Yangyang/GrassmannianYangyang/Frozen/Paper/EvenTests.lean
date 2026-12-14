module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.TangentLines
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianEquidistribution.MeasureTheory.Measure.WeightedProbability
import GrassmannianYangyang.Provider.Paper.EvenTests

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real TauCeti.Manifold
variable (g : SmoothMetric B M) (a : ℕ → MarkedOrbit g)
local notation "IB" => 𝓘(ℝ,B)
open GrassmannianEquidistribution (UnitTangent)
local notation "S" => UnitSphere g
local notation "Y" => TangentLines g
local notation "Λ" => (lineProbability g : Measure (TangentLines g))
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

/-- GE-S1-even. Symmetrized averages and descent of even tests. -/
theorem evenTests
    (h : ProjectedEquidistributed a (lineProjection g) (lineProbability g)) :
    Tendsto (fun n : ℕ ↦
      GrassmannianEquidistribution.weightedProbability (Finset.range (n+1)) (fun i ↦ (a i).period)
        (fun i _ ↦ (a i).period_pos.le)
        (Finset.sum_pos (fun i _ ↦ (a i).period_pos)
          (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
        (fun i ↦ symmetrizedOrbit (reversal g) (a i))) atTop (𝓝 (liouville g)) ∧
    ∀ f : C(S,ℝ), ∃ F : C(Y,ℝ), (∀ z : S, F (lineProjection g z) = (f z + f (reversal g z))/2) ∧
      (∫ y, F y ∂Λ) = ∫ z, f z ∂(liouville g : Measure S) :=
  Provider.evenTests g a h

end GrassmannianYangyang
