module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
import GrassmannianYangyang.Provider.Paper.LiftingPeriodicOrbits

@[expose] public noncomputable section

open Filter Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang

universe u v

/-- Lemma 2.13 (`lem:lifted-kupka-smale`, §2): on a closed surface
(`finrank ℝ B = 2`), the pullback of a Kupka–Smale metric to the orientation
double cover is Kupka–Smale (including transversality between distinct lifts of
the same hyperbolic orbit), hyperbolicity is preserved in both directions
(including a hyperbolic lift of period `2T` through any lifted mark), each
downstairs prime period `T` lifts to two prime `T`-orbits or one prime
`2T`-orbit, and lifted regular transverse return germs match the first or
second iterate downstairs. -/
theorem liftingPeriodicOrbits
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) :
    let c := orientationCover g
    (KupkaSmale g → KupkaSmale c.2.2.1) ∧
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
    (∀ (w : UnitSphere c.2.2.1) (T : ℝ), 0 < T →
      (geodesicFlow g).minimalPeriod (c.2.2.2.1 w) = T →
      ((geodesicFlow c.2.2.1 T w = w ∧
          (geodesicFlow c.2.2.1).minimalPeriod w = T ∧
          ∀ (s : ℝ), geodesicFlow c.2.2.1 s w ≠ c.2.2.2.2.1 w) ∨
        (geodesicFlow c.2.2.1 T w = c.2.2.2.2.1 w ∧
          geodesicFlow c.2.2.1 T (c.2.2.2.2.1 w) = w ∧
          (geodesicFlow c.2.2.1).minimalPeriod w = 2 * T))) ∧
    (∀ (p : UnitSphere c.2.2.1)
        (d : GrassmannianEquidistribution.FlowCoordinates
          (geodesicFlow g) (c.2.2.2.1 p) (ℝ × ℝ))
        (T : ℝ),
      g.ReturnChart T d →
      ∃ (D : GrassmannianEquidistribution.FlowCoordinates
          (geodesicFlow c.2.2.1) p (ℝ × ℝ)),
        c.2.2.1.ReturnChart T D ∧
        D.poincare T =ᶠ[𝓝 (0 : ℝ × ℝ)] d.poincare T ∧
        (geodesicFlow g T (c.2.2.2.1 p) = c.2.2.2.1 p →
          D.poincare (2 * T) =ᶠ[𝓝 (0 : ℝ × ℝ)] d.poincare T ∘ d.poincare T)) :=
  Provider.liftingPeriodicOrbits g

end GrassmannianYangyang
