module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
import GrassmannianYangyang.Provider.Paper.LiftedSpectraTransversality

@[expose] public noncomputable section

open Filter Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang

universe u v

/-- Section 2 (`lem:lifted-kupka-smale`), lifted spectra, hyperbolicity, and
weak-branch transversality on the orientation double cover (`finrank ℝ B = 2`):
multipliers and hyperbolicity agree upstairs and downstairs at each lifted
marked period, every hyperbolic orbit downstairs lifts to a hyperbolic orbit
of doubled period at any chosen lifted mark, and downstairs transversality of
weak stable and unstable branches ascends upstairs (including for distinct
lifts of the same orbit). -/
theorem liftedSpectraTransversality
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) :
    let c := orientationCover g
    (∀ (γ : MarkedOrbit c.2.2.1) (z : ℂ),
      HasMultiplier c.2.2.1 γ.point γ.period z ↔
        HasMultiplier g (c.2.2.2.1 γ.point) γ.period z) ∧
    (∀ (γ : MarkedOrbit c.2.2.1),
      c.2.2.1.HyperbolicReturn γ.point γ.period ↔
        g.HyperbolicReturn (c.2.2.2.1 γ.point) γ.period) ∧
    (∀ (γ : MarkedOrbit g),
      g.HyperbolicReturn γ.point γ.period →
      ∀ (p : UnitSphere c.2.2.1),
        c.2.2.2.1 p = γ.point →
        ∃ (δ : MarkedOrbit c.2.2.1),
          δ.point = p ∧ δ.period = 2 * γ.period ∧
          c.2.2.1.HyperbolicReturn δ.point δ.period) ∧
    (∀ (p : UnitSphere c.2.2.1) (z : UnitSphere c.2.2.1)
        (δ : MarkedOrbit c.2.2.1),
      GrassmannianEquidistribution.Approaches (geodesicFlow c.2.2.1) δ.point z Filter.atBot →
      g.transverse (c.2.2.2.1 p) (c.2.2.2.1 δ.point) (c.2.2.2.1 z) →
      c.2.2.1.transverse p δ.point z) :=
  Provider.liftedSpectraTransversality g

end GrassmannianYangyang
