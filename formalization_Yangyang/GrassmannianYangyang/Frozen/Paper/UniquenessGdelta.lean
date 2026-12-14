module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.UniquenessGdelta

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

/-- GE-S3-Gdelta. Exact equality detected on one reference sphere. -/
theorem uniquenessGdelta
    (r : G) (d : ProbabilityMeasure (UnitSphere r) → ProbabilityMeasure (UnitSphere r) → ℝ)
    (hc : Continuous (Function.uncurry d))
    (hz : ∀ u v : ProbabilityMeasure (UnitSphere r), 0 ≤ d u v ∧ (d u v = 0 ↔ u = v))
    (hs : ∀ u v : ProbabilityMeasure (UnitSphere r), d u v = d v u)
    (ht : ∀ u v w : ProbabilityMeasure (UnitSphere r), d u w ≤ d u v + d v w) :
    let bad := fun n : ℕ ↦ {h : G | ∃ μ : ProbabilityMeasure (UnitSphere h), μ ∈ admissible h ∧
      1/(n+1:ℝ) ≤ d (μ.map (radial h r)) ((liouville h).map (radial h r))}
    (∀ n : ℕ, IsClosed (bad n)) ∧ (⋃ n, bad n) = {h : G | admissible h = {liouville h}}ᶜ ∧
      IsGδ {h : G | admissible h = {liouville h}} :=
  Provider.uniquenessGdelta r d hc hz hs ht

end GrassmannianYangyang
