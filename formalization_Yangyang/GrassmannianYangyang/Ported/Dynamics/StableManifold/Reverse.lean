-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Reverse.lean (last changed 7f9e95840, sha256 837b4f1aad957c5c64ef6a55a70ad23d6efa315ab3ca4783b24da134c88a1360).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Periodic
import Mathlib.Analysis.Calculus.FDeriv.Comp

/-! # The reversed return and its stable direction -/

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

theorem Periodic.reverse (h : D.Periodic T) : D.reverse.Periodic T := by
  refine ⟨h.smooth,h.positive,?_⟩
  filter_upwards [h.closes] with s hs
  change φ s (-(T s)) (D.slice s 0) = D.slice s 0
  refine (congrArg (φ s (-(T s))) hs.symm).trans ?_
  rw [← (φ s).map_add,neg_add_cancel,Flow.map_zero_apply]

theorem Periodic.inverse_return (h : D.Periodic T) :
    ∀ᶠ y in 𝓝 0, D.reverse.returns T 0 (D.returns T 0 y) = y := by
  let q := fun y ↦ φ 0 (T 0) (D.slice 0 y)
  let a := fun y ↦ (D.coords 0 (q y)).1
  have ht : Tendsto (fun y : P ↦ ((0 : ℝ),y)) (𝓝 0) (𝓝 0) :=
    tendsto_const_nhds.prodMk_nhds tendsto_id
  have hq : Tendsto q (𝓝 0) (𝓝 (D.slice 0 0)) := by
    have hl : Tendsto q (𝓝 0) (𝓝 (φ 0 (T 0) (D.slice 0 0))) :=
      F.tendsto_comp tendsto_const_nhds tendsto_const_nhds (D.slice_tendsto.comp ht)
    rwa [h.closes.self_of_nhds] at hl
  have ha : Tendsto a (𝓝 0) (𝓝 0) :=
    continuousAt_fst.tendsto.comp (D.coords_tendsto.comp
      (tendsto_const_nhds.prodMk_nhds hq))
  have ha' : Tendsto (fun y ↦ -a y) (𝓝 0) (𝓝 0) := by simpa using ha.neg
  have he : Tendsto (fun y ↦ ((0 : ℝ),-a y,y)) (𝓝 0) (𝓝 0) :=
    tendsto_const_nhds.prodMk_nhds (ha'.prodMk_nhds tendsto_id)
  filter_upwards [he.eventually D.encode,
    (tendsto_const_nhds.prodMk_nhds hq).eventually D.decode] with y henc hdec
  change φ 0 (a y) (D.slice 0 (D.returns T 0 y)) = q y at hdec
  have hy : φ 0 (-T 0) (D.slice 0 (D.returns T 0 y)) = φ 0 (-a y) (D.slice 0 y) := by
    have he' := congrArg (φ 0 (-T 0 - a y)) hdec
    unfold q at he'
    rw [← (φ 0).map_add,← (φ 0).map_add,sub_add_cancel,
      show -T 0 - a y + T 0 = -a y by ring] at he'
    exact he'
  change (D.coords 0 (φ 0 (-T 0) (D.slice 0 (D.returns T 0 y)))).2 = y
  rw [hy]
  exact congrArg Prod.snd henc

/-- In reversed time the unstable axis is the stable one. -/
def flipped (D : SectionFamily F) : SectionFamily F.reverse :=
  D.reverse.change (ContinuousLinearEquiv.prodComm ℝ ℝ ℝ) (fun _ ↦ 0) contDiffAt_const rfl

@[simp] theorem flipped_center (D : SectionFamily F) (s : ℝ) :
    D.flipped.slice s 0 = D.slice s 0 := by rw [flipped,change_center]; rfl

theorem Periodic.flipped (h : D.Periodic T) : D.flipped.Periodic T := by
  refine ⟨h.smooth,h.positive,?_⟩
  simpa only [flipped_center] using! h.reverse.closes

theorem Periodic.return_diff (h : D.Periodic T) :
    DifferentiableAt ℝ (D.returns T 0) 0 :=
  (h.differentiable.differentiableAt one_ne_zero).comp (0 : P)
    ((differentiableAt_const (c := (0 : ℝ))).prodMk differentiableAt_id)

theorem Periodic.flipped_saddle (h : D.Periodic T)
    (hd : DiagonalSaddle (D.returns T 0)) :
    DiagonalSaddle (D.flipped.returns T 0) := by
  obtain ⟨a,b,ha,ha',hb,hL⟩ := hd
  have hbn := abs_pos.mp (zero_lt_one.trans hb)
  have han := abs_pos.mp ha
  refine ⟨b⁻¹,a⁻¹,abs_pos.mpr (inv_ne_zero hbn),by rw [abs_inv]; exact inv_lt_one_of_one_lt₀ hb,
    by rw [abs_inv]; exact one_lt_inv₀ ha |>.mpr ha',fun v ↦ ?_⟩
  let L := ContinuousLinearEquiv.prodComm ℝ ℝ ℝ
  have heq : D.flipped.returns T 0 = L ∘ D.reverse.returns T 0 ∘ L := by
    funext y
    simp [SectionFamily.flipped,change,returns,coords,L]
  have hr := h.reverse.return_diff
  have hd₁ : DifferentiableAt ℝ (D.reverse.returns T 0) (L 0) := by rwa [map_zero]
  have hp := (L.hasFDerivAt.comp (0 : P)
    (hd₁.hasFDerivAt.comp (0 : P) L.hasFDerivAt)).fderiv
  rw [heq,hp,map_zero]
  have hr' : DifferentiableAt ℝ (D.reverse.returns T 0) (D.returns T 0 0) := by
    rwa [h.returns_zero.self_of_nhds]
  have hid := hr'.hasFDerivAt.comp (0 : P) h.return_diff.hasFDerivAt
  have he := hid.unique ((hasFDerivAt_id (𝕜 := ℝ) (0 : P)).congr_of_eventuallyEq
    h.inverse_return)
  rw [h.returns_zero.self_of_nhds] at he
  let z : P := (a⁻¹*v.2,b⁻¹*v.1)
  have hz : fderiv ℝ (D.returns T 0) 0 z = L v := by
    rw [hL]
    simp [z,mul_inv_cancel_left₀ han,mul_inv_cancel_left₀ hbn,L,Prod.swap]
  change L (fderiv ℝ (D.reverse.returns T 0) 0 (L v)) = L z
  rw [← hz]
  exact congrArg L (DFunLike.congr_fun he z)

end SectionFamily
end EmbeddedFlow
end GrassmannianEquidistribution
