module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Provider.Paper.ApproximatePeriodicMarks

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
local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle 𝓘(ℝ,B) M
local notation "Diff" => M ≃ₘ^∞⟮IB, IB⟯ M


/-- GE-S1-approx. Convergence in the total tangent bundle. -/
theorem approximatePeriodicMarks
    (hd : Dense {h : SmoothMetric B M | Dense ({z : UnitSphere h | ∃ t : ℝ, 0 < t ∧ geodesicFlow h t z = z})}) (z : UnitSphere g) :
    ∃ (h : ℕ → SmoothMetric B M) (w : ∀ n : ℕ, UnitSphere (h n)) (T : ℕ → ℝ),
      Tendsto h atTop (𝓝 g) ∧ Tendsto (fun n ↦ (w n).val) atTop (𝓝 z.val) ∧
      ∀ n : ℕ, 0 < T n ∧ geodesicFlow (h n) (T n) (w n) = w n :=
  Provider.approximatePeriodicMarks g hd z

end GrassmannianYangyang
