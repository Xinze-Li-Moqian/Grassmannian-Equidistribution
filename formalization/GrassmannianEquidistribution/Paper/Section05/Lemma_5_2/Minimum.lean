module

public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Segment
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent.Compact

/-! # Existence of a shortest geodesic loop before corner removal -/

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

/-- The comparison with all based displacements follows by projecting
minimizing segments. Only initial vectors and times need to be compactified. -/
theorem minimal_segment [Nonempty X] (hq : IsQuotientCoveringMap q G)
    (hi : IsLocalRiemannianIsometry I I q) (hd : δ ≠ 1) :
    ∃ (z : UnitTangent I M) (T : ℝ), 0 < T ∧
      HasMonodromy q δ (fun t ↦ (flow I M (t.val * T) z).val.proj) ∧
      ∀ x : X, T ≤ dist x (δ • x) := by
  let _ := IsContMDiffRiemannianBundle.of_le (IB := I) (F := E)
    (E := fun x : M ↦ TangentSpace I x) (n := ∞) (n' := 1) (by simp)
  have := compactSpace I M
  let a : X := Classical.arbitrary X
  let R := dist a (δ • a)
  let f : unitInterval → UnitTangent I M × ℝ → M :=
    fun t p ↦ (flow I M (t.val * p.2) p.1).val.proj
  have hf : Continuous (Function.uncurry f) := by
    exact (FiberBundle.continuous_proj E (TangentSpace I)).comp
      (continuous_subtypeVal.comp ((flow I M).continuous
        ((continuous_subtypeVal.comp continuous_fst).mul (continuous_snd.comp continuous_snd))
        (continuous_fst.comp continuous_snd)))
  let S := (univ ×ˢ Icc (0 : ℝ) R) ∩ {p | HasMonodromy q δ (fun t ↦ f t p)}
  have hS : IsCompact S := (isCompact_univ.prod isCompact_Icc).inter_right
    (HasMonodromy.isClosed hq hf δ)
  obtain ⟨z,hz⟩ := exists_segment hq hi hd a
  have hne : S.Nonempty := ⟨(z,R),⟨mem_univ _,dist_nonneg,le_rfl⟩,hz⟩
  obtain ⟨⟨w,T⟩,⟨⟨-,⟨hT,hR⟩⟩,hm⟩,hmin⟩ := hS.exists_isMinOn hne continuous_snd.continuousOn
  change 0 ≤ T at hT
  change T ≤ R at hR
  change HasMonodromy q δ (fun t ↦ (flow I M (t.val * T) w).val.proj) at hm
  refine ⟨w,T,hT.lt_of_ne ?_,hm,fun x ↦ ?_⟩
  · rintro rfl
    simp only [mul_zero,Flow.map_zero_apply] at hm
    exact HasMonodromy.ne_const hq hd hm
  · rcases le_total (dist x (δ • x)) R with h|h
    · obtain ⟨u,hu⟩ := exists_segment hq hi hd x
      exact hmin (show (u,dist x (δ • x)) ∈ S from ⟨⟨mem_univ _,dist_nonneg,h⟩,hu⟩)
    · exact hR.trans h

end UnitTangent
end GrassmannianEquidistribution
