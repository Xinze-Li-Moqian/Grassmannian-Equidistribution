module

public import GrassmannianYangyang.Frozen.Paper.Represents
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.MinimizingPeriod

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti TauCeti.Manifold ContMDiffRiemannianMetric
open scoped TauCeti
open GrassmannianEquidistribution (HasMonodromy)

variable (g : SmoothMetric B M) {o : M} (δ : FundamentalGroup M o)

/-- GE-L5.1. All competitors at the given monodromy. -/
theorem minimizingPeriod
    (hg : NoConjugatePoints g) (γ : MarkedOrbit g) (hγ : g.represents δ γ)
    (c : ℝ → M) (hc : IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 c 0 1 ∧
      HasMonodromy (UniversalCover.proj (x₀ := o)) δ (fun t ↦ c t.val)) :
    ENNReal.ofReal γ.period ≤ g.loopLength c :=
  Provider.minimizingPeriod g δ hg γ hγ c hc

end GrassmannianYangyang
