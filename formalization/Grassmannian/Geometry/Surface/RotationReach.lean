module

public import Grassmannian.Geometry.Surface.RelativeAngle
public import Grassmannian.Geometry.UnitTangentBundle.Surface
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.HopfRinow

/-! # Reaching any direction by two rotations and one geodesic segment -/

@[expose] public noncomputable section

open Bundle Filter Module Set TauCeti TauCeti.Manifold Real
open scoped ContDiff Manifold Topology
open Grassmannian.Surface

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M)
    (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "IB" => 𝓘(ℝ, B)
local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace IB x)
local notation "Θ" => AddCircle (2 * π)

omit [CompactSpace M] [T2Space M] in
theorem turn_open (t : Θ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsOpenMap (turn o t : S → S) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  have hc : Continuous (turn o (-t)) :=
    (continuous_turn o).comp (continuous_const.prodMk continuous_id)
  intro U hU
  have he : turn o t '' U = turn o (-t) ⁻¹' U := by
    ext z
    constructor
    · rintro ⟨w,hw,rfl⟩
      simpa only [mem_preimage, ← turn_add, neg_add_cancel, turn_zero] using hw
    · intro hz
      exact ⟨_, hz, by rw [← turn_add, add_neg_cancel, turn_zero]⟩
  rw [he]
  exact hU.preimage hc

variable [SecondCountableTopology M] [ConnectedSpace M]

/-- The endpoints may project to the same base point. In that case the
geodesic segment has length zero. -/
theorem turn_flow_turn (z w : S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∃ (α : Θ) (s : ℝ) (β : Θ), turn o β (g.flow s (turn o α z)) = w := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
  have _ : CompleteSpace M := completeSpace_iff_isComplete_univ.mpr isCompact_univ.isComplete
  let x := z.val.proj
  let y := w.val.proj
  suffices ∃ (s : ℝ) (v : S), v.val.proj = x ∧ (g.flow s v).val.proj = y by
    obtain ⟨s,v,hx,hy⟩ := this
    obtain ⟨α,ha⟩ := exists_turn o (z := z) (w := v) hx
    obtain ⟨β,hb⟩ := exists_turn o (z := g.flow s v) (w := w) hy.symm
    exact ⟨α,s,β,by rw [ha,hb]⟩
  by_cases hxy : x = y
  · exact ⟨0,z,rfl,by rw [Flow.map_zero_apply]; exact hxy⟩
  have hexp : expDomain IB M x = univ :=
    ((tfae_expDomain_eq_univ (I := IB) x).out 3 1).mp ‹CompleteSpace M›
  obtain ⟨v, hv, hd⟩ := exists_riemannianExp_eq_and_norm_eq_dist (I := IB) (M := M) hexp y
  have hne : v ≠ 0 := fun he ↦ hxy (dist_eq_zero.mp (hd.symm.trans (he ▸ norm_zero)))
  let u : TangentSpace IB x := ‖v‖⁻¹ • v
  refine ⟨‖v‖, ⟨TotalSpace.mk' B x u, by
    dsimp only [u]
    rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hne)]⟩, rfl, ?_⟩
  change (UnitTangent.flow IB M ‖v‖ _).val.proj = y
  rw [UnitTangent.velocity_lift]
  change maximalGeodesic IB M x u ‖v‖ = y
  rw [← riemannianExp_smul (I := IB) x u ‖v‖, show ‖v‖ • u = v by
    dsimp only [u]
    rw [smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hne), one_smul], hv]

end Grassmannian.Surfaces
