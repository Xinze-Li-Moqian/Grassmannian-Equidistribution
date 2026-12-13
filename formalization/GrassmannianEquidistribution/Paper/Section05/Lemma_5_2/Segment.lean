module

public import GrassmannianEquidistribution.Topology.Covering.Loop
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Complete
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Minimizing
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Exponential

/-! # Based geodesic loops of prescribed monodromy for `lem:nondegenerate` -/

@[expose] public section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]

variable {G : Type*} [Group G] {X : Type*} [MetricSpace X] [ChartedSpace H X]
  [IsManifold I ∞ X] [RiemannianBundle (fun x : X ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ E (fun x : X ↦ TangentSpace I x)]
  [IsRiemannianManifold I X]
  [MulAction G X] {q : X → M} {δ : G}

variable [CompactSpace M]

namespace UnitTangent

omit [IsRiemannianManifold I X] in
theorem exists_lift_unit (hq : IsCoveringMap q) (hi : IsLocalRiemannianIsometry I I q)
    (z : UnitTangent I M) {x : X} (h : q x = z.val.proj) :
    ∃ u : TangentSpace I x, ‖u‖ = 1 ∧ ∀ t : ℝ,
      q (riemannianExp I X x (t • u)) = (flow I M t z).val.proj := by
  rcases z with ⟨⟨p,v⟩,hv⟩
  change q x = p at h
  subst p
  obtain ⟨u,hu⟩ := hi.mfderiv_surjective x v
  have hx := hi.isGeodesicallyCompleteAt_of_isCoveringMap hq
    (isGeodesicallyCompleteAt_of_compactSpace (I := I) (q x))
  refine ⟨u,by rw [← hi.norm_mfderiv x u,hu]; exact hv,fun t ↦ ?_⟩
  rw [← hi.riemannianExp_mfderiv hx,map_smul,hu,riemannianExp_smul,velocity_lift]

/-- A segment realizing displacement gives a unit-speed based loop
downstairs. No smooth gluing at the base point has yet been asserted. -/
theorem exists_segment (hq : IsQuotientCoveringMap q G)
    (hi : IsLocalRiemannianIsometry I I q) (hd : δ ≠ 1) (x : X) :
    ∃ z : UnitTangent I M, HasMonodromy q δ (fun t ↦
      (flow I M (t.val * dist x (δ • x)) z).val.proj) := by
  have hx := hi.isGeodesicallyCompleteAt_of_isCoveringMap hq.isCoveringMap
    (isGeodesicallyCompleteAt_of_compactSpace (I := I) (q x))
  have hne : x ≠ δ • x := by
    have := hq.isCancelSMul
    exact fun e ↦ hd (IsCancelSMul.right_cancel _ _ x (e.symm.trans (one_smul _ _).symm))
  obtain ⟨v,hv,hdist⟩ := exists_riemannianExp_eq_and_norm_eq_dist
    (expDomain_eq_univ_iff.mpr hx) (δ • x)
  have hv0 : ‖v‖ ≠ 0 := by rw [hdist]; exact (dist_pos.mpr hne).ne'
  let u := ‖v‖⁻¹ • v
  have hu : ‖u‖ = 1 := by
    simp only [u,norm_smul,norm_inv,Real.norm_of_nonneg (norm_nonneg v),inv_mul_cancel₀ hv0]
  let z : UnitTangent I M := ⟨TotalSpace.mk' E (q x) (mfderiv I I q x u),
    (hi.norm_mfderiv x u).trans hu⟩
  have he : Continuous (riemannianExp I X x) := by
    rw [← continuousOn_univ,← expDomain_eq_univ_iff.mpr hx]
    exact continuousOn_riemannianExp x
  let l : C(unitInterval,X) := ⟨fun t ↦ riemannianExp I X x ((t.val * ‖v‖) • u),
    he.comp ((continuous_subtypeVal.mul continuous_const).smul continuous_const)⟩
  refine ⟨z,l,funext fun t ↦ ?_,?_⟩
  · change q (riemannianExp I X x ((t.val * ‖v‖) • u)) = _
    rw [← hi.riemannianExp_mfderiv hx,map_smul,riemannianExp_smul,hdist,velocity_lift]
  · change riemannianExp I X x (((1 : unitInterval).val * ‖v‖) • u) =
      δ • riemannianExp I X x (((0 : unitInterval).val * ‖v‖) • u)
    simp [u,smul_inv_smul₀ hv0,hv]

end UnitTangent
end GrassmannianEquidistribution
