module

public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianEquidistribution.Dynamics.Flow.Saddle
import Mathlib.Topology.Compactness.Compact

/-!
# Section trapping and late homoclinic visits (`GE-S3-transverse`, Step 3)

Provides time-reversal of flow coordinates and local trapping, uniform tube entry,
and arbitrarily late marked visits for trajectories and branch germs approaching
a periodic orbit.
-/

@[expose] public noncomputable section

open Filter Set Metric
open scoped Topology

namespace GrassmannianYangyang.Provider.Crossings

open GrassmannianEquidistribution

section ReverseFlow

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}
variable {B : Type*} [TopologicalSpace B] [Zero B]

/-- Negating the clock turns flow coordinates for `φ` into flow coordinates for `φ.reverse`. -/
def reverseCoords (e : FlowCoordinates φ p B) : FlowCoordinates φ.reverse p B where
  toOpenPartialHomeomorph := e.toOpenPartialHomeomorph.transHomeomorph
    { toFun := fun w : ℝ × B ↦ (-w.1, w.2)
      invFun := fun w : ℝ × B ↦ (-w.1, w.2)
      left_inv := fun w ↦ Prod.ext (neg_neg w.1) rfl
      right_inv := fun w ↦ Prod.ext (neg_neg w.1) rfl
      continuous_toFun := continuous_fst.neg.prodMk continuous_snd
      continuous_invFun := continuous_fst.neg.prodMk continuous_snd }
  mem := e.mem
  center := by
    change (-(e.toOpenPartialHomeomorph p).1, (e.toOpenPartialHomeomorph p).2) = 0
    simp [e.center_eq]
  time := by
    have hcont : Continuous (fun w : ℝ × B ↦ (-w.1, w.2)) :=
      continuous_fst.neg.prodMk continuous_snd
    have h0 : Tendsto (fun w : ℝ × B ↦ (-w.1, w.2)) (𝓝 (0 : ℝ × B)) (𝓝 (0 : ℝ × B)) := by
      have h := hcont.tendsto (0 : ℝ × B)
      simpa only [Prod.fst_zero, neg_zero, Prod.snd_zero,
        show ((0 : ℝ), (0 : B)) = 0 from rfl] using h
    filter_upwards [h0.eventually e.time] with w hw
    change e.invFun (-w.1, w.2) = φ (-w.1) (e.invFun (-0, w.2))
    simpa only [neg_zero] using hw

/-- Reversing flow coordinates preserves the transverse slice map. -/
@[simp]
theorem reverseCoords_slice (e : FlowCoordinates φ p B) (y : B) :
    (reverseCoords e).slice y = e.slice y := by
  change e.toOpenPartialHomeomorph.symm (-0, y) = e.toOpenPartialHomeomorph.symm (0, y)
  simp

/-- Reversing flow coordinates preserves the transverse projection map. -/
@[simp]
theorem reverseCoords_project (e : FlowCoordinates φ p B) (z : N) :
    (reverseCoords e).project z = e.project z := rfl

/-- Reversing flow coordinates negates the flow clock. -/
@[simp]
theorem reverseCoords_clock (e : FlowCoordinates φ p B) (z : N) :
    (reverseCoords e).clock z = -e.clock z := rfl

/-- The time-`T` Poincaré map of reversed flow coordinates is the time-`-T` Poincaré map. -/
@[simp]
theorem reverseCoords_poincare (e : FlowCoordinates φ p B) (T : ℝ) (y : B) :
    (reverseCoords e).poincare T y = e.poincare (-T) y := by
  simp [FlowCoordinates.poincare, Flow.reverse_apply]

/-- A periodic trajectory of `φ` gives a periodic trajectory of `φ.reverse` with the same mark
and period. -/
def reversePeriodic (γ : φ.PeriodicTrajectory) : φ.reverse.PeriodicTrajectory where
  point := γ.point
  period := γ.period
  period_pos := γ.period_pos
  apply_period := by
    change φ (-γ.period) γ.point = γ.point
    have h := congrArg (φ (-γ.period)) γ.apply_period.symm
    simpa only [← φ.map_add, neg_add_cancel, φ.map_zero_apply] using h
  exists_apply_ne := by
    obtain ⟨t, ht⟩ := γ.exists_apply_ne
    exact ⟨-t, by simpa [Flow.reverse_apply] using ht⟩

