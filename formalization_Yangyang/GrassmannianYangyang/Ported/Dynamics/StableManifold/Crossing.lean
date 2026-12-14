-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Crossing.lean (last changed 7f9e95840, sha256 7eb362b064c7f78451dc9b3619261ab566e2a2c3dbbee94343ec4415d92003c9).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Tangent
import GrassmannianYangyang.Ported.Analysis.Calculus.RegularCrossing

/-! # Persistence of a transverse intersection of the selected branches -/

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

variable [IsManifold I 1 Z] (U : BranchCoordinates F.reverse p q)

/-- The initial transverse curve need only be differentiable at zero.
Use its velocity to choose one straight arc in the unstable chart. -/
theorem transverse_arc
    (ht : TransverseBranches I j (φ 0) (p 0) (p 0) q) :
    ∃ v : W, v.2.2 = 0 ∧ ∃ d : ℝ, d ≠ 0 ∧
      HasDerivAt (fun t ↦ D.normal 0 (j (U.arc v 0 t))) d 0 := by
  obtain ⟨f,hf,hkill,c,hc,d,hd,hfd⟩ := ht
  obtain ⟨b,hb,hb'⟩ := D.detects hf hkill hc.1 hc.2.1 hc.2.2.1 hd hfd
  have hn := (U.annihilates.self_of_nhds U.zero).2 c hc
  obtain ⟨v,hv,he⟩ := U.tangent_arc hc.1 hc.2.1 hc.2.2.1 hn
  exact ⟨v,hv,b,hb,he _ (D.annihilates.self_of_nhds D.zero).1 _ hb'⟩

include D U in
/-- The continued crossing lies on the two specified immersed branches and
is transverse for each parameter. -/
theorem crossing
    (ht : TransverseBranches I j (φ 0) (p 0) (p 0) q) :
    ∃ z : ℝ → N, z 0 = q ∧ Tendsto z (𝓝 0) (𝓝 q) ∧
      ∀ᶠ s in 𝓝 0, Approaches (φ s) (p s) (z s) atTop ∧
        Approaches (φ s) (p s) (z s) atBot ∧
        TransverseBranches I j (φ s) (p s) (p s) (z s) := by
  obtain ⟨v,hv,d,hd,hd'⟩ := D.transverse_arc U ht
  let f := fun u : ℝ × ℝ ↦ D.normal u.1 (j (U.arc v u.1 u.2))
  have hf : ContDiffAt ℝ 1 f 0 := by
    have h1 : ContMDiffAt 𝓘(ℝ,ℝ × ℝ) 𝓘(ℝ) 1 Prod.fst 0 :=
      contMDiffAt_iff_contDiffAt.mpr contDiffAt_fst
    exact contMDiffAt_iff_contDiffAt.mp (D.smooth_normal.comp_of_eq
      (h1.prodMk (U.smooth_arc v)) (by simp [U.arc_zero]))
  have h0 : f 0 = 0 := by
    change D.normal 0 (j (U.arc v 0 0)) = 0
    rw [U.arc_zero]; exact D.zero
  obtain ⟨r,hr,hc,hz⟩ := regular_crossing hf h0 hd' hd
  let z := fun s ↦ U.arc v s (r s)
  have h1 : Tendsto (fun s ↦ (s,r s)) (𝓝 0) (𝓝 0) := by
    simpa only [id_eq,hr,Prod.mk_zero_zero] using
      (tendsto_id.prodMk_nhds hc.continuousAt.tendsto)
  have h2 : Tendsto z (𝓝 0) (𝓝 q) := (U.tendsto_arc v).comp h1
  have h3 := tendsto_id.prodMk_nhds h2
  refine ⟨z,by simp [z,hr],h2,?_⟩
  filter_upwards [hz,h3.eventually D.approaches,h3.eventually U.approaches,
    h3.eventually D.annihilates,h1.eventually (U.arc_in_sheet hv),
    h1.eventually (U.arc_branch hv)] with s hs ha hb hkill hu hc'
  obtain ⟨he,b,hn,hb'⟩ := hs
  obtain ⟨hm,hk⟩ := hkill he
  exact ⟨ha he,(hb hu).backward,D.normal s,hm,hk,
    fun t ↦ U.arc v s (r s+t),hc',b,hn,hb'⟩

end BranchCoordinates
end EmbeddedFlow
end GrassmannianEquidistribution
