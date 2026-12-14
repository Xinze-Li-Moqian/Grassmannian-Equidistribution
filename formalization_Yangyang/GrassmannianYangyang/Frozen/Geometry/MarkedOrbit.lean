module

public import TauCeti.Dynamics.Flow.ClosedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- A nonstationary return with its entire positive period.
Reuses `Flow.PeriodicTrajectory`. -/
abbrev MarkedOrbit
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) : Type (max u v) :=
  (geodesicFlow g).PeriodicTrajectory

end GrassmannianYangyang
