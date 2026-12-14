module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
import GrassmannianEquidistribution.Dynamics.Flow.AsymptoticPhase
import GrassmannianEquidistribution.Dynamics.Flow.IteratedReturn
import GrassmannianEquidistribution.Dynamics.Flow.LiftTransversality
import GrassmannianEquidistribution.Geometry.Manifold.TangentLocalInverse
import GrassmannianEquidistribution.Topology.TwoSheeted
import GrassmannianYangyang.Frozen.Paper.PrimePeriodsUpstairs
import GrassmannianYangyang.Library.Dynamics.SymplecticFlowBox

/-!
# Provider for GE-S2-lift (Lifted spectra and transversality)

Adapts multiplier equivalence, hyperbolicity preservation under covering and
doubled periods, and weak-branch transversality lifting natively inside
`GrassmannianYangyang` using frozen `GE-S2-period` (`primePeriodsUpstairs`),
the Option B flow-box bridge `Library.Dynamics.symplecticReturn_of_external`,
and `TransverseBranches.lift`.
-/

@[expose] public noncomputable section

open Bundle Filter Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution
open GrassmannianEquidistribution.OrientationLift
open GrassmannianEquidistribution.Planar

section LiftedSpectraProof

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => OrientationCover IB M
local notation "P" => ℝ × ℝ

private theorem multiplier_iff_local (g : SmoothMetric B M)
    (γ : MarkedOrbit (metric g)) {z : ℂ} :
    HasMultiplier (metric g) γ.point γ.period z ↔
      HasMultiplier g (sphereProjection g γ.point) γ.period z := by
  have hs := Library.Dynamics.symplecticReturn_of_external B M
  have hper := _root_.GrassmannianYangyang.primePeriodsUpstairs g
  obtain ⟨δ, hp, ht⟩ := hper.1 γ
  have hex : ∃ d : FlowCoordinates g.flow (sphereProjection g γ.point) P,
      g.ReturnChart γ.period d := by
    rw [← hp, ← ht]
    obtain ⟨d, hd, _⟩ := g.exists_area_return hs δ
    exact ⟨d, hd⟩
  obtain ⟨d, hd⟩ := hex
  obtain ⟨D, hD, he, _⟩ := hper.2.2.2 γ.point d γ.period hd
  have hdown : g.flow γ.period (sphereProjection g γ.point) = sphereProjection g γ.point := by
    rw [← sphereProjection_flow, γ.apply_period]
  change (metric g).HasMultiplier γ.point γ.period z ↔
    g.HasMultiplier (sphereProjection g γ.point) γ.period z
  rw [(metric g).hasMultiplier_iff γ.apply_period hD,
    g.hasMultiplier_iff hdown hd, he.fderiv_eq]

private theorem hyperbolic_iff_local (g : SmoothMetric B M)
    (γ : MarkedOrbit (metric g)) :
    (metric g).HyperbolicReturn γ.point γ.period ↔
      g.HyperbolicReturn (sphereProjection g γ.point) γ.period := by
  simpa only [SmoothMetric.HyperbolicReturn, HasMultiplier] using
    forall_congr' fun z ↦ imp_congr_left (multiplier_iff_local g γ (z := z))

