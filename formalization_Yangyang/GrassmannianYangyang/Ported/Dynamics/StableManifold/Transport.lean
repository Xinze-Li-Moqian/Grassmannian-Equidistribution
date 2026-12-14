-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Transport.lean (last changed 7f9e95840c, sha256 f11ccf0b27ef55926ddd82604d9cdf49b66c85366304557f5cfed99e3ef4f56b).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.BranchCoordinates
public import GrassmannianYangyang.Ported.Dynamics.StableManifold.Shift

/-! # Transporting a branch chart a finite time -/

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

include D in
theorem transport {x : N} {t : ℝ} (he : φ 0 t x = q) :
    Nonempty (BranchCoordinates F p x) := by
  let read := fun s z ↦ D.read s (F.act s t z)
  let back := fun s w ↦ φ s (-t) (D.back s w)
  have heq (s : ℝ) (z : N) : read s (j z) = D.read s (j (φ s t z)) := by
    simp only [read,F.eq]
  have hx : read 0 (j x) = D.origin := by rw [heq,he]; rfl
  have ht : Tendsto (fun v : ℝ × N ↦ (v.1,φ v.1 t v.2)) (𝓝 (0,x)) (𝓝 (0,q)) := by
    rw [← he]
    exact continuousAt_fst.tendsto.prodMk_nhds
      (F.tendsto_comp continuousAt_fst.tendsto tendsto_const_nhds continuousAt_snd.tendsto)
  refine ⟨⟨read,back,by rw [hx]; exact D.zero,?_,?_,?_,?_,?_⟩⟩
  · have hs := (F.smooth 0 t x).comp (0,j x)
      (contMDiffAt_fst.prodMk (contMDiffAt_const.prodMk contMDiffAt_snd))
    exact D.smooth_read.comp_of_eq (contMDiffAt_fst.prodMk hs)
      (by simp [F.eq,he])
  · rw [hx]
    exact F.smooth_comp (x := Function.uncurry D.back)
      (contMDiffAt_iff_contDiffAt.mpr contDiffAt_fst) contMDiffAt_const D.smooth_back
  · rw [hx]
    filter_upwards [D.encode] with v hv
    rw [heq,show back v.1 v.2 = φ v.1 (-t) (D.back v.1 v.2) from rfl,
      ← (φ v.1).map_add,add_neg_cancel,Flow.map_zero_apply]
    exact hv
  · filter_upwards [ht.eventually D.decode] with v hv
    unfold back
    rw [heq,hv,← (φ v.1).map_add,neg_add_cancel,Flow.map_zero_apply]
  · filter_upwards [ht.eventually D.branch] with v hv hz c hc h0
    rw [heq] at hz
    have h' := hv hz (fun a ↦ φ v.1 t (c a))
      (F.continuous_comp continuousAt_const continuousAt_const hc) (by rw [h0])
    have hl := stableBranch_iff_shift (φ := φ v.1) (p := p v.1)
      (c := c) (d := fun a ↦ φ v.1 t (c a)) (continuousAt_const (y := t))
      (Eventually.of_forall fun _ ↦ rfl)
    simpa only [heq] using hl.trans h'

end BranchCoordinates
end EmbeddedFlow
end GrassmannianEquidistribution
