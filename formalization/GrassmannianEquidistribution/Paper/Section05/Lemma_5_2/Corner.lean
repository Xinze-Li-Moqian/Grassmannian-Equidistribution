module

public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Segment
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Corner

/-! # Equality of end velocities at the shortest displacement -/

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

/-- On a shortest loop, the two half-segments centered at the marked
point form a minimizing broken geodesic in the universal cover. -/
theorem minimal_no_corner (hq : IsQuotientCoveringMap q G)
    (hi : IsLocalRiemannianIsometry I I q)
    {z : UnitTangent I M} {T : ℝ} (hT : 0 < T)
    (hm : HasMonodromy q δ (fun t ↦ (flow I M (t.val * T) z).val.proj))
    (hmin : ∀ x : X, T ≤ dist x (δ • x)) :
    Function.Periodic (fun t ↦ (flow I M t z).val.proj) T := by
  have := hq.toContinuousConstSMul
  obtain ⟨l,hl,he⟩ := hm
  let x := l 0
  have h0 : q x = z.val.proj := by simpa [x] using congrFun hl 0
  have h1 : q x = (flow I M T z).val.proj := by
    simpa [he,hq.map_smul,x] using congrFun hl 1
  obtain ⟨v,hv,hα⟩ := exists_lift_unit hq.isCoveringMap hi z h0
  obtain ⟨w,hw,hβ⟩ := exists_lift_unit hq.isCoveringMap hi (flow I M T z) h1
  have hx := hi.isGeodesicallyCompleteAt_of_isCoveringMap hq.isCoveringMap
    (isGeodesicallyCompleteAt_of_compactSpace (I := I) (q x))
  have hd := expDomain_eq_univ_iff.mpr hx
  have hcont : Continuous (riemannianExp I X x) := by
    rw [← continuousOn_univ,← hd]
    exact continuousOn_riemannianExp x
  let α := fun t : ℝ ↦ riemannianExp I X x (t • v)
  let β := fun t : ℝ ↦ riemannianExp I X x (t • w)
  have ca : Continuous α := hcont.comp (continuous_id.smul continuous_const)
  have cb : Continuous β := hcont.comp (continuous_id.smul continuous_const)
  have ha : (fun t : unitInterval ↦ α (t.val * T)) = l := by
    refine hq.isCoveringMap.eq_of_comp_eq (ca.comp (continuous_subtypeVal.mul continuous_const))
      l.continuous ?_ 0 ?_
    · exact funext fun t ↦ (hα _).trans (congrFun hl t).symm
    · simp [α,x]
  have hab : (fun t ↦ α (t + T)) = (fun t ↦ δ • β t) := by
    refine hq.isCoveringMap.eq_of_comp_eq
      (ca.comp (continuous_id.add continuous_const)) (cb.const_smul δ) ?_ 0 ?_
    · funext t
      change q (α (t+T)) = q (δ • β t)
      rw [hq.map_smul,hα,hβ,Flow.map_add]
    · simpa [α,β,x] using (congrFun ha 1).trans he
  let s := T / 2
  have hs : 0 < s := half_pos hT
  have hv' : ‖s • v‖ = s := by rw [norm_smul,hv,mul_one,Real.norm_of_nonneg hs.le]
  have hw' : ‖(-s) • w‖ = s := by rw [neg_smul,norm_neg,norm_smul,hw,mul_one,Real.norm_of_nonneg hs.le]
  have hbound : T ≤ dist (α s) (β (-s)) := by
    rw [dist_comm]
    have hh : α s = δ • β (-s) := by
      simpa only [show -s + T = s by unfold s; ring] using congrFun hab (-s)
    rw [hh]
    exact hmin _
  have hr : SameRay ℝ (s • v) (-((-s) • w)) := by
    by_contra hn
    have h := dist_riemannianExp_lt_norm_add_norm (I := I) (p := x)
      (hd.symm ▸ mem_univ _) (hd.symm ▸ mem_univ _) hn
    rw [hv',hw',show s + s = T by unfold s; ring] at h
    exact hbound.not_gt h
  have hvw := hr.eq_of_norm_eq (by rw [norm_neg,hv',hw'])
  rw [neg_smul,neg_neg] at hvw
  have hvw' : v = w := smul_right_injective (TangentSpace I x) hs.ne' hvw
  intro t
  exact (hα (t+T)).symm.trans ((congrArg q (congrFun hab t)).trans
    ((hq.map_smul δ).trans (by unfold β; rw [← hvw']; exact hα t)))

end UnitTangent
end GrassmannianEquidistribution
