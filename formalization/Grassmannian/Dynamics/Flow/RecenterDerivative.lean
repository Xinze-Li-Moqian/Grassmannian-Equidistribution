module

public import Grassmannian.Dynamics.Flow.Recenter
import Mathlib.Analysis.Calculus.FDeriv.Add

/-! # Keeping a transverse disk fixed at nearby periodic points

The regular chart centered at a nearby point may be chosen by translating
the original slice. Its return at any period of that point is then the
translate of the return on the original disk, as a germ.
-/

@[expose] public noncomputable section

open Filter
open scoped Manifold Topology

namespace Grassmannian.FlowCoordinates

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}
  {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z] {j : N → Z}
  (e : FlowCoordinates φ p B)

/-- One neighborhood of the center works for all periodic points in the slice.
The neighborhood on which the two return maps agree may depend on the period. -/
theorem recenter_return (h : e.RegularDisk I j) :
    ∀ᶠ x in 𝓝 (0 : B), ∃ d : FlowCoordinates φ (e.slice x) B,
      d.Regular I j ∧ ∀ T, φ T (e.slice x) = e.slice x →
        e.poincare T =ᶠ[𝓝 x] fun y ↦ d.poincare T (y - x) + x := by
  have h0 : Tendsto (fun x ↦ ((0 : ℝ), e.slice x)) (𝓝 0) (𝓝 (0,p)) :=
    tendsto_const_nhds.prodMk_nhds e.slice_tendsto
  filter_upwards [e.recenter h, e.project_slice.eventually_nhds,
    h0.eventually e.project_shift.eventually_nhds] with x hx hproj hshift
  obtain ⟨d, hd, hslice⟩ := hx
  have hπ : ∀ᶠ w in 𝓝 (e.slice x), e.project w = d.project w + x := by
    have hs := d.clock_tendsto.prodMk_nhds (d.slice_tendsto.comp d.project_tendsto)
    have ha : Tendsto (fun w ↦ d.project w + x) (𝓝 (e.slice x)) (𝓝 x) := by
      simpa only [zero_add] using d.project_tendsto.add (tendsto_const_nhds (x := x))
    filter_upwards [d.flow_slice, hs.eventually hshift, ha.eventually hproj] with w hw hu hv
    change e.project (φ (d.clock w) (d.slice (d.project w))) =
      e.project (d.slice (d.project w)) at hu
    rw [hw, hslice] at hu
    exact hu.trans hv
  refine ⟨d, hd, fun T hT ↦ ?_⟩
  have ht : Tendsto (fun y : B ↦ y - x) (𝓝 x) (𝓝 0) := by
    exact (continuous_id.sub (continuous_const (y := x))).tendsto' x 0 (sub_self x)
  filter_upwards [((d.end_tendsto hT).comp ht).eventually hπ] with y hy
  change e.project (φ T (d.slice (y - x))) = d.poincare T (y - x) + x at hy
  rw [hslice, sub_add_cancel] at hy
  exact hy

/-- Translation identifies the two derivatives without choosing a common
return time for different periodic points. -/
theorem recenter_derivative (h : e.RegularDisk I j) :
    ∀ᶠ x in 𝓝 (0 : B), ∃ d : FlowCoordinates φ (e.slice x) B,
      d.Regular I j ∧ ∀ T, φ T (e.slice x) = e.slice x →
        DifferentiableAt ℝ (d.poincare T) 0 →
        HasFDerivAt (e.poincare T) (fderiv ℝ (d.poincare T) 0) x := by
  filter_upwards [e.recenter_return h] with x hx
  obtain ⟨d, hd, hg⟩ := hx
  refine ⟨d, hd, fun T hT hdT ↦ ?_⟩
  have ht : HasFDerivAt (fun y ↦ d.poincare T (y - x)) (fderiv ℝ (d.poincare T) 0) x := by
    rw [hasFDerivAt_comp_sub, sub_self]
    exact hdT.hasFDerivAt
  exact (ht.add_const x).congr_of_eventuallyEq (hg T hT)

end Grassmannian.FlowCoordinates
