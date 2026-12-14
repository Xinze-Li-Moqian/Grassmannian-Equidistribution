-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MinimizeLift.lean (last changed 7f9e95840c, sha256 d98e0ef2e526a71f0df5b163c9d95faff99fa2af953d1075aa249a49550505db).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Complete
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Minimizing
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Exponential
import TauCeti.AlgebraicTopology.UniversalCover.Classification.Pointed.Basic
import TauCeti.Geometry.Manifold.Topology
import Mathlib.Analysis.Convex.Contractible

/-! # Unique minimizing segments on a simply connected Riemannian cover -/

@[expose] public section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold Topology ENNReal

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]

variable {X : Type*} [TopologicalSpace X] [ChartedSpace H X] [T2Space X] [IsManifold I ∞ X]
  [RiemannianBundle (fun x : X ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ E (fun x : X ↦ TangentSpace I x)]
  [SimplyConnectedSpace X] {q : X → M}

/-- The two simply connected coverings agree by uniqueness of lifts. -/
theorem bijective_exp_on_cover (hq : IsCoveringMap q) (hi : IsLocalRiemannianIsometry I I q)
    (x : X) (hx : IsGeodesicallyCompleteAt I X x)
    (hc : IsCoveringMap (riemannianExp I M (q x))) :
    Function.Bijective (riemannianExp I X x) := by
  have : LocallyPathConnectedSpace X := I.locallyPathConnectedSpace_of_chartedSpace X
  have : LocallyPathConnectedSpace M := I.locallyPathConnectedSpace_of_chartedSpace M
  obtain ⟨e,he,he'⟩ := hc.exists_homeomorph_comp_eq_of_simplyConnectedSpace
    hq (riemannianExp_zero (q x)) (show q x = q x from rfl)
  have hcont : Continuous (riemannianExp I X x) := by
    rw [← continuousOn_univ, ← expDomain_eq_univ_iff.2 hx]
    exact continuousOn_riemannianExp x
  have h : riemannianExp I X x = e ∘ mfderiv I I q x := by
    refine hq.eq_of_comp_eq hcont (e.continuous.comp (mfderiv I I q x).continuous) ?_ 0 ?_
    · rw [← Function.comp_assoc,he']
      exact funext fun v ↦ (hi.riemannianExp_mfderiv hx v).symm
    · simp only [riemannianExp_zero,Function.comp_apply,map_zero,he]
  rw [h]
  exact e.bijective.comp (hi.isInvertible_mfderiv x).bijective

theorem dist_exp_of_injective {Y : Type*} [MetricSpace Y] [ChartedSpace H Y]
    [IsManifold I ∞ Y] [RiemannianBundle (fun x : Y ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : Y ↦ TangentSpace I x)]
    [IsRiemannianManifold I Y] [PreconnectedSpace Y] {p : Y}
    (hp : IsGeodesicallyCompleteAt I Y p) (hinj : Function.Injective (riemannianExp I Y p))
    (v : TangentSpace I p) : dist p (riemannianExp I Y p v) = ‖v‖ := by
  obtain ⟨w,hw,h⟩ := exists_riemannianExp_eq_and_norm_eq_dist
    (expDomain_eq_univ_iff.mpr hp) (riemannianExp I Y p v)
  exact h.symm.trans (congrArg norm (hinj hw))

end GrassmannianEquidistribution
