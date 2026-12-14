module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Orbital
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- Equal mixture of a full-period probability and its reversal.
Reuses `GrassmannianEquidistribution.symmetrizedOrbit`. -/
abbrev symmetrizedOrbit
    {Y : Type u} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    {φ : Flow ℝ Y} (R : C(Y, Y)) (γ : φ.PeriodicTrajectory) :
    ProbabilityMeasure Y :=
  GrassmannianEquidistribution.symmetrizedOrbit R γ

end GrassmannianYangyang
