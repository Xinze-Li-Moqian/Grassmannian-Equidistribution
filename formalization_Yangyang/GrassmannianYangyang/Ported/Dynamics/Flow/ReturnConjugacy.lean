-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/ReturnConjugacy.lean (last changed 7f9e95840, sha256 2ec359bee5ab2fd41563cf8bb4c8721c494197fd73088b43a5d53bdca4575553).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.TransverseSection

/-! # Change of transverse section at a periodic point -/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p q : N}
variable {B : Type*} [TopologicalSpace B] [Zero B]

namespace FlowCoordinates

variable (e d : FlowCoordinates φ p B) {T : ℝ}

theorem project_tendsto : Tendsto e.project (𝓝 p) (𝓝 0) := by
  simpa using e.continuousAt_project.tendsto

theorem clock_tendsto : Tendsto e.clock (𝓝 p) (𝓝 0) := by
  simpa using e.continuousAt_clock.tendsto

theorem project_shift :
    ∀ᶠ z in 𝓝 ((0 : ℝ),p), e.project (φ z.1 z.2) = e.project z.2 := by
  let v := fun z : ℝ × N ↦ (z.1 + e.clock z.2,e.project z.2)
  have hv : Tendsto v (𝓝 (0,p)) (𝓝 0) := by
    have h₁ : ContinuousAt (fun w : ℝ × N ↦ w.1 + e.clock w.2) (0,p) :=
      continuousAt_fst.add (e.continuousAt_clock.comp (x := ((0 : ℝ),p)) (f := Prod.snd) continuousAt_snd)
    have h₂ : ContinuousAt (fun w : ℝ × N ↦ e.project w.2) (0,p) :=
      e.continuousAt_project.comp (x := ((0 : ℝ),p)) (f := Prod.snd) continuousAt_snd
    have h : ContinuousAt v (0,p) := h₁.prodMk h₂
    have hv₀ : v (0,p) = 0 := Prod.ext (by simp [v]) (by simp [v])
    exact hv₀ ▸ h.tendsto
  filter_upwards [hv.eventually e.time, hv (e.toOpenPartialHomeomorph.open_target.mem_nhds
    e.target_zero),continuousAt_snd.eventually e.flow_slice] with z hz hz' he
  have h : e.toOpenPartialHomeomorph.symm (v z) = φ z.1 z.2 := by
    change e.toOpenPartialHomeomorph.symm (v z) =
      φ (z.1 + e.clock z.2) (e.slice (e.project z.2)) at hz
    rw [hz,φ.map_add,he]
  unfold project
  rw [← h,e.toOpenPartialHomeomorph.right_inv hz']
  rfl

theorem project_remove (hT : φ T p = p) :
    ∀ᶠ z in 𝓝 p, d.project (φ T (e.slice (e.project z))) = d.project (φ T z) := by
  have hs : Tendsto (fun z ↦ φ T z) (𝓝 p) (𝓝 p) := by
    simpa only [hT] using (φ.continuous_toFun T).tendsto p
  have ht : Tendsto (fun z ↦ (-e.clock z,φ T z)) (𝓝 p) (𝓝 (0,p)) := by
    simpa using e.clock_tendsto.neg.prodMk_nhds hs
  filter_upwards [ht.eventually d.project_shift,e.flow_slice] with z hz he
  have he' := congrArg (φ (-e.clock z)) he
  rw [← φ.map_add,neg_add_cancel,φ.map_zero_apply] at he'
  rw [he',← φ.map_add,add_comm,φ.map_add]
  exact hz

def transition (y : B) := d.project (e.slice y)

@[simp] theorem transition_zero : e.transition d 0 = 0 := by simp [transition]

theorem transition_tendsto : Tendsto (e.transition d) (𝓝 0) (𝓝 0) :=
  d.project_tendsto.comp e.slice_tendsto

theorem transition_left :
    ∀ᶠ y in 𝓝 0, d.transition e (e.transition d y) = y := by
  filter_upwards [e.slice_tendsto.eventually (d.project_remove e (φ.map_zero_apply p)),
    e.project_slice] with y hy hy'
  simpa only [transition,φ.map_zero_apply,hy'] using hy

theorem transition_commutes (hT : φ T p = p) :
    ∀ᶠ y in 𝓝 0, e.transition d (e.poincare T y) = d.poincare T (e.transition d y) := by
  filter_upwards [(e.end_tendsto hT).eventually (e.project_remove d (φ.map_zero_apply p)),
    e.slice_tendsto.eventually (d.project_remove d hT)] with y hy hy'
  simp only [φ.map_zero_apply] at hy
  exact hy.trans hy'.symm

theorem poincare_add {S : ℝ} (hT : φ T p = p) (hS : φ S p = p) :
    ∀ᶠ y in 𝓝 0, e.poincare (S+T) y = e.poincare S (e.poincare T y) := by
  filter_upwards [(e.end_tendsto hT).eventually (e.project_remove e hS)] with y hy
  unfold poincare
  rw [φ.map_add]
  exact hy.symm

end FlowCoordinates
end GrassmannianEquidistribution
