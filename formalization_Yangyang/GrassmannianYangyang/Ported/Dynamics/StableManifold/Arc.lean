-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Arc.lean (last changed 7f9e95840, sha256 c4ed12a51832602e30d075bc9fac7335ecba9ba8e30ce15d60f3eee1cc7f7326).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.BranchCoordinates
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-! # Smooth arcs in a moving branch -/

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

variable {F : EmbeddedFlow I j φ} {p : ℝ → N} {q : N}

namespace BranchCoordinates

variable (D : BranchCoordinates F p q)

def arc (v : W) (s t : ℝ) : N := D.back s (D.origin + t • v)

@[simp] theorem arc_zero (v : W) : D.arc v 0 0 = q := by simp [arc,D.back_origin]

theorem smooth_arc (v : W) :
    ContMDiffAt 𝓘(ℝ,ℝ × ℝ) I 1 (fun u : ℝ × ℝ ↦ j (D.arc v u.1 u.2)) 0 := by
  have h : ContDiff ℝ 1 (fun u : ℝ × ℝ ↦ (u.1,D.origin + u.2 • v)) := by fun_prop
  exact D.smooth_back.comp_of_eq (contMDiffAt_iff_contDiffAt.mpr h.contDiffAt)
    (by simp [origin])

theorem tendsto_arc (v : W) :
    Tendsto (Function.uncurry (D.arc v)) (𝓝 0) (𝓝 q) := by
  have h : ContinuousAt (Function.uncurry (D.arc v)) 0 :=
    F.embedding.isInducing.continuousAt_iff.mpr (D.smooth_arc v).continuousAt
  simpa only [Function.uncurry,Prod.fst_zero,Prod.snd_zero,D.arc_zero] using h.tendsto

theorem arc_in_sheet {v : W} (hv : v.2.2 = 0) :
    ∀ᶠ u : ℝ × ℝ in 𝓝 0, D.normal u.1 (j (D.arc v u.1 u.2)) = 0 := by
  have ht : Tendsto (fun u : ℝ × ℝ ↦ (u.1,D.origin + u.2 • v))
      (𝓝 0) (𝓝 (0,D.origin)) := by
    have hc : Continuous (fun u : ℝ × ℝ ↦ (u.1,D.origin + u.2 • v)) := by fun_prop
    simpa using hc.tendsto 0
  filter_upwards [ht.eventually D.encode] with u hu
  rw [normal,arc,hu]
  simp [origin,D.zero,hv]

variable [IsManifold I 1 Z]

theorem arc_branch {v : W} (hv : v.2.2 = 0) :
    ∀ᶠ u : ℝ × ℝ in 𝓝 0, BranchCurve I j (φ u.1) (p u.1) (D.arc v u.1 u.2)
      (fun a ↦ D.arc v u.1 (u.2+a)) := by
  have ht := continuousAt_fst.tendsto.prodMk_nhds (D.tendsto_arc v)
  filter_upwards [ht.eventually D.branch,(D.arc_in_sheet hv).eventually_nhds,
    (contMDiffAt_iff_contMDiffAt_nhds (by simp)).mp (D.smooth_arc v)]
    with u hu hi hd
  have ha : ContDiff ℝ 1 (fun a : ℝ ↦ (u.1,u.2+a)) := by fun_prop
  have he : (u.1,u.2+(0 : ℝ)) = u := by simp
  have hm := hd.comp_of_eq (contMDiffAt_iff_contDiffAt.mpr ha.contDiffAt) he
  have hc : ContinuousAt (fun a ↦ D.arc v u.1 (u.2+a)) 0 :=
    F.embedding.isInducing.continuousAt_iff.mpr hm.continuousAt
  refine ⟨by simp,hc,hm.mdifferentiableAt one_ne_zero,?_⟩
  apply (hu hi.self_of_nhds _ hc (by simp [Function.uncurry])).mpr
  exact (ha.continuous.tendsto' 0 u he).eventually hi

theorem arc_branch_zero {v : W} (hv : v.2.2 = 0) :
    BranchCurve I j (φ 0) (p 0) q (D.arc v 0) := by
  simpa only [Prod.fst_zero,Prod.snd_zero,D.arc_zero,zero_add] using
    (D.arc_branch hv).self_of_nhds

end BranchCoordinates
end EmbeddedFlow
end GrassmannianEquidistribution