/-- `Approaches` at `atBot` for `φ` is `Approaches` at `atTop` for `φ.reverse`. -/
theorem approaches_reverse_iff {q : N} :
    Approaches φ.reverse p q atTop ↔ Approaches φ p q atBot := by
  constructor
  · intro h
    exact h.backward
  · intro h
    unfold Approaches at h ⊢
    rw [Flow.orbit_reverse]
    exact (h.comp tendsto_neg_atTop_atBot).congr fun t ↦ by simp [Flow.reverse_apply]

/-- Forward time shift preserves `Approaches φ p _ atBot`. -/
theorem approaches_atBot_shift {q : N} {s : ℝ} (h : Approaches φ p q atBot) :
    Approaches φ p (φ s q) atBot := by
  have he : Tendsto (fun t : ℝ ↦ t + s) atBot atBot :=
    tendsto_atBot_add_const_right atBot s tendsto_id
  exact (Tendsto.comp h he).congr fun t ↦ by simp [← φ.map_add]

end ReverseFlow

section Trapping

variable {N : Type*} [TopologicalSpace N] [T2Space N] {φ : Flow ℝ N}
local notation "P" => ℝ × ℝ

/-- The orbit carries its circle topology near the mark. -/
private theorem orbit_filter (γ : φ.PeriodicTrajectory) :
    map (fun t ↦ φ t γ.point) (𝓝 0) = 𝓝[φ.orbit γ.point] γ.point := by
  let f := fun t : ℝ ↦ (t : AddCircle γ.primitive.period)
  have ho : IsOpenMap f := QuotientAddGroup.isOpenMap_coe
  have h : Continuous f := QuotientAddGroup.continuous_mk
  have hi := (γ.primitive.continuous_circleMap.isClosedEmbedding
    γ.circleMap_primitive_injective).isEmbedding
  have he : (fun t ↦ φ t γ.point) = γ.primitive.circleMap ∘ f := by
    ext t
    simpa only [Flow.PeriodicTrajectory.point_primitive, Function.comp_apply, f] using
      (γ.primitive.circleMap_coe t).symm
  rw [he, ← map_map, ho.map_nhds_eq h.continuousAt, hi.map_nhds_eq]
  simp [f]

/-- Near the marked point, points on the periodic orbit project to `0`. -/
private theorem project_orbit_near (γ : φ.PeriodicTrajectory)
    (e : FlowCoordinates φ γ.point P) :
    ∀ᶠ z in 𝓝 γ.point, z ∈ φ.orbit γ.point → e.project z = 0 := by
  change ∀ᶠ z in 𝓝 γ.point, z ∈ φ.orbit γ.point → z ∈ {w | e.project w = 0}
  rw [← mem_nhdsWithin_iff_eventually, ← orbit_filter γ]
  exact e.project_orbit

/-- Isolating neighborhood on the section: approaching the orbit forces section coordinates
inside `V` to approach `0`. -/
theorem orbit_trap [RegularSpace N] (γ : φ.PeriodicTrajectory)
    (e : FlowCoordinates φ γ.point P) :
    ∃ V ∈ 𝓝 γ.point, ∀ W ∈ 𝓝 (0 : P),
      {z | z ∈ V → e.project z ∈ W} ∈ 𝓝ˢ (φ.orbit γ.point) := by
  obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    (inter_mem (e.toOpenPartialHomeomorph.open_source.mem_nhds e.mem) (project_orbit_near γ e))
  refine ⟨V, hv, fun W hw ↦ mem_nhdsSet_iff_forall.mpr ?_⟩
  intro z hz
  by_cases h : z ∈ V
  · have he : e.project z = 0 := (hs h).2 hz
    have ht : ContinuousAt e.project z := (e.toOpenPartialHomeomorph.continuousAt (hs h).1).snd
    exact mem_of_superset (ht.preimage_mem_nhds (he.symm ▸ hw)) fun _ hx _ ↦ hx
  · exact mem_of_superset (hc.isOpen_compl.mem_nhds h) fun _ hx hy ↦ (hx hy).elim

