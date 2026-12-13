module

public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Multipliers
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
import GrassmannianEquidistribution.Paper.Section02.Lemma_2_13.Returns

@[expose] public noncomputable section

open Filter Module TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang.Provider

universe u v

/-- Provider for `GE-S2-period`, assembling projected trajectories, deck
invariance of minimal periods, the prime-period dichotomy (`T` vs `2T`), and
lifted regular transverse return germs from
`GrassmannianEquidistribution.OrientationLift`. -/
theorem primePeriodsUpstairs
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) :
    let c := orientationCover g
    (∀ (γ : MarkedOrbit c.2.2.1),
      ∃ (δ : MarkedOrbit g), δ.point = c.2.2.2.1 γ.point ∧ δ.period = γ.period) ∧
    (∀ (w : UnitSphere c.2.2.1),
      (geodesicFlow c.2.2.1).minimalPeriod (c.2.2.2.2.1 w) =
        (geodesicFlow c.2.2.1).minimalPeriod w) ∧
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
  ⟨fun γ ↦ GrassmannianEquidistribution.OrientationLift.projected_trajectory g γ,
    fun w ↦ GrassmannianEquidistribution.OrientationLift.period_deck g w,
    fun w _ ht hp ↦ GrassmannianEquidistribution.OrientationLift.prime_period g w ht hp,
    fun p d _ hd ↦ GrassmannianEquidistribution.OrientationLift.lifted_return g p d hd⟩

end GrassmannianYangyang.Provider