private theorem hyperbolic_iterate_of_hyperbolic (g : SmoothMetric B M)
    (γ : MarkedOrbit g) (hh : g.HyperbolicReturn γ.point γ.period) (k : ℕ+) :
    g.HyperbolicReturn (γ.iterate k).point (γ.iterate k).period := by
  have hs := Library.Dynamics.symplecticReturn_of_external B M
  intro w hw hunit
  obtain ⟨e, he, _⟩ := g.exists_area_return hs γ
  obtain ⟨z, hz⟩ := exists_multiplier (fderiv ℝ (e.poincare γ.period) 0).toLinearMap
  have hm : HasMultiplier g γ.point γ.period z := ⟨e, he, hz⟩
  have hmk : HasMultiplier g (γ.iterate k).point (γ.iterate k).period (z ^ (k : ℕ)) := by
    obtain ⟨hdiff, hpow⟩ := e.return_power γ.apply_period he.2 k.val
    rw [Flow.PeriodicTrajectory.point_iterate, Flow.PeriodicTrajectory.period_iterate]
    refine ⟨e, ⟨he.1, hdiff⟩, ?_⟩
    rw [hpow]
    exact Multiplier.pow hz k.val
  apply hh z hm
  apply (pow_eq_one_iff_of_nonneg (norm_nonneg z) k.pos.ne').mp
  rw [← norm_pow]
  by_cases heq : z ^ (k : ℕ) = w
  · rwa [heq]
  · obtain ⟨ek, hek, hdk⟩ := g.exists_area_return hs (γ.iterate k)
    have hprod : z ^ (k : ℕ) * w = 1 := by
      have h1 := (g.hasMultiplier_iff (γ.iterate k).apply_period hek).mp hmk
      have h2 := (g.hasMultiplier_iff (γ.iterate k).apply_period hek).mp hw
      simpa only [hdk, Complex.ofReal_one] using Multiplier.product h1 h2 heq
    simpa only [norm_mul, hunit, mul_one, norm_one] using congrArg norm hprod

private theorem hyperbolic_lift_local (g : SmoothMetric B M)
    (γ : MarkedOrbit g) (hh : g.HyperbolicReturn γ.point γ.period)
    (p : UnitSphere (metric g)) (hp : sphereProjection g p = γ.point) :
    ∃ δ : MarkedOrbit (metric g),
      δ.point = p ∧ δ.period = 2 * γ.period ∧
      (metric g).HyperbolicReturn δ.point δ.period := by
  have hret : g.flow γ.period (sphereProjection g p) = sphereProjection g p := by
    rw [hp, γ.apply_period]
  have hdouble : (metric g).flow (2 * γ.period) p = p := by
    rw [two_mul, (metric g).flow.map_add]
    rcases ((sphereTwoSheeted g).fiber _ _).mp ((sphereProjection_flow g γ.period p).trans hret)
      with hw | hw
    · rw [hw, hw]
    · rw [hw, ← sphereDeck_flow, hw, (sphereTwoSheeted g).involutive]
  let δ : MarkedOrbit (metric g) :=
    ⟨p, 2 * γ.period, mul_pos (by norm_num) γ.period_pos, hdouble, (metric g).exists_flow_ne _⟩
  refine ⟨δ, rfl, rfl, (hyperbolic_iff_local g δ).mpr ?_⟩
  change g.HyperbolicReturn (sphereProjection g p) (2 * γ.period)
  rw [hp]
  have hd := hyperbolic_iterate_of_hyperbolic g γ hh 2
  simpa only [Flow.PeriodicTrajectory.point_iterate, Flow.PeriodicTrajectory.period_iterate,
    show ((2 : ℕ+) : ℕ) = 2 from rfl, Nat.cast_ofNat] using hd

omit [Fact (finrank ℝ B = 2)] in
private theorem transverse_lift_local (g : SmoothMetric B M)
    {p z : UnitSphere (metric g)} (δ : MarkedOrbit (metric g))
    (ha : Approaches (geodesicFlow (metric g)) δ.point z atBot)
    (ht : g.transverse (sphereProjection g p) (sphereProjection g δ.point)
      (sphereProjection g z)) :
    (metric g).transverse p δ.point z := by
  have _ := (metric g).sphere_compact
  have hloc : IsLocalHomeomorph (sphereProjection g) := (sphereTwoSheeted g).isLocalHomeomorph
  have hdeck_compact : IsCompact ((metric g).flow.orbit (sphereDeck g δ.point)) := by
    let δ' : MarkedOrbit (metric g) :=
      ⟨sphereDeck g δ.point, δ.period, δ.period_pos,
        by rw [← sphereDeck_flow, δ.apply_period], (metric g).exists_flow_ne _⟩
    exact compact_periodic_orbit δ'
  have hpre : (sphereProjection g) ⁻¹' g.flow.orbit (sphereProjection g δ.point) ⊆
      (metric g).flow.orbit δ.point ∪ (metric g).flow.orbit (sphereDeck g δ.point) := by
    intro w hw
    obtain ⟨t, ht'⟩ := g.flow.mem_orbit_iff.mp hw
    have he : sphereProjection g w = sphereProjection g ((metric g).flow t δ.point) := by
      rw [sphereProjection_flow, ht']
    rcases ((sphereTwoSheeted g).fiber _ _).mp he with h | h
    · exact .inl ⟨t, h.symm⟩
    · exact .inr ⟨t, (sphereDeck_flow g t δ.point).symm.trans h.symm⟩
  have htp : MDifferentiable (IB).tangent (IB).tangent (tangentMap IB IB (projection B M)) :=
    ((show ContMDiff IB IB ∞ (projection B M) from OrientationCover.contMDiff_proj
      ).contMDiff_tangentMap (m := ∞) (by simp)).mdifferentiable (by simp)
  obtain ⟨Q, hQ, hinv⟩ := tangent_local_inverse
    (f := projection B M) OrientationCover.isLocalDiffeomorph_proj z.val
  have hinv' : ∀ᶠ w in 𝓝 z, Q (tangentMap IB IB (projection B M) w.val) = w.val :=
    continuous_subtypeVal.continuousAt.tendsto.eventually hinv
  exact TransverseBranches.lift ht hloc (sphereProjection_flow g)
    (compact_periodic_orbit δ) hdeck_compact hpre ha (htp z.val) (fun _ ↦ rfl) hQ hinv'

end LiftedSpectraProof

universe u v

/-- Native proof of `GE-S2-lift`, adapting lifted multiplier equivalence,
doubled-period hyperbolic lifts, and weak-branch transversality lifting inside
`GrassmannianYangyang` using frozen `GE-S2-period` and `GE-X-symplecticReturn`. -/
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
      Approaches (geodesicFlow c.2.2.1) δ.point z atBot →
      g.transverse (c.2.2.2.1 p) (c.2.2.2.1 δ.point) (c.2.2.2.1 z) →
      c.2.2.1.transverse p δ.point z) :=
  ⟨fun γ _ ↦ multiplier_iff_local g γ,
    fun γ ↦ hyperbolic_iff_local g γ,
    fun γ hh p hp ↦ hyperbolic_lift_local g γ hh p hp,
    fun _ _ δ ha ht ↦ transverse_lift_local g δ ha ht⟩

end GrassmannianYangyang.Provider