omit [T2Space N] in
/-- Near `0`, the Poincaré return map follows the flow with return time in `(T / 2, 2 T)`. -/
theorem bounds_near (γ : φ.PeriodicTrajectory) (e : FlowCoordinates φ γ.point P) :
    ∀ᶠ y in 𝓝 (0 : P), e.slice (e.poincare γ.period y) = φ (e.returnTime γ.period y) (e.slice y) ∧
      γ.period / 2 < e.returnTime γ.period y ∧ e.returnTime γ.period y < 2 * γ.period :=
  (e.poincare_flow γ.apply_period).and
    ((e.returnTime_tendsto γ.apply_period).eventually
      (Ioo_mem_nhds (by linarith [γ.period_pos]) (by linarith [γ.period_pos])))

/-- Uniform trapping of a `StableBranch` germ at late visits into a small section ball. -/
theorem trapped_of_stableBranch [RegularSpace N] (γ : φ.PeriodicTrajectory)
    (e : FlowCoordinates φ γ.point P) {c : ℝ → N} (hc : StableBranch φ γ.point c) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), ∃ L : ℝ, ∀ᶠ a in 𝓝 0, ∀ s ≥ L, ∀ y : P, ‖y‖ ≤ r →
      e.slice y = φ s (c a) → y ∈ trappedStable (e.poincare γ.period) r := by
  obtain ⟨V, hv, ht⟩ := orbit_trap γ e
  have h : ∀ᶠ y in 𝓝 (0 : P),
      e.slice (e.poincare γ.period y) = φ (e.returnTime γ.period y) (e.slice y) ∧
      γ.period / 2 < e.returnTime γ.period y ∧
      e.slice (e.poincare γ.period y) ∈ V ∧
      e.project (e.slice (e.poincare γ.period y)) = e.poincare γ.period y := by
    filter_upwards [bounds_near γ e, (e.poincare_tendsto γ.apply_period).eventually
      ((show ∀ᶠ x in 𝓝 (0 : P), e.slice x ∈ V from e.slice_tendsto hv).and
        e.project_slice)] with y hy hh
    exact ⟨hy.1, hy.2.1, hh⟩
  filter_upwards [(eventually_closedBall_subset h).filter_mono nhdsWithin_le_nhds,
      self_mem_nhdsWithin] with r hr hr'
  obtain ⟨L, hL_ev⟩ := hc.2 _ (ht _ (closedBall_mem_nhds _ hr'))
  refine ⟨L, ?_⟩
  filter_upwards [hL_ev, hc.1] with a hL hq s hs y hy he
  let q := c a
  have iter (n : ℕ) : ‖(e.poincare γ.period)^[n] y‖ ≤ r ∧
      ∃ t : ℝ, s + n * (γ.period / 2) ≤ t ∧
        e.slice ((e.poincare γ.period)^[n] y) = φ t q := by
    induction n with
    | zero => exact ⟨hy, s, by simp, he⟩
    | succ n ih =>
      obtain ⟨hn, t, ht', hy'⟩ := ih
      obtain ⟨hret, hmin, hv', hpr⟩ := hr (mem_closedBall_zero_iff.mpr hn)
      rw [Function.iterate_succ_apply']
      have eq : e.slice (e.poincare γ.period ((e.poincare γ.period)^[n] y)) =
          φ (e.returnTime γ.period ((e.poincare γ.period)^[n] y) + t) q := by
        rw [hret, hy', ← φ.map_add]
      have ht'' : L ≤ e.returnTime γ.period ((e.poincare γ.period)^[n] y) + t := by
        have := mul_nonneg (Nat.cast_nonneg (α := ℝ) n) (half_pos γ.period_pos).le
        linarith [γ.period_pos]
      rw [eq] at hv' hpr
      exact ⟨mem_closedBall_zero_iff.mp (hpr ▸ hL _ ht'' hv'), _, by push_cast; linarith, eq⟩
  refine ⟨fun n ↦ (iter n).1, ?_⟩
  intro W hw
  obtain ⟨K, hK⟩ := eventually_atTop.1
    (show ∀ᶠ t in atTop, φ t q ∈ V → e.project (φ t q) ∈ W from hq (ht _ hw))
  have htend : Tendsto (fun n : ℕ ↦ s + n * (γ.period / 2)) atTop atTop :=
    tendsto_atTop_add_const_left _ _ (tendsto_natCast_atTop_atTop.atTop_mul_const
      (half_pos γ.period_pos))
  apply eventually_atTop.2
  obtain ⟨n, hn⟩ := eventually_atTop.1 (htend.eventually (eventually_ge_atTop K))
  refine ⟨n + 1, ?_⟩
  rintro (_ | m) hm
  · omega
  obtain ⟨hm', t, hmt, heq⟩ := iter m
  obtain ⟨hret, hmin, hv', hpr⟩ := hr (mem_closedBall_zero_iff.mpr hm')
  rw [hret, heq, ← φ.map_add] at hv' hpr
  have hk : K ≤ e.returnTime γ.period ((e.poincare γ.period)^[m] y) + t := by
    have := (hn m (by omega)).trans hmt
    linarith [γ.period_pos]
  change (e.poincare γ.period)^[m + 1] y ∈ W
  rw [Function.iterate_succ_apply', ← hpr]
  exact hK _ hk hv'

/-- Single-orbit specialization of `trapped_of_stableBranch`. -/
theorem trapped_of_approaches [RegularSpace N] (γ : φ.PeriodicTrajectory)
    (e : FlowCoordinates φ γ.point P) {q : N} (hq : Approaches φ γ.point q atTop) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), ∃ L : ℝ, ∀ s ≥ L, ∀ y : P, ‖y‖ ≤ r →
      e.slice y = φ s q → y ∈ trappedStable (e.poincare γ.period) r := by
  have hc : StableBranch φ γ.point (fun _ ↦ q) := by
    refine ⟨Eventually.of_forall fun _ ↦ hq, fun U hU ↦ ?_⟩
    obtain ⟨L, hL⟩ := eventually_atTop.mp (hq hU)
    exact ⟨L, Eventually.of_forall fun _ ↦ hL⟩
  filter_upwards [trapped_of_stableBranch γ e hc] with r hr
  obtain ⟨L, hL⟩ := hr
  exact ⟨L, hL.self_of_nhds⟩

omit [T2Space N] in
/-- Points in a sufficiently small trapped set stay in any prescribed open tube around the
periodic orbit for all nonnegative times. -/
theorem tube_of_trapped (γ : φ.PeriodicTrajectory) (e : FlowCoordinates φ γ.point P)
    {U : Set N} (hu : U ∈ 𝓝ˢ (φ.orbit γ.point)) :
    ∀ᶠ r in 𝓝 (0 : ℝ), ∀ y ∈ trappedStable (e.poincare γ.period) r,
      ∀ t ≥ (0 : ℝ), φ t (e.slice y) ∈ U := by
  let D := Icc 0 (2 * γ.period)
  have hc : Continuous (fun w : ℝ × N ↦ φ w.1 w.2) := φ.cont'
  obtain ⟨U', ho, hsub, hle⟩ := mem_nhdsSet_iff_exists.mp hu
  have hcov : D ×ˢ {γ.point} ⊆ (fun w : ℝ × N ↦ φ w.1 w.2) ⁻¹' U' := by
    rintro ⟨t, x⟩ ⟨_, hx⟩
    exact hsub (φ.mem_orbit_of_mem_orbit t (hx.symm ▸ φ.mem_orbit_self γ.point))
  obtain ⟨A, V, _, hv, ht, hp, hbox⟩ :=
    generalized_tube_lemma (show IsCompact D from isCompact_Icc) isCompact_singleton
      (ho.preimage hc) hcov
  have hm := e.slice_tendsto (hv.mem_nhds (hp (mem_singleton γ.point)))
  filter_upwards [eventually_closedBall_subset (inter_mem hm (bounds_near γ e))] with r hr
  have hi (n : ℕ) : ∀ y ∈ trappedStable (e.poincare γ.period) r,
      ∀ t : ℝ, 0 ≤ t → t ≤ n * (γ.period / 2) → φ t (e.slice y) ∈ U := by
    induction n with
    | zero =>
      intro y hy t ht₀ ht'
      have hy' := hr (mem_closedBall_zero_iff.mpr (hy.1 0))
      have htv : t ∈ D := ⟨ht₀, by push_cast at ht'; linarith [γ.period_pos]⟩
      exact hle (hbox (show (t, e.slice y) ∈ A ×ˢ V from ⟨ht htv, hy'.1⟩))
    | succ n ih =>
      intro y hy t ht₀ ht'
      have hy' := hr (mem_closedBall_zero_iff.mpr (hy.1 0))
      change e.slice y ∈ V ∧
        e.slice (e.poincare γ.period y) = φ (e.returnTime γ.period y) (e.slice y) ∧
        γ.period / 2 < e.returnTime γ.period y ∧ e.returnTime γ.period y < 2 * γ.period at hy'
      by_cases h : t ≤ e.returnTime γ.period y
      · have htv : t ∈ D := ⟨ht₀, h.trans hy'.2.2.2.le⟩
        exact hle (hbox (show (t, e.slice y) ∈ A ×ˢ V from ⟨ht htv, hy'.1⟩))
      · have h' := ih _ (trappedStable.mapsTo hy) (t - e.returnTime γ.period y)
          (sub_nonneg.mpr (le_of_not_ge h)) (by push_cast at ht'; linarith [hy'.2.2.1])
        rw [hy'.2.1, ← φ.map_add, sub_add_cancel] at h'
        exact h'
  intro y hy t ht₀
  obtain ⟨n, hn⟩ := exists_nat_gt (t / (γ.period / 2))
  exact hi n y hy t ht₀ ((div_lt_iff₀ (half_pos γ.period_pos)).mp hn).le

omit [T2Space N] in
/-- Points in a sufficiently small trapped set approach the periodic orbit in continuous time. -/
theorem approaches_of_trapped (γ : φ.PeriodicTrajectory) (e : FlowCoordinates φ γ.point P) :
    ∀ᶠ r in 𝓝 (0 : ℝ), ∀ y ∈ trappedStable (e.poincare γ.period) r,
      Approaches φ γ.point (e.slice y) atTop := by
  filter_upwards [eventually_closedBall_subset (e.poincare_flow γ.apply_period)] with r hr
  intro y hy U hu
  obtain ⟨d, hd, h⟩ := ((show ∀ᶠ d in 𝓝[>] (0 : ℝ), 0 < d from self_mem_nhdsWithin).and
    ((tube_of_trapped γ e hu).filter_mono nhdsWithin_le_nhds)).exists
  obtain ⟨n, hn⟩ := eventually_atTop.1
    (show ∀ᶠ m : ℕ in atTop, (e.poincare γ.period)^[m] y ∈ closedBall (0 : P) d from
      hy.2 (closedBall_mem_nhds _ hd))
  have ht : (e.poincare γ.period)^[n] y ∈ trappedStable (e.poincare γ.period) d := by
    refine ⟨fun i ↦ ?_, ?_⟩
    · rw [← Function.iterate_add_apply]
      exact mem_closedBall_zero_iff.mp (hn _ (Nat.le_add_left ..))
    · exact (hy.2.comp (tendsto_add_atTop_nat n)).congr fun m ↦
        Function.iterate_add_apply (e.poincare γ.period) m n y
  have hm (k : ℕ) : ∃ s, e.slice ((e.poincare γ.period)^[k] y) = φ s (e.slice y) := by
    induction k with
    | zero => exact ⟨0, (φ.map_zero_apply _).symm⟩
    | succ k ih =>
      obtain ⟨s, hs⟩ := ih
      refine ⟨e.returnTime γ.period ((e.poincare γ.period)^[k] y) + s, ?_⟩
      have hk := hr (mem_closedBall_zero_iff.mpr (hy.1 k))
      rw [Function.iterate_succ_apply', hk, hs, φ.map_add]
  obtain ⟨s, hs⟩ := hm n
  refine eventually_atTop.2 ⟨s, fun t hts ↦ ?_⟩
  have ht' := h _ ht (t - s) (sub_nonneg.mpr hts)
  rw [hs, ← φ.map_add, sub_add_cancel] at ht'
  exact ht'

/-- An off-orbit trajectory approaching `γ` visits every neighborhood of `γ.point` at
arbitrarily late times with nonzero trapped section projection. -/
theorem exists_late_trapped_visit [RegularSpace N] (γ : φ.PeriodicTrajectory)
    (e : FlowCoordinates φ γ.point P) {q : N}
    (hq : Approaches φ γ.point q atTop) (ho : q ∉ φ.orbit γ.point) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ (L : ℝ) (U : Set N), U ∈ 𝓝 γ.point →
      ∃ s ≥ L, φ s q ∈ U ∧ |e.clock (φ s q)| < 1 ∧
        φ (e.clock (φ s q)) (e.slice (e.project (φ s q))) = φ s q ∧
        e.project (φ s q) ∈ trappedStable (e.poincare γ.period) r ∧
        e.project (φ s q) ≠ 0 := by
  filter_upwards [trapped_of_approaches γ e hq, self_mem_nhdsWithin] with r hr hr'
  obtain ⟨L₀, hL₀⟩ := hr
  intro L U hU
  have he := e.continuousAt_project.preimage_mem_nhds
    (show closedBall (0 : P) r ∈ 𝓝 (e.project γ.point) by
      rw [e.project_center]; exact closedBall_mem_nhds _ hr')
  have ht : ∀ᶠ z in 𝓝 γ.point, |e.clock z| < 1 :=
    (continuous_abs.continuousAt.comp e.continuousAt_clock).eventually
      (by simpa [e.clock_center] using gt_mem_nhds (zero_lt_one : (0 : ℝ) < 1))
  obtain ⟨s, hs, h1, h2, h3, h4⟩ :=
    hq.visits γ rfl _ (inter_mem hU (inter_mem he (inter_mem ht e.flow_slice))) (max L (L₀ + 1))
  change |e.clock (φ s q)| < 1 at h3
  have hslice : e.slice (e.project (φ s q)) = φ (-e.clock (φ s q) + s) q := by
    have h5 := congrArg (φ (-e.clock (φ s q))) h4
    simpa only [← φ.map_add, neg_add_cancel, φ.map_zero_apply] using h5
  have hge : L₀ ≤ -e.clock (φ s q) + s := by
    have hlt := (abs_lt.mp h3).2
    linarith [le_max_right L (L₀ + 1)]
  have htrap := hL₀ (-e.clock (φ s q) + s) hge (e.project (φ s q))
    (mem_closedBall_zero_iff.mp h2) hslice
  refine ⟨s, (le_max_left L (L₀ + 1)).trans hs, h1, h3, h4, htrap, fun hz ↦ ?_⟩
  rw [hz, e.slice_zero] at hslice
  refine ho (φ.mem_orbit_iff.mpr ⟨-(-e.clock (φ s q) + s), ?_⟩)
  simpa only [← φ.map_add, neg_add_cancel, φ.map_zero_apply] using
    congrArg (φ (-(-e.clock (φ s q) + s))) hslice

end Trapping

end GrassmannianYangyang.Provider.Crossings
