module

public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Multipliers
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
import GrassmannianEquidistribution.Dynamics.Flow.LiftReturn
import GrassmannianEquidistribution.Geometry.Manifold.TangentLocalInverse
import GrassmannianEquidistribution.Topology.TwoSheeted
import Mathlib.Tactic.Linarith

/-!
# Provider for GE-S2-period (Prime periods upstairs)

Adapts the covering-period dichotomy (`T` vs `2T`), deck invariance of minimal
periods, and lifted transverse return germs natively inside `GrassmannianYangyang`
using `OrientationCover`, `TwoSheeted`, `tangent_local_inverse`, and
`FlowCoordinates.liftReturn`.
-/

@[expose] public noncomputable section

open Bundle Filter Module Set TauCeti TauCeti.Manifold TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution
open GrassmannianEquidistribution.OrientationLift

section OrientationCoverPeriods

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M]
  [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => OrientationCover IB M
local notation "P" => ℝ × ℝ

private theorem periods_down_local (g : SmoothMetric B M)
    {w : (metric g).Sphere} {t : ℝ} (hr : (metric g).flow t w = w) :
    g.flow t (sphereProjection g w) = sphereProjection g w := by
  rw [← sphereProjection_flow, hr]

private theorem period_alternative_local (g : SmoothMetric B M)
    (w : (metric g).Sphere) {t : ℝ}
    (hr : g.flow t (sphereProjection g w) = sphereProjection g w) :
    (metric g).flow t w = w ∨ (metric g).flow t w = sphereDeck g w :=
  ((sphereTwoSheeted g).fiber _ _).mp ((sphereProjection_flow g t w).trans hr)

private theorem double_period_local (g : SmoothMetric B M)
    (w : (metric g).Sphere) {t : ℝ}
    (hr : g.flow t (sphereProjection g w) = sphereProjection g w) :
    (metric g).flow (2 * t) w = w := by
  rw [two_mul, (metric g).flow.map_add]
  rcases period_alternative_local g w hr with hw | hw
  · rw [hw, hw]
  · rw [hw, ← sphereDeck_flow, hw, (sphereTwoSheeted g).involutive]

private theorem projected_trajectory_local (g : SmoothMetric B M)
    (γ : (metric g).flow.PeriodicTrajectory) :
    ∃ δ : g.flow.PeriodicTrajectory,
      δ.point = sphereProjection g γ.point ∧ δ.period = γ.period :=
  ⟨⟨_, _, γ.period_pos, periods_down_local g γ.apply_period, g.exists_flow_ne _⟩, rfl, rfl⟩

private theorem period_deck_local (g : SmoothMetric B M) (w : (metric g).Sphere) :
    (metric g).flow.minimalPeriod (sphereDeck g w) = (metric g).flow.minimalPeriod w := by
  let gu := metric g
  have he : gu.flow.periods (sphereDeck g w) = gu.flow.periods w := by
    ext t
    rw [Flow.mem_periods, Flow.mem_periods, ← sphereDeck_flow]
    exact (sphereTwoSheeted g).involutive.injective.eq_iff
  have hle_of_eq : ∀ u v : gu.Sphere, gu.flow.periods u = gu.flow.periods v →
      gu.flow.minimalPeriod u ≤ gu.flow.minimalPeriod v := by
    intro u v huv
    rcases (gu.flow.minimalPeriod_nonneg v).eq_or_lt with h | h
    · have hz : gu.flow.minimalPeriod u = 0 := by
        by_contra hc
        have hpos := (gu.flow.minimalPeriod_nonneg u).lt_of_ne (Ne.symm hc)
        have hs := gu.flow.apply_minimalPeriod u
        rw [← Flow.mem_periods, huv, Flow.mem_periods] at hs
        exact (ne_of_lt (gu.flow.minimalPeriod_pos_iff.mpr
          ⟨gu.exists_flow_ne v, _, hpos.ne', hs⟩)) h
      exact hz.le.trans h.le
    · apply gu.flow.minimalPeriod_le _ h
      rw [← Flow.mem_periods, huv, Flow.mem_periods, Flow.apply_minimalPeriod]
  exact le_antisymm (hle_of_eq _ _ he) (hle_of_eq _ _ he.symm)

private theorem prime_period_local (g : SmoothMetric B M) (w : (metric g).Sphere)
    {T : ℝ} (ht : 0 < T) (hp : g.flow.minimalPeriod (sphereProjection g w) = T) :
    ((metric g).flow T w = w ∧ (metric g).flow.minimalPeriod w = T ∧
      ∀ s : ℝ, (metric g).flow s w ≠ sphereDeck g w) ∨
    ((metric g).flow T w = sphereDeck g w ∧ (metric g).flow T (sphereDeck g w) = w ∧
      (metric g).flow.minimalPeriod w = 2 * T) := by
  let gu := metric g
  have hr : g.flow T (sphereProjection g w) = sphereProjection g w := by
    rw [← hp, Flow.apply_minimalPeriod]
  have h2 := double_period_local g w hr
  have hpos : 0 < gu.flow.minimalPeriod w := gu.flow.minimalPeriod_pos_iff.mpr
    ⟨gu.exists_flow_ne w, _, (by positivity : 2 * T ≠ 0), h2⟩
  have hret := periods_down_local g (gu.flow.apply_minimalPeriod w)
  have hle : T ≤ gu.flow.minimalPeriod w := hp.ge.trans (g.flow.minimalPeriod_le hret hpos)
  rcases period_alternative_local g w hr with hw | hw
  · refine .inl ⟨hw, le_antisymm (gu.flow.minimalPeriod_le hw ht) hle, ?_⟩
    intro s hs
    have hsp : g.flow s (sphereProjection g w) = sphereProjection g w := by
      rw [← sphereProjection_flow, hs, sphereProjection_deck]
    obtain ⟨n, hn⟩ := (g.flow.apply_eq_self_iff_exists_zsmul
      (g.exists_flow_ne (sphereProjection g w))).mp hsp
    rw [hp] at hn
    have hm := (gu.flow.periods w).zsmul_mem (gu.flow.mem_periods.mpr hw) n
    rw [hn] at hm
    exact (sphereTwoSheeted g).free w (hs.symm.trans (gu.flow.mem_periods.mp hm))
  · refine .inr ⟨hw, ?_, le_antisymm (gu.flow.minimalPeriod_le h2 (by positivity)) ?_⟩
    · rw [← sphereDeck_flow, hw, (sphereTwoSheeted g).involutive]
    · have hlt : T < gu.flow.minimalPeriod w := hle.lt_of_ne fun he ↦ by
        rw [he, Flow.apply_minimalPeriod] at hw
        exact (sphereTwoSheeted g).free w hw.symm
      have hs := (g.flow.periods (sphereProjection g w)).sub_mem
        (g.flow.mem_periods.mpr hret) (g.flow.mem_periods.mpr hr)
      have hl := g.flow.minimalPeriod_le (g.flow.mem_periods.mp hs) (sub_pos.mpr hlt)
      linarith

private theorem lifted_return_local (g : SmoothMetric B M) (p : (metric g).Sphere)
    (d : FlowCoordinates g.flow (sphereProjection g p) P) {T : ℝ} (hd : g.ReturnChart T d) :
    ∃ D : FlowCoordinates (metric g).flow p P, (metric g).ReturnChart T D ∧
      D.poincare T =ᶠ[𝓝 0] d.poincare T ∧
      (g.flow T (sphereProjection g p) = sphereProjection g p →
        D.poincare (2 * T) =ᶠ[𝓝 0] d.poincare T ∘ d.poincare T) := by
  have _ := (metric g).sphere_compact
  have hloc : IsLocalHomeomorph (sphereProjection g) := (sphereTwoSheeted g).isLocalHomeomorph
  have htp : MDifferentiable (IB).tangent (IB).tangent (tangentMap IB IB (projection B M)) :=
    ((show ContMDiff IB IB ∞ (projection B M) from OrientationCover.contMDiff_proj
      ).contMDiff_tangentMap (m := ∞) (by simp)).mdifferentiable (by simp)
  obtain ⟨Q, hQ, hinv⟩ := tangent_local_inverse
    (f := projection B M) OrientationCover.isLocalDiffeomorph_proj p.val
  have hinv' : ∀ᶠ z in 𝓝 p, Q (tangentMap IB IB (projection B M) z.val) = z.val :=
    continuous_subtypeVal.continuousAt.tendsto.eventually hinv
  obtain ⟨D, hD, he⟩ := FlowCoordinates.liftReturn
    (j := fun x : (metric g).Sphere ↦ x.val) (k := fun y : g.Sphere ↦ y.val)
    hloc (sphereProjection_flow g) (htp p.val) (fun _ ↦ rfl) hQ hinv' d hd.1
  exact ⟨D, ⟨hD, hd.2.congr_of_eventuallyEq (he T)⟩, he T, fun ht ↦
    (he _).trans (by rw [two_mul]; exact d.poincare_add ht ht)⟩

end OrientationCoverPeriods

universe u v

/-- Native proof of `GE-S2-period`, adapting covering-period dichotomies and
lifted return germs directly inside `GrassmannianYangyang`. -/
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
  ⟨fun γ ↦ projected_trajectory_local g γ,
    fun w ↦ period_deck_local g w,
    fun w _ ht hp ↦ prime_period_local g w ht hp,
    fun p d _ hd ↦ lifted_return_local g p d hd⟩

end GrassmannianYangyang.Provider
