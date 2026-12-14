module

public import GrassmannianYangyang.Frozen.Paper.Represents
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Reversal
import GrassmannianYangyang.Provider.Paper.UniqueNondegenerate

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

/-- GE-L5.2. Unique marked class and every positive iterate. -/
theorem uniqueNondegenerate
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}) :
    (∀ {x : M} (a : FundamentalGroup M x), a ≠ 1 → ∃ γ : MarkedOrbit g, g.represents a γ ∧
        ∀ β : MarkedOrbit g, Represents g a β → γ.period = β.period ∧ ∃ s : ℝ,
          geodesicFlow g s β.point = γ.point ∨
          geodesicFlow g s β.point = reversal g γ.point) ∧
    ∀ γ : MarkedOrbit g, g.NondegenerateReturn γ.point γ.period ∧
      ∀ n : ℕ+, g.NondegenerateReturn (γ.iterate n).point (γ.iterate n).period :=
  Provider.uniqueNondegenerate g hg

end GrassmannianYangyang
