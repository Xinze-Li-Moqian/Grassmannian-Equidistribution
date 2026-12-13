module

public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Multipliers
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
import GrassmannianYangyang.Provider.Paper.PrimePeriodsUpstairs

@[expose] public noncomputable section

open Filter Module TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang

universe u v

/-- Section 2 (`lem:lifted-kupka-smale`), prime periods and lifted return germs
on the orientation double cover: every upstairs periodic orbit projects to a
downstairs periodic orbit of the same period; minimal periods are deck-invariant;
a prime period `T` downstairs lifts either to two distinct prime `T`-orbits or
to one prime `2T`-orbit; and every regular transverse return germ downstairs
lifts to a regular transverse return germ upstairs agreeing with the first or
second iterate. -/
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
  Provider.primePeriodsUpstairs g

end GrassmannianYangyang
