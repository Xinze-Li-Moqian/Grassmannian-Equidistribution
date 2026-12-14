-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/Overlap.lean (last changed 7f9e95840, sha256 5e618945023ac67f243349e248022a488d40cd25c79f025e72315569627fa299).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.SmoothMotion

/-!
# Two coordinate descriptions of one time map

An identity of forward germs gives an identity of transition germs and
of the inverse differentials on corresponding tangent vectors.
-/

@[expose] public section

open Filter Set TopologicalSpace
open scoped ContDiff Topology

namespace GrassmannianEquidistribution.Microlocal.SmoothMotion

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {I J : Opens ℝ} {U W Ω Ψ : Opens E} {X Y : E → E}
  (m : SmoothMotion I U Ω X) (n : SmoothMotion J W Ψ Y)
  {x : E} {s : ℝ} {k : E → E}

theorem transition_eq (hx : x ∈ U)
    (he : n.e s =ᶠ[𝓝 x] k ∘ m.e s) :
    ((m.e s).symm.trans (n.e s)) =ᶠ[𝓝 (m.e s x)] k := by
  have hm := m.source s hx
  have ht := (m.e s).map_source hm
  have h : Tendsto (m.e s).symm (𝓝 (m.e s x)) (𝓝 x) := by
    simpa only [(m.e s).left_inv hm] using ((m.e s).symm.continuousAt ht).tendsto
  filter_upwards [h.eventually he, (m.e s).open_target.mem_nhds ht] with y hy hy'
  rw [OpenPartialHomeomorph.trans_apply, hy, Function.comp_apply, (m.e s).right_inv hy']

theorem back_eq (hx : x ∈ U) (hx' : x ∈ W)
    (he : n.e s =ᶠ[𝓝 x] k ∘ m.e s) (hk : DifferentiableAt ℝ k (m.e s x))
    {v w : E} (hv : fderiv ℝ k (m.e s x) v = w) :
    m.back s x v = n.back s x w := by
  have hm := m.source s hx
  have hn := n.source s hx'
  have h : Tendsto (m.e s).symm (𝓝 (m.e s x)) (𝓝 x) := by
    simpa only [(m.e s).left_inv hm] using
      ((m.e s).symm.continuousAt ((m.e s).map_source hm)).tendsto
  have heq : (m.e s).symm =ᶠ[𝓝 (m.e s x)] (n.e s).symm ∘ k := by
    filter_upwards [m.transition_eq n hx he,
      h.eventually ((n.e s).open_source.eventually_mem hn)] with y hy hy'
    rw [Function.comp_apply, ← hy, OpenPartialHomeomorph.trans_apply, (n.e s).left_inv hy']
  have hxk : k (m.e s x) = n.e s x := he.eq_of_nhds.symm
  have hd : DifferentiableAt ℝ (n.e s).symm (k (m.e s x)) := by
    rw [hxk]
    exact ((n.inverse s).contDiffAt
      ((n.e s).open_target.mem_nhds ((n.e s).map_source hn))).differentiableAt (by simp)
  rw [back, back, heq.fderiv_eq, fderiv_comp _ hd hk, ContinuousLinearMap.comp_apply, hv, hxk]

end GrassmannianEquidistribution.Microlocal.SmoothMotion
