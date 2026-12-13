module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Projected
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- Cumulative projected integrals divided by the sum of all marked periods.
Reuses `GrassmannianEquidistribution.ProjectedEquidistributed`. -/
abbrev ProjectedEquidistributed
    {Y : Type u} {Z : Type v} [TopologicalSpace Y] [TopologicalSpace Z]
    [MeasurableSpace Z] [BorelSpace Z] {φ : Flow ℝ Y} (γ : ℕ → φ.PeriodicTrajectory)
    (q : C(Y, Z)) (target : ProbabilityMeasure Z) : Prop :=
  GrassmannianEquidistribution.ProjectedEquidistributed γ q target

end GrassmannianYangyang
