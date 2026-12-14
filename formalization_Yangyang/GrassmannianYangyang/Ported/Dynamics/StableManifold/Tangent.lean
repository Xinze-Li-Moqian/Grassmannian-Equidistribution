-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Tangent.lean (last changed 7f9e95840c, sha256 cc7a7f18cabdbe24155f115a79ed76c3f05ad63a23e39d4a5da25b0cd093d688).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Arc
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add

/-! # Detection of transverse velocities by the last coordinate -/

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

/-- Straighten a curve differentiable only at its base point. The resulting
smooth arc gives the same derivative for every differentiable ambient probe. -/
theorem tangent_arc {c : ℝ → N} (h0 : c 0 = q) (hc : ContinuousAt c 0)
    (hm : MDifferentiableAt 𝓘(ℝ) I (j ∘ c) 0)
    (hn : HasDerivAt (D.normal 0 ∘ j ∘ c) 0 0) :
    ∃ v : W, v.2.2 = 0 ∧ ∀ f : Z → ℝ, MDifferentiableAt I 𝓘(ℝ) f (j q) →
      ∀ d : ℝ, HasDerivAt (f ∘ j ∘ c) d 0 → HasDerivAt (f ∘ j ∘ D.arc v 0) d 0 := by
  let u := D.read 0 ∘ j ∘ c
  have hu : u 0 = D.origin := by simp [u,h0,origin]
  have hd : DifferentiableAt ℝ u 0 := by
    have hr : MDifferentiableAt I 𝓘(ℝ,W) (D.read 0) (j q) :=
      (D.smooth_read.comp (j q) (contMDiffAt_const.prodMk contMDiffAt_id)).mdifferentiableAt
        one_ne_zero
    exact mdifferentiableAt_iff_differentiableAt.mp (hr.comp_of_eq 0 hm (congrArg j h0))
  let v := deriv u 0
  have hv : HasDerivAt u v 0 := hd.hasDerivAt
  have hz : HasDerivAt (fun t ↦ (u t).2.2) v.2.2 0 :=
    (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt _
      ((ContinuousLinearMap.snd ℝ ℝ P).hasFDerivAt.comp_hasDerivAt _ hv)
  refine ⟨v,hz.unique hn,?_⟩
  intro f hf d hfd
  let g := f ∘ j ∘ D.back 0
  have hb : MDifferentiableAt 𝓘(ℝ,W) I (j ∘ D.back 0) D.origin :=
    (D.smooth_back.comp_of_eq (x := D.origin)
      (contMDiffAt_iff_contDiffAt.mpr (contDiffAt_const.prodMk contDiffAt_id))
      rfl).mdifferentiableAt one_ne_zero
  have hg : DifferentiableAt ℝ g D.origin :=
    mdifferentiableAt_iff_differentiableAt.mp (hf.comp_of_eq D.origin hb
      (congrArg j D.back_origin))
  have he : HasDerivAt (g ∘ u) d 0 := by
    have ht : Tendsto (fun t ↦ ((0 : ℝ),c t)) (𝓝 0) (𝓝 (0,q)) := by
      rw [← h0]
      exact tendsto_const_nhds.prodMk_nhds hc.tendsto
    apply hfd.congr_of_eventuallyEq
    filter_upwards [ht.eventually D.decode] with t ht'
    exact congrArg (f ∘ j) ht'
  have hval := he.unique (hg.hasFDerivAt.comp_hasDerivAt_of_eq _ hv hu.symm)
  have hline : HasDerivAt (fun t : ℝ ↦ D.origin + t • v) v 0 := by
    simpa using ((hasDerivAt_id' (0 : ℝ)).smul_const v).const_add D.origin
  rw [hval]
  exact hg.hasFDerivAt.comp_hasDerivAt_of_eq _ hline (by simp)

variable [IsManifold I 1 Z]

theorem detects {f : Z → ℝ} (hf : MDifferentiableAt I 𝓘(ℝ) f (j q))
    (hkill : ∀ c, BranchCurve I j (φ 0) (p 0) q c → HasDerivAt (f ∘ j ∘ c) 0 0)
    {c : ℝ → N} (h0 : c 0 = q) (hc : ContinuousAt c 0)
    (hm : MDifferentiableAt 𝓘(ℝ) I (j ∘ c) 0)
    {d : ℝ} (hd : d ≠ 0) (hfd : HasDerivAt (f ∘ j ∘ c) d 0) :
    ∃ b : ℝ, b ≠ 0 ∧ HasDerivAt (D.normal 0 ∘ j ∘ c) b 0 := by
  have ha := (D.annihilates.self_of_nhds D.zero).1
  have hg := mdifferentiableAt_iff_differentiableAt.mp (ha.comp_of_eq 0 hm (congrArg j h0))
  refine ⟨_,?_,hg.hasDerivAt⟩
  intro he
  have h := hg.hasDerivAt
  rw [he] at h
  obtain ⟨v,hv,heq⟩ := D.tangent_arc h0 hc hm h
  exact hd ((heq f hf d hfd).unique (hkill _ (D.arc_branch_zero hv)))

end BranchCoordinates
end EmbeddedFlow
end GrassmannianEquidistribution
