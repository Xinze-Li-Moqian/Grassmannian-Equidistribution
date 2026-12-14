-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/ExponentialCover.lean (last changed 7f9e95840, sha256 e71d87de9c475585e733c1557ce4a212fcbcfc1dc0a008a9c338b89b8477cd8e).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Geometry.Manifold.Riemannian.Covering.Criterion
import TauCeti.Geometry.Manifold.Riemannian.Pullback.Basic
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Gauss.Polar.Basic
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Completeness
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Length
import TauCeti.Geometry.Manifold.Riemannian.WithMetric.Basic

/-!
# Exponential covering without a curvature sign

Gauss' lemma controls the *change of radius*. There is no comparison of
the full differential with the Euclidean norm in transverse directions.
-/

@[expose] public section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]

open Manifold Metric

/-- A radial lower bound on lengths suffices for completeness of the
pullback metric. Only paths starting at the origin are tested. -/
theorem isCoveringMap_of_radial_length
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    {f : F → M} (hloc : IsLocalDiffeomorph 𝓘(ℝ, F) I ∞ f)
    (hlen : ∀ w : ℝ → F, w 0 = 0 → ContDiffOn ℝ 1 w (Icc 0 1) →
      ENNReal.ofReal ‖w 1‖ ≤ pathELength I (f ∘ w) 0 1) :
    IsCoveringMap f := by
  have hinv (x : F) : (mfderiv 𝓘(ℝ, F) I f x).IsInvertible :=
    (hloc x).isInvertible_mfderiv (by simp)
  have hf : ContMDiff 𝓘(ℝ, F) I (∞ + 1) f := by simpa using hloc.contMDiff
  let g := (ContMDiffRiemannianMetric.ofIsContMDiffRiemannianBundle (IB := I) (n := ∞)
    (F := E) (V := fun y : M ↦ TangentSpace I y)).pullback f hf fun x ↦ (hinv x).injective
  have hg (x : F) (v w : TangentSpace 𝓘(ℝ, F) x) :
      g.inner x v w = inner ℝ (mfderiv 𝓘(ℝ, F) I f x v) (mfderiv 𝓘(ℝ, F) I f x w) := by
    unfold g
    rw [ContMDiffRiemannianMetric.pullback_inner,
      ContMDiffRiemannianMetric.ofIsContMDiffRiemannianBundle_inner]
    rfl
  have hF : IsLocalRiemannianIsometry 𝓘(ℝ, F) I (f ∘ WithMetric.ofWithMetric : WithMetric g → M) :=
    { contMDiff := hloc.contMDiff.comp WithMetric.contMDiff_ofWithMetric
      isInvertible_mfderiv := fun x ↦ by
        rw [WithMetric.mfderiv_comp_ofWithMetric]
        refine (hinv x.ofWithMetric).comp ?_
        rw [WithMetric.mfderiv_ofWithMetric, ← ContinuousLinearEquiv.coe_refl]
        exact ContinuousLinearMap.isInvertible_equiv
      inner_mfderiv := fun x v w ↦ by
        simp only [WithMetric.inner_def, WithMetric.mfderiv_comp_ofWithMetric,
          ContinuousLinearMap.comp_apply, hg] }
  let _ : MetricSpace (WithMetric g) := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, F) _
  let o := WithMetric.toWithMetric g 0
  have hr (x : WithMetric g) : ‖x.ofWithMetric‖ ≤ dist o x := by
    have h : ENNReal.ofReal ‖x.ofWithMetric‖ ≤ riemannianEDist 𝓘(ℝ, F) o x := by
      apply le_riemannianEDist_of_forall_le_pathELength
      intro γ h0 h1 hγ
      rw [← hF.pathELength_comp hγ, Function.comp_assoc, ← h1]
      refine hlen (WithMetric.ofWithMetric ∘ γ) ?_ ?_
      · rw [Function.comp_apply,h0]
      · exact contMDiffOn_iff_contDiffOn.mp (WithMetric.contMDiff_ofWithMetric.comp_contMDiffOn hγ)
    rw [TauCeti.IsRiemannianManifold.dist_eq_toReal_riemannianEDist 𝓘(ℝ, F)]
    simpa using ENNReal.toReal_mono (riemannianEDist_ne_top 𝓘(ℝ, F) o x) h
  have : ProperSpace (WithMetric g) := by
    apply ProperSpace.of_seq_closedBall (x := o) (tendsto_id : Tendsto (id : ℝ → ℝ) atTop atTop)
    filter_upwards with a
    apply ((isCompact_closedBall (0 : F) a).image (WithMetric.continuous_toWithMetric (g := g)))
      |>.of_isClosed_subset isClosed_closedBall
    intro x hx
    refine ⟨x.ofWithMetric,?_,rfl⟩
    rw [mem_closedBall,dist_zero_right]
    exact (hr x).trans (by rw [dist_comm]; exact hx)
  rw [← IsCoveringMap.comp_homeomorph_iff (WithMetric.homeomorph g), WithMetric.coe_homeomorph]
  exact hF.isCoveringMap fun p ↦ isGeodesicallyCompleteAt_of_completeSpace p

theorem isCoveringMap_exp_of_local {p : M}
    (hd : expDomain I M p = univ)
    (hl : IsLocalDiffeomorph 𝓘(ℝ, TangentSpace I p) I ∞ (riemannianExp I M p)) :
    IsCoveringMap (riemannianExp I M p) := by
  apply isCoveringMap_of_radial_length hl
  intro w h0 hw
  simpa only [h0,norm_zero,sub_zero,abs_norm] using
    (ofReal_abs_norm_sub_norm_le_pathELength_riemannianExp (p := p) (I := I)
      zero_le_one hw (by rw [hd]; exact mapsTo_univ _ _))

end GrassmannianEquidistribution
