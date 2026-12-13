module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import TauCeti.Dynamics.Flow.PeriodBound

public noncomputable section

open scoped ContDiff Manifold

namespace GrassmannianYangyang.Provider

universe u v

/-- The compact unit geodesic flow has a lower bound for all marked periods. -/
theorem existsUniformPeriodLowerBound
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) :
    ∃ b : ℝ, 0 < b ∧ ∀ γ : MarkedOrbit g, b ≤ γ.period := by
  letI : CompactSpace (UnitSphere g) := g.sphere_compact
  obtain ⟨b, hb, hbound⟩ := (geodesicFlow g).exists_pos_period_le_closedOrbit g.exists_flow_ne
  refine ⟨b, hb, fun γ ↦ ?_⟩
  simpa only [Flow.ClosedOrbit.period_mk] using hbound (Flow.ClosedOrbit.mk γ)

end GrassmannianYangyang.Provider
