-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Diagonalize.lean (last changed 7f9e95840c, sha256 7da99d04189133adfc8bfd1414874757230895bb896f734922f33a796f0d8c10).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.RegularSection
public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Change
public import GrassmannianYangyang.Ported.Dynamics.Flow.SaddleSection

/-! # Putting the central return in stable and unstable coordinates -/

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

theorem poincare_eq {s : ℝ} {e : FlowCoordinates (φ s) (D.slice s 0) P}
    (hs : e.slice = D.slice s) (hr : ⇑e.toOpenPartialHomeomorph = D.coords s)
    (T : ℝ → ℝ) :
    e.poincare (T s) = D.returns T s := by
  funext y
  rw [FlowCoordinates.poincare,FlowCoordinates.project,hs,hr]
  rfl

variable [IsManifold I 1 Z]

theorem diagonalize {p : N} (hp : D.slice 0 0 = p)
    {T : ℝ} (ht : φ 0 T p = p) {d : FlowCoordinates (φ 0) p P}
    (hd : d.Regular I j) (hs : DiagonalSaddle (d.poincare T)) :
    ∃ C : SectionFamily F, C.slice 0 0 = p ∧
      DiagonalSaddle (C.returns (fun _ ↦ T) 0) := by
  subst p
  obtain ⟨e,he,hes,her⟩ := D.fiber.self_of_nhds
  have hh := D.smooth_returns (T := fun _ ↦ T) contDiffAt_const ht
  have h' : DifferentiableAt ℝ (e.poincare T) 0 := by
    rw [D.poincare_eq hes her (fun _ ↦ T)]
    exact (hh.differentiableAt one_ne_zero).comp (0 : P)
      ((differentiableAt_const (c := (0 : ℝ))).prodMk differentiableAt_id)
  obtain ⟨L,hL⟩ := hd.diagonalize he ht hs h'
  refine ⟨D.change L (fun _ ↦ 0) contDiffAt_const rfl,by simp,?_⟩
  rw [e.linearChange_poincare,D.poincare_eq hes her (fun _ ↦ T)] at hL
  simpa only [returns,coords,change,add_zero,sub_zero,Function.comp_def] using! hL

end SectionFamily
end EmbeddedFlow
end GrassmannianEquidistribution
