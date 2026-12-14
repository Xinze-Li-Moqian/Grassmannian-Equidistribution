-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Change.lean (last changed 7f9e95840c, sha256 93f3b139f5cf37afb648ba34454d1a21d65830a6c9144868ab44a18af901c90e).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.SectionFamily
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-! # Changes of transverse coordinates and time reversal -/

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

/-- A fixed linear change and a moving choice of center. -/
def change (A : P ≃L[ℝ] P) (c : ℝ → P) (hc : ContDiffAt ℝ 1 c 0) (hc0 : c 0 = 0) :
    SectionFamily F where
  slice s y := D.slice s (A y + c s)
  read s z := ((D.read s z).1,A.symm ((D.read s z).2 - c s))
  smooth_slice := by
    have hh : ContDiffAt ℝ 1 (fun v : W ↦ (v.1,A v.2 + c v.1)) 0 :=
      contDiffAt_fst.prodMk ((A.contDiff.contDiffAt.comp _ contDiffAt_snd).add
        (hc.comp (0 : W) contDiffAt_fst))
    exact D.smooth_slice.comp_of_eq (contMDiffAt_iff_contDiffAt.mpr hh) (by simp [hc0])
  smooth_read := by
    rw [map_zero,hc0,add_zero]
    have hm : ContMDiffAt (𝓘(ℝ).prod I) 𝓘(ℝ,P) 1 (fun v : ℝ × Z ↦ c v.1)
        (0,j (D.slice 0 0)) := (contMDiffAt_iff_contDiffAt.mpr hc).comp_of_eq (x := (0,j (D.slice 0 0))) contMDiffAt_fst rfl
    have hs : ContDiff ℝ 1 (fun v : W × P ↦ (v.1.1,A.symm (v.1.2 - v.2))) := by fun_prop
    exact (contMDiffAt_iff_contDiffAt.mpr hs.contDiffAt).comp _
      (D.smooth_read.prodMk_space hm)
  encode := by
    have h : Tendsto (fun v : ℝ × W ↦ (v.1,v.2.1,A v.2.2 + c v.1)) (𝓝 0) (𝓝 0) := by
      have ht : ContinuousAt (fun v : ℝ × W ↦ (v.1,v.2.1,A v.2.2 + c v.1)) 0 :=
        continuousAt_fst.prodMk (continuousAt_snd.fst.prodMk
          ((A.continuous.continuousAt.comp continuousAt_snd.snd).add
            (hc.continuousAt.comp_of_eq continuousAt_fst rfl)))
      simpa [hc0] using! ht.tendsto
    filter_upwards [h.eventually D.encode] with v hv
    rw [hv,add_sub_cancel_right,A.symm_apply_apply]
  decode := by
    rw [map_zero,hc0,add_zero]
    filter_upwards [D.decode] with v hv
    rw [A.apply_symm_apply,sub_add_cancel]
    exact hv

@[simp] theorem change_center (A : P ≃L[ℝ] P) (c : ℝ → P)
    (hc : ContDiffAt ℝ 1 c 0) (hc0 : c 0 = 0) (s : ℝ) :
    (D.change A c hc hc0).slice s 0 = D.slice s (c s) := by simp [change]

/-- Keep the disk while reversing the clock. -/
def reverse : SectionFamily F.reverse where
  slice := D.slice
  read s z := (-(D.read s z).1,(D.read s z).2)
  smooth_slice := D.smooth_slice
  smooth_read := by
    have h : ContDiff ℝ 1 (fun v : W ↦ (-v.1,v.2)) := by fun_prop
    exact (contMDiffAt_iff_contDiffAt.mpr h.contDiffAt).comp _ D.smooth_read
  encode := by
    have ht : Tendsto (fun v : ℝ × W ↦ (v.1,-v.2.1,v.2.2)) (𝓝 0) (𝓝 0) := by
      have h : Continuous (fun v : ℝ × W ↦ (v.1,-v.2.1,v.2.2)) := by fun_prop
      simpa using! h.tendsto 0
    filter_upwards [ht.eventually D.encode] with v hv
    rw [Flow.reverse_apply,hv,neg_neg]
  decode := by
    filter_upwards [D.decode] with v hv
    rw [Flow.reverse_apply,neg_neg]
    exact hv

end SectionFamily
end EmbeddedFlow
end GrassmannianEquidistribution
