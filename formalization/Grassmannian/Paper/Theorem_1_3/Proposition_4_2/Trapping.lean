module

public import Grassmannian.Dynamics.Hyperbolicity.KupkaSmale
public import Grassmannian.Dynamics.Flow.StableTube
import Mathlib.Topology.Compactness.Compact

/-!
# Reversing a flow box and finding late homoclinic visits

The section and tube estimates hold for either direction of time.
-/

@[expose] public noncomputable section

open Filter Set Metric
open scoped Topology

namespace Grassmannian.Surfaces.Crossings

open Grassmannian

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
  filter_upwards [FlowCoordinates.trapped_of_approaches γ e hq, self_mem_nhdsWithin] with r hr hr'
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

end Grassmannian.Surfaces.Crossings
