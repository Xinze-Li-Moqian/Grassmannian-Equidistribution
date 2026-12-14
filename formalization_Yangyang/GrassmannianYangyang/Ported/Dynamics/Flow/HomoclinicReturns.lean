-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/HomoclinicReturns.lean (last changed 7f9e95840, sha256 ea16e300caf3782aec20bef31d249d09ef306b0b03d296dbd14f5ed20dab17a6).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.StableTube

/-! # Section marks of a nontrivial asymptotic orbit

The marked points can be taken arbitrarily close to the fixed point
without ever coinciding with it. Each lies in the trapped set of the
actual local return. We retain the time parameter for transporting
the second branch through the same box.
-/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p q : N}
open Metric

namespace FlowCoordinates

local notation "P" => ℝ × ℝ
variable (γ : φ.PeriodicTrajectory) (e : FlowCoordinates φ γ.point P)
local notation "F" => e.poincare γ.period
local notation "τ" => e.returnTime γ.period

theorem clock_ok :
    ∀ᶠ z in 𝓝 γ.point, -1 < e.clock z ∧
      φ (e.clock z) (e.slice (e.project z)) = z :=
  (e.continuousAt_clock.eventually (lt_mem_nhds (by simp))).and e.flow_slice

theorem slice_eq_shift {z : N}
    (hz : φ (e.clock z) (e.slice (e.project z)) = z) :
    e.slice (e.project z) = φ (-e.clock z) z := by
  simpa only [← φ.map_add,neg_add_cancel,φ.map_zero_apply] using
    congrArg (φ (-e.clock z)) hz

variable [T2Space N] [RegularSpace N]

theorem frequent_marks (hq : Approaches φ γ.point q atTop) (ho : q ∉ φ.orbit γ.point) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), ∃ᶠ z in 𝓝 γ.point, z ∈ φ.orbit q ∧
      e.project z ∈ trappedStable F r ∧ e.project z ≠ 0 := by
  filter_upwards [e.trapped_of_approaches γ hq,self_mem_nhdsWithin] with r hr hr'
  obtain ⟨L,hL⟩ := hr
  apply frequently_iff.2
  intro U hU
  have he := e.continuousAt_project.preimage_mem_nhds
    (show closedBall (0 : P) r ∈ 𝓝 (e.project γ.point) by
      rw [e.project_center]; exact closedBall_mem_nhds _ hr')
  have ht : ∀ᶠ z in 𝓝 γ.point, e.clock z < 1 :=
    e.continuousAt_clock.eventually (gt_mem_nhds (by simp))
  obtain ⟨s,hs,h1,h2,h3,h4⟩ :=
    hq.visits γ rfl _ (inter_mem hU (inter_mem he (inter_mem ht e.flow_slice))) (L+1)
  change e.clock (φ s q) < 1 at h3
  have h5 := e.slice_eq_shift γ h4
  rw [← φ.map_add] at h5
  refine ⟨φ s q,h1,φ.mem_orbit _ _,hL (-e.clock (φ s q) + s) (by linarith)
    (e.project (φ s q)) (mem_closedBall_zero_iff.mp h2) h5,?_⟩
  intro hz
  rw [hz,e.slice_zero] at h5
  refine ho (φ.mem_orbit_iff.mpr ⟨-(-e.clock (φ s q) + s),?_⟩)
  simpa only [← φ.map_add,neg_add_cancel,φ.map_zero_apply] using
    congrArg (φ (-(-e.clock (φ s q) + s))) h5

end FlowCoordinates
end GrassmannianEquidistribution
