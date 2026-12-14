module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
import GrassmannianEquidistribution.Paper.Section02.Lemma_2_13.Proof
import GrassmannianYangyang.Library.Dynamics.SymplecticFlowBox

@[expose] public noncomputable section

open Filter Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang.Provider

universe u v

/-- Provider for `GE-S2-lift`, supplying `External.SymplecticReturn` via the
Option B flow-box bridge `Library.Dynamics.symplecticReturn_of_external` and
delegating multiplier equivalence, hyperbolicity preservation, doubled-period
hyperbolic lifts, and lifted weak-branch transversality to
`GrassmannianEquidistribution.OrientationLift`. -/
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
      c.2.2.1.transverse p δ.point z) := by
  let hs := Library.Dynamics.symplecticReturn_of_external B M
  exact ⟨fun γ _ ↦ GrassmannianEquidistribution.OrientationLift.multiplier_iff g hs γ,
    fun γ ↦ GrassmannianEquidistribution.OrientationLift.hyperbolic_iff g hs γ,
    fun γ hh p hp ↦ GrassmannianEquidistribution.OrientationLift.hyperbolic_lift g hs γ hh p hp,
    fun _ _ δ ha ht ↦ GrassmannianEquidistribution.OrientationLift.transverse_lift g δ ha ht⟩

end GrassmannianYangyang.Provider
