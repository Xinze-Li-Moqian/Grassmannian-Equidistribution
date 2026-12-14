-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Flatten.lean (last changed 7f9e95840c, sha256 e2897b11f6f5b31f83988caa0110916a67dbd213e8089c46910739467e80b119).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.SectionFamily
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-! # Flattening the local stable graph in flow coordinates -/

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

variable (w : P → ℝ)

def flatten (s : ℝ) (u : W) : W := (u.1,u.2.1,u.2.2 - w (s,u.2.1))
def unflatten (s : ℝ) (u : W) : W := (u.1,u.2.1,u.2.2 + w (s,u.2.1))

def sheetRead (s : ℝ) (z : Z) : W := flatten w s (D.read s z)
def sheetBack (s : ℝ) (u : W) : N := D.locate s (unflatten w s u)

theorem sheetRead_center (hw : w 0 = 0) : D.sheetRead w 0 (j (D.slice 0 0)) = 0 := by
  change flatten w 0 (D.coords 0 (D.slice 0 0)) = 0
  rw [D.coords_center]
  simp [flatten,show w (0,0) = 0 from hw]

theorem smooth_sheetRead (hc : ContDiffAt ℝ 1 w 0) :
    ContMDiffAt (𝓘(ℝ).prod I) 𝓘(ℝ,W) 1 (Function.uncurry (D.sheetRead w))
      (0,j (D.slice 0 0)) := by
  have h : ContDiffAt ℝ 1 (Function.uncurry (flatten w)) 0 :=
    contDiffAt_snd.fst.prodMk (contDiffAt_snd.snd.fst.prodMk
      (contDiffAt_snd.snd.snd.sub (hc.comp (0 : ℝ × W)
        (contDiffAt_fst.prodMk contDiffAt_snd.snd.fst))))
  exact (contMDiffAt_iff_contDiffAt.mpr h).comp_of_eq
    (contMDiffAt_fst.prodMk_space D.smooth_read) (Prod.ext rfl D.coords_center)

theorem smooth_unflatten (hc : ContDiffAt ℝ 1 w 0) :
    ContDiffAt ℝ 1 (Function.uncurry (unflatten w)) 0 :=
  contDiffAt_snd.fst.prodMk (contDiffAt_snd.snd.fst.prodMk
    (contDiffAt_snd.snd.snd.add (hc.comp (0 : ℝ × W)
      (contDiffAt_fst.prodMk contDiffAt_snd.snd.fst))))

theorem smooth_sheetBack (hw : w 0 = 0) (hc : ContDiffAt ℝ 1 w 0) :
    ContMDiffAt 𝓘(ℝ,ℝ × W) I 1 (fun v : ℝ × W ↦ j (D.sheetBack w v.1 v.2)) 0 := by
  have hu := smooth_unflatten w hc
  have hx : ContDiffAt ℝ 1 (fun v : ℝ × W ↦ (v.1,(unflatten w v.1 v.2).2)) 0 :=
    contDiffAt_fst.prodMk hu.snd
  exact F.smooth_comp (x := fun v : ℝ × W ↦ D.slice v.1 (unflatten w v.1 v.2).2)
    (contMDiffAt_iff_contDiffAt.mpr contDiffAt_fst) (contMDiffAt_iff_contDiffAt.mpr hu.fst)
    (D.smooth_slice.comp_of_eq (contMDiffAt_iff_contDiffAt.mpr hx) (by simp [unflatten,show w (0,0) = 0 from hw]))

theorem sheet_encode (hw : w 0 = 0) (hc : ContDiffAt ℝ 1 w 0) :
    ∀ᶠ v : ℝ × W in 𝓝 0, D.sheetRead w v.1 (j (D.sheetBack w v.1 v.2)) = v.2 := by
  have ht : Tendsto (fun v : ℝ × W ↦ (v.1,unflatten w v.1 v.2)) (𝓝 0) (𝓝 0) := by
    have h := (contDiffAt_fst.prodMk (smooth_unflatten w hc)).continuousAt
    simpa [Function.uncurry,unflatten,show w (0,0) = 0 from hw] using! h.tendsto
  filter_upwards [ht.eventually D.encode] with v hv
  unfold sheetRead sheetBack locate
  rw [hv]
  simp [flatten,unflatten]

theorem sheet_decode :
    ∀ᶠ v : ℝ × N in 𝓝 (0,D.slice 0 0),
      D.sheetBack w v.1 (D.sheetRead w v.1 (j v.2)) = v.2 := by
  filter_upwards [D.decode] with v hv
  simpa [sheetBack,sheetRead,locate,flatten,unflatten] using hv

end SectionFamily
end EmbeddedFlow
end GrassmannianEquidistribution
