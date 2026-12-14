-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Periodic.lean (last changed 7f9e95840, sha256 e41bdd0050071b02242b975bf08614d4c310ea4a9407080dffaeb9eeefc7aa67).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Diagonalize
public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Continuation

/-! # Periodic continuation with the corrected flight time -/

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

/-- A point on the disk and its positive period, for all sufficiently
small parameters. No primitivity is assumed or needed. -/
structure Periodic (T : ℝ → ℝ) : Prop where
  smooth : ContDiffAt ℝ 1 T 0
  positive : 0 < T 0
  closes : ∀ᶠ s in 𝓝 0, φ s (T s) (D.slice s 0) = D.slice s 0

variable {D} {T : ℝ → ℝ}

theorem Periodic.returns_zero (h : D.Periodic T) :
    ∀ᶠ s in 𝓝 0, D.returns T s 0 = 0 := by
  have ht : Tendsto (fun s : ℝ ↦ (s,(0 : P))) (𝓝 0) (𝓝 0) :=
    tendsto_id.prodMk_nhds tendsto_const_nhds
  filter_upwards [ht.eventually D.coords_slice,h.closes] with s h0 hs
  rw [returns,hs,h0]

theorem Periodic.differentiable (h : D.Periodic T) :
    ContDiffAt ℝ 1 (Function.uncurry (D.returns T)) 0 :=
  D.smooth_returns h.smooth h.closes.self_of_nhds

theorem Periodic.eventually_pos (h : D.Periodic T) : ∀ᶠ s in 𝓝 0, 0 < T s :=
  h.smooth.continuousAt.eventually (eventually_gt_nhds h.positive)

theorem periodic_continuation {t : ℝ} (ht : 0 < t) (h0 : φ 0 t (D.slice 0 0) = D.slice 0 0)
    (hd : DiagonalSaddle (D.returns (fun _ ↦ t) 0)) :
    ∃ (C : SectionFamily F) (T : ℝ → ℝ), C.slice 0 0 = D.slice 0 0 ∧ T 0 = t ∧
      C.Periodic T ∧ DiagonalSaddle (C.returns T 0) := by
  let R := D.returns (fun _ ↦ t)
  have hr : R 0 0 = 0 := by
    change (D.coords 0 (φ 0 t (D.slice 0 0))).2 = 0
    rw [h0,D.coords_center]; rfl
  obtain ⟨c,hc0,hc,hg⟩ := Saddle.continue_fixedPoint
    (D.smooth_returns contDiffAt_const h0) hr hd
  let C := D.change (ContinuousLinearEquiv.refl ℝ P) c hc hc0
  have he (s : ℝ) : C.slice s 0 = D.slice s (c s) := D.change_center _ _ _ _ s
  have he0 : C.slice 0 0 = D.slice 0 0 := by rw [he,hc0]
  let q := fun s ↦ φ s t (D.slice s (c s))
  let T := fun s ↦ t - (D.coords s (q s)).1
  have hq : q 0 = D.slice 0 0 := by simp [q,hc0,h0]
  have ht0 : T 0 = t := by simp [T,hq,D.coords_center]
  have h1 : ContDiffAt ℝ 1 (fun s ↦ (s,c s)) 0 := contDiffAt_id.prodMk hc
  have h2 : ContMDiffAt 𝓘(ℝ) I 1 (j ∘ q) 0 := by
    refine F.smooth_comp (x := fun s ↦ D.slice s (c s)) contMDiffAt_id
      contMDiffAt_const ?_
    exact D.smooth_slice.comp_of_eq (contMDiffAt_iff_contDiffAt.mpr h1) (by simp [hc0])
  have h3 := D.smooth_read.comp_of_eq (contMDiffAt_id.prodMk h2) (by simp [hq])
  have h4 : ContDiffAt ℝ 1 T 0 :=
    contDiffAt_const.sub (contMDiffAt_iff_contDiffAt.mp h3).fst
  refine ⟨C,T,he0,ht0,⟨h4,by rwa [ht0],?_⟩,?_⟩
  · have ht' := h1.continuousAt.tendsto
    simp only [hc0,Prod.mk_zero_zero] at ht'
    have htq : Tendsto q (𝓝 0) (𝓝 (D.slice 0 0)) := by
      rw [← hq]
      exact F.embedding.tendsto_nhds_iff.mpr h2.continuousAt.tendsto
    filter_upwards [ht'.eventually hg,(tendsto_id.prodMk_nhds htq).eventually D.decode]
      with s hs hdec
    have hy : (D.coords s (q s)).2 = c s := hs.mpr rfl
    change φ s (D.coords s (q s)).1 (D.slice s (D.coords s (q s)).2) = q s at hdec
    rw [hy] at hdec
    rw [he,show T s = -(D.coords s (q s)).1 + t from by unfold T; ring,
      (φ s).map_add]
    change φ s _ (q s) = _
    refine (congrArg (φ s (-(D.coords s (q s)).1)) hdec.symm).trans ?_
    rw [← (φ s).map_add,neg_add_cancel,Flow.map_zero_apply]
  · have heq : C.returns T 0 = R 0 := by
      funext y
      unfold R returns
      rw [ht0]
      simp [C,coords,change,hc0]
    rwa [heq]

end SectionFamily
end EmbeddedFlow
end GrassmannianEquidistribution
