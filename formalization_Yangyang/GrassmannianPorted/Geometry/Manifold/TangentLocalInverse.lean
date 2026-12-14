-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/TangentLocalInverse.lean (last changed 7f9e95840, sha256 afdc70f66e81d69f05d2f2950649b9dc78aa93908b9f2e86cc1465d17c78f2e1).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Geometry.Manifold.LocalDiffeomorph
public import Mathlib.Geometry.Manifold.ContMDiffMFDeriv

/-! # A differentiable ambient inverse for a lifted direction

This local statement does not require a globally defined inverse or
a choice of a second lift of the marked point.
-/

@[expose] public noncomputable section

open Bundle Set Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
    {M N : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [TopologicalSpace N] [ChartedSpace B N]
    [IsManifold 𝓘(ℝ,B) ∞ M] [IsManifold 𝓘(ℝ,B) ∞ N]

local notation "I" => 𝓘(ℝ,B)

theorem tangent_local_inverse {f : M → N} (hf : IsLocalDiffeomorph I I ∞ f)
    (p : TangentBundle I M) :
    ∃ Q : TangentBundle I N → TangentBundle I M,
      MDifferentiableAt (I).tangent (I).tangent Q (tangentMap I I f p) ∧
      ∀ᶠ z in 𝓝 p, Q (tangentMap I I f z) = z := by
  have h := hf p.proj
  let e := h.localInverse
  have hd (x : M) (hx : x ∈ e.target) : ContMDiffAt I I ∞ e (f x) := by
    have he : f x ∈ e.source := by
      have hm := e.map_target hx
      have hn : f (e (e.invFun x)) = e.invFun x := h.localInverse_right_inv hm
      rw [show e (e.invFun x) = x from e.right_inv hx] at hn
      rwa [hn]
    exact e.contMDiffOn_toFun.contMDiffAt (e.open_source.mem_nhds he)
  have hp : p.proj ∈ e.target := h.localInverse_mem_target
  refine ⟨tangentMap I I e,?_,?_⟩
  · exact ((hd _ hp).contMDiffAt_tangentMap (X := tangentMap I I f p)
      (m := ∞) (by simp)).mdifferentiableAt (by simp)
  · have hc : Continuous (fun z : TangentBundle I M ↦ z.proj) :=
      FiberBundle.continuous_proj B (TangentSpace I)
    filter_upwards [hc.continuousAt.preimage_mem_nhds (e.open_target.mem_nhds hp)] with z hz
    have h₁ := (hd _ hz).mdifferentiableAt (by simp)
    have h₂ := (hf.contMDiff z.proj).mdifferentiableAt (by simp)
    rw [← tangentMap_comp_at z h₁ h₂]
    have hu : UniqueMDiffWithinAt I e.target z.proj := e.open_target.uniqueMDiffOn _ hz
    exact (tangentMapWithin_eq_tangentMap hu (h₁.comp _ h₂)).symm.trans
      ((tangentMapWithin_congr (fun _ h' ↦ h.localInverse_eqOn_left h') z hz).trans
        ((tangentMapWithin_eq_tangentMap hu mdifferentiableAt_id).trans
          (congrFun tangentMap_id z)))

end GrassmannianEquidistribution

