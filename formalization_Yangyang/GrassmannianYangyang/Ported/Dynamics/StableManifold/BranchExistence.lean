-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/BranchExistence.lean (last changed 7f9e95840, sha256 a31c93fcbd4280ce2af45b6db7b6054acd73e85dbd28916e085caabf1ecc67b0).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.BranchGraph
public import GrassmannianYangyang.Ported.Dynamics.StableManifold.LocalBranch
import GrassmannianYangyang.Ported.Dynamics.Flow.HomoclinicReturns

/-! # Return along a specified homoclinic branch -/

@[expose] public noncomputable section

open Filter Set Topology
open scoped Manifold ContDiff Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H]
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z]
  {I : ModelWithCorners ℝ E H} {j : N → Z} {φ : ℝ → Flow ℝ N}

namespace EmbeddedFlow

local notation "P" => ℝ × ℝ
local notation "W" => ℝ × P

namespace SectionFamily

variable {F : EmbeddedFlow I j φ} (D : SectionFamily F)
variable {D} {T : ℝ → ℝ}

variable [IsManifold I 1 Z] [T2Space N] [RegularSpace N]

/-- No rate of convergence or phase of the approach is prescribed. -/
theorem Periodic.coordinates (h : D.Periodic T) (hd : DiagonalSaddle (D.returns T 0))
    {q : N} (hq : Approaches (φ 0) (D.slice 0 0) q atTop)
    (ho : q ∉ (φ 0).orbit (D.slice 0 0)) :
    Nonempty (BranchCoordinates F (fun s ↦ D.slice s 0) q) := by
  obtain ⟨w,h0,hc,hg,hgerm⟩ := h.branch_graph hd
  obtain ⟨e,_,hes,her⟩ := D.fiber.self_of_nhds
  obtain ⟨δ,hp,ht⟩ := h.trajectory.self_of_nhds
  let γ : (φ 0).PeriodicTrajectory := ⟨D.slice 0 0,T 0,h.positive,h.closes.self_of_nhds,by
    rw [← hp]; exact δ.exists_apply_ne⟩
  obtain ⟨r,hr,hm⟩ := (hg.and (e.frequent_marks γ hq ho)).exists
  have htp : Tendsto (fun z ↦ ((0 : ℝ),e.project z)) (𝓝 (D.slice 0 0)) (𝓝 0) := by
    have he : Tendsto e.project (𝓝 (D.slice 0 0)) (𝓝 0) := by
      simpa only [e.project_center] using e.continuousAt_project.tendsto
    exact tendsto_const_nhds.prodMk_nhds he
  obtain ⟨z,⟨⟨t,hte⟩,hst,_⟩,he,hb⟩ :=
    (hm.and_eventually ((htp.eventually hr).and (D.local_branch w h0 hc hgerm))).exists
  have hf : e.poincare γ.period = D.returns T 0 := D.poincare_eq hes her T
  rw [hf] at hst
  have hz := he.mp hst
  have hpz : e.project z = (D.read 0 (j z)).2 := by
    rw [FlowCoordinates.project,her]; rfl
  change (e.project z).2 = w (0,(e.project z).1) at hz
  rw [hpz] at hz
  obtain ⟨b⟩ := hb (sub_eq_zero.mpr hz)
  exact b.transport hte

end SectionFamily
end EmbeddedFlow
end GrassmannianEquidistribution
