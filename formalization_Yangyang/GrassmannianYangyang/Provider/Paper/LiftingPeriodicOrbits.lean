module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
import GrassmannianEquidistribution.Dynamics.Flow.LiftBranch
import GrassmannianEquidistribution.Paper.Section02.Lemma_2_13.Local
import GrassmannianYangyang.Frozen.Paper.LiftedSpectraTransversality
import GrassmannianYangyang.Frozen.Paper.PrimePeriodsUpstairs

@[expose] public noncomputable section

open Filter Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang.Provider

universe u v

/-- Provider for `GE-L2.13` (`lem:lifted-kupka-smale`), assembling the lifted
Kupka–Smale property, bidirectional hyperbolicity preservation, prime-period
dichotomy, and lifted return germs purely from the frozen interfaces
`GE-S2-period` (`GrassmannianYangyang.primePeriodsUpstairs`) and
`GE-S2-lift` (`GrassmannianYangyang.liftedSpectraTransversality`). -/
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
          D.poincare (2 * T) =ᶠ[𝓝 (0 : ℝ × ℝ)] d.poincare T ∘ d.poincare T)) := by
  have hPer := _root_.GrassmannianYangyang.primePeriodsUpstairs g
  have hLift := _root_.GrassmannianYangyang.liftedSpectraTransversality g
  refine ⟨?_, hLift.2.1, hLift.2.2.1, hPer.2.2.1, hPer.2.2.2⟩
  intro hKS
  refine ⟨?_, ?_⟩
  · intro γ z hz
    have hm := (hLift.1 γ z).mp hz
    obtain ⟨δ, hp, ht⟩ := hPer.1 γ
    rw [← hp, ← ht] at hm
    exact hKS.1 δ z hm
  · intro γ δ hγ hδ z ha hb
    apply hLift.2.2.2 γ.point z δ hb
    have hx := (hLift.2.1 γ).mp hγ
    have hy := (hLift.2.1 δ).mp hδ
    have ha' := ha.project
      (GrassmannianEquidistribution.OrientationLift.sphereProjection g).continuous
      (GrassmannianEquidistribution.OrientationLift.sphereProjection_flow g)
    have hb' := hb.project
      (GrassmannianEquidistribution.OrientationLift.sphereProjection g).continuous
      (GrassmannianEquidistribution.OrientationLift.sphereProjection_flow g)
    obtain ⟨γ', h₁, h₂⟩ := hPer.1 γ
    obtain ⟨δ', h₃, h₄⟩ := hPer.1 δ
    rw [← h₁, ← h₂] at hx
    rw [← h₃, ← h₄] at hy
    rw [← h₁] at ha'
    rw [← h₃] at hb'
    rw [← h₁, ← h₃]
    exact hKS.2 γ' δ' hx hy
      (GrassmannianEquidistribution.OrientationLift.sphereProjection g z) ha' hb'

end GrassmannianYangyang.Provider
