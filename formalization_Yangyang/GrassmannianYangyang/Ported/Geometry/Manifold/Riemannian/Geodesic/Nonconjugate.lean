-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/Nonconjugate.lean (last changed 7f9e95840c, sha256 7e3d0f3908d6e715fd7d0f581d073c3fde047a5e2959d88977ee70bc10d94c61).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Geodesic.ExponentialCover
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Jacobi.ConjugatePoints
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.ExpKernel
import TauCeti.Geometry.Manifold.IsManifold.Basic
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Basic

/-! # The exponential map at a point of a compact manifold without conjugate points -/

@[expose] public section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold Topology ENNReal

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]

variable [CompactSpace M]

theorem isLocalDiffeomorph_exp_of_no_conjugate
    (h : ∀ z : UnitTangent I M, ¬ HasConjugatePoints I
      (fun t ↦ (UnitTangent.flow I M t z).val.proj)) (p : M) :
    IsLocalDiffeomorph 𝓘(ℝ, TangentSpace I p) I ∞ (riemannianExp I M p) := by
  intro u
  by_cases hu : u = 0
  · subst u; exact isLocalDiffeomorphAt_riemannianExp_zero p
  let v := ‖u‖⁻¹ • u
  have hv : ‖v‖ = 1 := by
    unfold v
    rw [norm_smul,norm_inv,Real.norm_of_nonneg (norm_nonneg _)]
    exact inv_mul_cancel₀ (norm_ne_zero_iff.mpr hu)
  let z : UnitTangent I M := ⟨TotalSpace.mk' E p v,hv⟩
  have he : (fun t ↦ (UnitTangent.flow I M t z).val.proj) =
      (fun t : ℝ ↦ riemannianExp I M p (t • v)) := by
    funext t
    rw [riemannianExp_smul]
    exact congrArg TotalSpace.proj (UnitTangent.velocity_lift z t)
  have hn := h z
  have hγ := (UnitTangent.geodesic z).isGeodesicCurveOn
  rw [he] at hn hγ
  have hd := (isGeodesicallyCompleteAt_of_compactSpace (I := I) p).geodesicInterval_eq_univ v
  have hinj : Function.Injective (mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I M p) u) := by
    by_contra hi
    apply hn
    refine ⟨0,‖u‖,(isConjugateOn_iff_not_injective_mfderiv_riemannianExp
      hγ isPreconnected_univ hd.ge (mem_univ _) (mem_univ _) (norm_ne_zero_iff.mpr hu)).mpr ?_⟩
    rwa [show ‖u‖ • v = u from smul_inv_smul₀ (norm_ne_zero_iff.mpr hu) u]
  let e := (mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I M p) u).toLinearMap
    |>.linearEquivOfInjective hinj (by simp [TauCeti.finrank_tangentSpace])
  have hum : u ∈ expDomain I M p := by rw [expDomain_eq_univ_of_compactSpace]; trivial
  exact isLocalDiffeomorphAt_of_mfderiv_eq (contMDiffOn_riemannianExp (I := I) p)
    (isOpen_expDomain (I := I) p) hum BoundarylessManifold.isInteriorPoint (by simp)
    (e := e.toContinuousLinearEquiv) (by ext; simp [e])

theorem isCoveringMap_exp_of_no_conjugate
    (h : ∀ z : UnitTangent I M, ¬ HasConjugatePoints I
      (fun t ↦ (UnitTangent.flow I M t z).val.proj)) (p : M) :
    IsCoveringMap (riemannianExp I M p) :=
  isCoveringMap_exp_of_local (expDomain_eq_univ_of_compactSpace _)
    (isLocalDiffeomorph_exp_of_no_conjugate h p)

end GrassmannianEquidistribution
