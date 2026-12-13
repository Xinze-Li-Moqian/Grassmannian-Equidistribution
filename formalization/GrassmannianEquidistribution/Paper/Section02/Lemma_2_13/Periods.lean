module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_2.Directions
public import TauCeti.Dynamics.Flow.ClosedOrbit
import Mathlib.Tactic.Linarith

/-! # Prime periods on the orientation cover (`lem:lifted-kupka-smale`)

This part needs no dynamical genericity. In particular it applies to the
specific lifted metric, including periodic geodesics with nontrivial monodromy.
-/

@[expose] public section

open Bundle Set TauCeti TauCeti.Manifold Module TopologicalSpace MeasureTheory
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace GrassmannianEquidistribution.OrientationLift

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M]
  [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => OrientationCover IB M

variable [CompactSpace M] [T2Space M]

variable (g : SmoothMetric B M)

local notation "gu" => metric g

theorem periods_down {w : (gu).Sphere} {t : ℝ} (hr : (gu).flow t w = w) :
    g.flow t (sphereProjection g w) = sphereProjection g w := by
  rw [← sphereProjection_flow, hr]

theorem period_alternative (w : (gu).Sphere) {t : ℝ}
    (hr : g.flow t (sphereProjection g w) = sphereProjection g w) :
    (gu).flow t w = w ∨ (gu).flow t w = sphereDeck g w :=
  ((sphereTwoSheeted g).fiber _ _).mp ((sphereProjection_flow g t w).trans hr)

theorem double_period (w : (gu).Sphere) {t : ℝ}
    (hr : g.flow t (sphereProjection g w) = sphereProjection g w) :
    (gu).flow (2*t) w = w := by
  rw [two_mul, (gu).flow.map_add]
  rcases period_alternative g w hr with hw|hw
  · rw [hw,hw]
  · rw [hw, ← sphereDeck_flow, hw, (sphereTwoSheeted g).involutive]

theorem period_deck (w : (gu).Sphere) :
    (gu).flow.minimalPeriod (sphereDeck g w) = (gu).flow.minimalPeriod w := by
  have he : (gu).flow.periods (sphereDeck g w) = (gu).flow.periods w := by
    ext t
    rw [Flow.mem_periods, Flow.mem_periods, ← sphereDeck_flow]
    exact (sphereTwoSheeted g).involutive.injective.eq_iff
  apply le_antisymm
  · rcases ((gu).flow.minimalPeriod_nonneg w).eq_or_lt with h|h
    · have hzero : (gu).flow.minimalPeriod (sphereDeck g w) = 0 := by
        by_contra hc
        have hpos := ((gu).flow.minimalPeriod_nonneg _).lt_of_ne (Ne.symm hc)
        have hs := (gu).flow.apply_minimalPeriod (sphereDeck g w)
        rw [← Flow.mem_periods, he, Flow.mem_periods] at hs
        exact (ne_of_lt ((gu).flow.minimalPeriod_pos_iff.mpr
          ⟨(gu).exists_flow_ne w, _, hpos.ne', hs⟩)) h
      exact hzero.le.trans h.le
    · apply (gu).flow.minimalPeriod_le _ h
      rw [← Flow.mem_periods, he, Flow.mem_periods, Flow.apply_minimalPeriod]
  · rcases ((gu).flow.minimalPeriod_nonneg (sphereDeck g w)).eq_or_lt with h|h
    · have hzero : (gu).flow.minimalPeriod w = 0 := by
        by_contra hc
        have hpos := ((gu).flow.minimalPeriod_nonneg _).lt_of_ne (Ne.symm hc)
        have hs := (gu).flow.apply_minimalPeriod w
        rw [← Flow.mem_periods, ← he, Flow.mem_periods] at hs
        exact (ne_of_lt ((gu).flow.minimalPeriod_pos_iff.mpr
          ⟨(gu).exists_flow_ne _, _, hpos.ne', hs⟩)) h
      exact hzero.le.trans h.le
    · apply (gu).flow.minimalPeriod_le _ h
      rw [← Flow.mem_periods, ← he, Flow.mem_periods, Flow.apply_minimalPeriod]

/-- Either both marked lifts have prime period `T` and are on distinct
orbits, or time `T` exchanges them and they lie on one orbit of prime
period `2T`. -/
theorem prime_period (w : (gu).Sphere) {T : ℝ} (ht : 0 < T)
    (hp : g.flow.minimalPeriod (sphereProjection g w) = T) :
    ((gu).flow T w = w ∧ (gu).flow.minimalPeriod w = T ∧
      ∀ s, (gu).flow s w ≠ sphereDeck g w) ∨
    ((gu).flow T w = sphereDeck g w ∧ (gu).flow T (sphereDeck g w) = w ∧
      (gu).flow.minimalPeriod w = 2*T) := by
  have hr : g.flow T (sphereProjection g w) = sphereProjection g w := by
    rw [← hp, Flow.apply_minimalPeriod]
  have h2 := double_period g w hr
  have hpos : 0 < (gu).flow.minimalPeriod w := (gu).flow.minimalPeriod_pos_iff.mpr
    ⟨(gu).exists_flow_ne w, _, (by positivity : 2*T ≠ 0), h2⟩
  have hret := periods_down g ((gu).flow.apply_minimalPeriod w)
  have hle : T ≤ (gu).flow.minimalPeriod w := hp.ge.trans
    ((g.flow).minimalPeriod_le hret hpos)
  rcases period_alternative g w hr with hw|hw
  · refine .inl ⟨hw, le_antisymm ((gu).flow.minimalPeriod_le hw ht) hle, ?_⟩
    intro s hs
    have hsp : g.flow s (sphereProjection g w) = sphereProjection g w := by
      rw [← sphereProjection_flow, hs, sphereProjection_deck]
    obtain ⟨n,hn⟩ := (g.flow.apply_eq_self_iff_exists_zsmul
      (g.exists_flow_ne (sphereProjection g w))).mp hsp
    rw [hp] at hn
    have hm := ((gu).flow.periods w).zsmul_mem ((gu).flow.mem_periods.mpr hw) n
    rw [hn] at hm
    exact (sphereTwoSheeted g).free w (hs.symm.trans ((gu).flow.mem_periods.mp hm))
  · refine .inr ⟨hw, ?_, le_antisymm ((gu).flow.minimalPeriod_le h2 (by positivity)) ?_⟩
    · rw [← sphereDeck_flow, hw, (sphereTwoSheeted g).involutive]
    · have hlt : T < (gu).flow.minimalPeriod w := hle.lt_of_ne fun he ↦ by
        rw [he, Flow.apply_minimalPeriod] at hw
        exact (sphereTwoSheeted g).free w hw.symm
      have hs := (g.flow.periods (sphereProjection g w)).sub_mem
        (g.flow.mem_periods.mpr hret) (g.flow.mem_periods.mpr hr)
      have hl := g.flow.minimalPeriod_le (g.flow.mem_periods.mp hs) (sub_pos.mpr hlt)
      linarith

end GrassmannianEquidistribution.OrientationLift
