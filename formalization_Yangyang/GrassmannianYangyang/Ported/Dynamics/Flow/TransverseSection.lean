-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/TransverseSection.lean (last changed 7f9e95840, sha256 bd80312a183f099b42cd9b0e781cc463f3378e64dc6aa2e8c0f5d580ad3ae24a).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.Asymptotic
public import Mathlib.Topology.OpenPartialHomeomorph.Continuity

/-! # Sections and the return germ in local flow coordinates -/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p q : N}
variable {B : Type*} [TopologicalSpace B] [Zero B]

/-- A flow box centered at a marked point. Only the local product identity
is part of the data. The return time and the return germ are derived. -/
structure FlowCoordinates (φ : Flow ℝ N) (p : N) (B : Type*) [TopologicalSpace B] [Zero B]
    extends OpenPartialHomeomorph N (ℝ × B) where
  mem : p ∈ source
  center : toFun p = 0
  time : ∀ᶠ w in 𝓝 (0 : ℝ × B), invFun w = φ w.1 (invFun (0,w.2))

namespace FlowCoordinates

variable (e : FlowCoordinates φ p B) {T : ℝ}

def slice (y : B) := e.toOpenPartialHomeomorph.symm (0,y)
def project (z : N) := (e.toOpenPartialHomeomorph z).2
def clock (z : N) := (e.toOpenPartialHomeomorph z).1

theorem center_eq : e.toOpenPartialHomeomorph p = 0 := e.center
theorem target_zero : (0 : ℝ × B) ∈ e.toOpenPartialHomeomorph.target := e.center_eq ▸ e.toOpenPartialHomeomorph.map_source e.mem
@[simp] theorem slice_zero : e.slice 0 = p := by
  change e.toOpenPartialHomeomorph.symm 0 = p
  rw [← e.center_eq,e.toOpenPartialHomeomorph.left_inv e.mem]

@[simp] theorem project_center : e.project p = 0 := by simp [project,e.center_eq]
@[simp] theorem clock_center : e.clock p = 0 := by simp [clock,e.center_eq]

theorem continuousAt_slice : ContinuousAt e.slice 0 :=
  (e.toOpenPartialHomeomorph.symm.continuousAt e.target_zero).comp_of_eq
    (continuousAt_const.prodMk continuousAt_id) rfl

theorem continuousAt_project : ContinuousAt e.project p := (e.toOpenPartialHomeomorph.continuousAt e.mem).snd
theorem continuousAt_clock : ContinuousAt e.clock p := (e.toOpenPartialHomeomorph.continuousAt e.mem).fst

theorem project_slice : ∀ᶠ y in 𝓝 (0 : B), e.project (e.slice y) = y := by
  have h : Tendsto (fun y : B ↦ ((0 : ℝ),y)) (𝓝 0) (𝓝 0) :=
    tendsto_const_nhds.prodMk_nhds tendsto_id
  filter_upwards [h (e.toOpenPartialHomeomorph.open_target.mem_nhds e.target_zero)] with y hy
  unfold project slice
  rw [e.toOpenPartialHomeomorph.right_inv hy]

theorem flow_slice :
    ∀ᶠ z in 𝓝 p, φ (e.clock z) (e.slice (e.project z)) = z := by
  have h : Tendsto e.toOpenPartialHomeomorph (𝓝 p) (𝓝 0) := by simpa only [e.center_eq] using (e.toOpenPartialHomeomorph.continuousAt e.mem).tendsto
  filter_upwards [h.eventually e.time,e.toOpenPartialHomeomorph.open_source.mem_nhds e.mem] with z hz hz'
  exact hz.symm.trans (e.toOpenPartialHomeomorph.left_inv hz')

theorem project_orbit :
    ∀ᶠ t in 𝓝 (0 : ℝ), e.project (φ t p) = 0 := by
  have h : Tendsto (fun t : ℝ ↦ (t,(0 : B))) (𝓝 0) (𝓝 0) :=
    tendsto_id.prodMk_nhds tendsto_const_nhds
  filter_upwards [h.eventually e.time,h (e.toOpenPartialHomeomorph.open_target.mem_nhds e.target_zero)] with t ht ht'
  change e.toOpenPartialHomeomorph.symm (t,0) = φ t (e.slice 0) at ht
  rw [e.slice_zero] at ht
  unfold project
  rw [← ht,e.toOpenPartialHomeomorph.right_inv ht']

/-- The return at a specified period, on a neighborhood of the origin. -/
def poincare (T : ℝ) (y : B) := e.project (φ T (e.slice y))
def returnTime (T : ℝ) (y : B) := T - e.clock (φ T (e.slice y))

theorem poincare_zero (hT : φ T p = p) : e.poincare T 0 = 0 := by
  simp [poincare,hT]

theorem returnTime_zero (hT : φ T p = p) : e.returnTime T 0 = T := by
  simp [returnTime,hT]

theorem slice_tendsto : Tendsto e.slice (𝓝 0) (𝓝 p) :=
  by simpa only [e.slice_zero] using e.continuousAt_slice.tendsto

theorem end_tendsto (hT : φ T p = p) :
    Tendsto (fun y ↦ φ T (e.slice y)) (𝓝 0) (𝓝 p) := by
  have h : Continuous (φ T) := by fun_prop
  exact (show Tendsto (φ T) (𝓝 p) (𝓝 p) by simpa [hT] using h.tendsto p).comp e.slice_tendsto

theorem poincare_tendsto (hT : φ T p = p) : Tendsto (e.poincare T) (𝓝 0) (𝓝 0) :=
  (show Tendsto e.project (𝓝 p) (𝓝 0) by simpa using e.continuousAt_project.tendsto).comp (e.end_tendsto hT)

theorem returnTime_tendsto (hT : φ T p = p) : Tendsto (e.returnTime T) (𝓝 0) (𝓝 T) := by
  have h := (show Tendsto e.clock (𝓝 p) (𝓝 0) by simpa using e.continuousAt_clock.tendsto).comp (e.end_tendsto hT)
  change Tendsto (fun y ↦ T - e.clock (φ T (e.slice y))) (𝓝 0) (𝓝 T)
  simpa only [sub_zero,Function.comp_def] using (tendsto_const_nhds (x := T)).sub h

theorem poincare_flow (hT : φ T p = p) :
    ∀ᶠ y in 𝓝 (0 : B), e.slice (e.poincare T y) = φ (e.returnTime T y) (e.slice y) := by
  filter_upwards [(e.end_tendsto hT).eventually e.flow_slice] with y hy
  change φ _ (e.slice (e.poincare T y)) = _ at hy
  have hc := congrArg (φ (-e.clock (φ T (e.slice y)))) hy
  simpa only [← φ.map_add,neg_add_cancel,φ.map_zero_apply,returnTime,sub_eq_neg_add] using hc

end FlowCoordinates
end GrassmannianEquidistribution
