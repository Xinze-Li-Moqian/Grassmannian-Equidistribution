/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license.
Adapted from TauCeti PR #56495, merge 5a51bf5a3e70.
-/
module

public import TauCeti.Geometry.Manifold.Riemannian.Orientation.AlmostComplex
public import TauCeti.Geometry.Manifold.Riemannian.VolumeForm
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.HermitianLine
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import TauCeti.Analysis.InnerProductSpace.SkewSymmetric.Basic
import TauCeti.Geometry.Manifold.Riemannian.Orientation.Preserving
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Polarization
import TauCeti.Geometry.Manifold.VectorBundle.UnitSection

/-!
# Hermitian curvature of an oriented Riemannian surface

The Levi-Civita connection preserves the positive tangent-plane quarter-turn.
The induced Hermitian line curvature is minus Gaussian curvature times the
oriented area form, in the scalar-curvature convention used here.

The local unit-section and curvature polarization arguments are adapted
from TauCeti PR #56495.
-/

public noncomputable section

open Bundle CovariantDerivative Filter Module Set TauCeti
open scoped Bundle ContDiff InnerProductSpace Manifold Topology

namespace GrassmannianYangyang.Library.GaussBonnet

section Unitarity

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M] [IsManifold I ∞ M]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
  {V : M → Type*} [TopologicalSpace (TotalSpace F V)]
  [∀ x, NormedAddCommGroup (V x)] [∀ x, InnerProductSpace ℝ (V x)]
  [FiberBundle F V] [VectorBundle ℝ F V] [ContMDiffVectorBundle ∞ F V I]
  [IsContMDiffRiemannianBundle I ∞ F V]
  {cov : CovariantDerivative I F V} {J : Π x : M, V x →L[ℝ] V x}

omit [FiniteDimensional ℝ E] [T2Space M] [IsManifold I ∞ M] in
/-- For a metric connection on a bundle of rank two with a field `J` of skew-adjoint complex
structures, `∇_v (J u) = J ∇_v u` at a point near which the section `u` has unit length. -/
private theorem parallel_on_unit_section (hcov : cov.IsMetricCompatible)
    (hF : finrank ℝ F = 2)
    (hJ : ContMDiff I (I.prod 𝓘(ℝ, F →L[ℝ] F)) ∞
      (fun x ↦ TotalSpace.mk' (F →L[ℝ] F) (E := fun y ↦ V y →L[ℝ] V y) x (J x)))
    (hskew : ∀ x (a b : V x), ⟪J x a, b⟫_ℝ = -⟪a, J x b⟫_ℝ)
    (hsq : ∀ x (a : V x), J x (J x a) = -a) {u : Π x : M, V x} {x : M}
    (hu : MDiffAt (T% u) x) (hu₁ : ∀ᶠ y in 𝓝 x, ‖u y‖ = 1) (v : TangentSpace I x) :
    cov (fun y ↦ J y (u y)) x v = J x (cov u x v) := by
  have hJu : MDiffAt (T% fun y ↦ J y (u y)) x :=
    ((hJ x).mdifferentiableAt (by simp)).clm_bundle_apply hu
  have hfib : finrank ℝ (V x) = 2 := (VectorBundle.finrank_eq ℝ F V x).trans hF
  have hon := orthonormal_self_apply_of_skew_of_sq_neg_id (hskew x) (hsq x) hu₁.self_of_nhds
  have h₁ : ⟪cov u x v, u x⟫_ℝ = 0 :=
    hcov.inner_apply_self_eq_zero_of_eventuallyEq_const hu (c := 1)
      (hu₁.mono fun y hy ↦ by simp [hy]) v
  have h₂ : ⟪cov (fun y ↦ J y (u y)) x v, J x (u x)⟫_ℝ = 0 :=
    hcov.inner_apply_self_eq_zero_of_eventuallyEq_const hJu (c := 1)
      (hu₁.mono fun y hy ↦ by
        simp [norm_apply_of_skew_of_sq_neg_id (hskew y) (hsq y), hy]) v
  have h₃ : ⟪cov u x v, J x (u x)⟫_ℝ + ⟪u x, cov (fun y ↦ J y (u y)) x v⟫_ℝ = 0 :=
    hcov.inner_apply_add_inner_apply_eq_zero_of_eventuallyEq_const hu hJu (c := 0)
      (.of_forall fun y ↦ inner_self_apply_eq_zero_of_skew (hskew y) (u y)) v
  have k₁ : ⟪u x, J x (cov u x v)⟫_ℝ = -⟪J x (u x), cov u x v⟫_ℝ := by
    rw [hskew, neg_neg]
  have k₂ : ⟪J x (u x), J x (cov u x v)⟫_ℝ = ⟪u x, cov u x v⟫_ℝ := by
    rw [hskew, hsq, inner_neg_right, neg_neg]
  have e₁ : ⟪u x, cov (fun y ↦ J y (u y)) x v - J x (cov u x v)⟫_ℝ = 0 := by
    rw [inner_sub_right, k₁]
    linarith [real_inner_comm (J x (u x)) (cov u x v)]
  have e₂ : ⟪J x (u x), cov (fun y ↦ J y (u y)) x v - J x (cov u x v)⟫_ℝ = 0 := by
    rw [inner_sub_right, k₂]
    linarith [real_inner_comm (J x (u x)) (cov (fun y ↦ J y (u y)) x v),
      real_inner_comm (u x) (cov u x v)]
  rw [← sub_eq_zero, hon.eq_inner_smul_add_inner_smul hfib
    (cov (fun y ↦ J y (u y)) x v - J x (cov u x v)), e₁, e₂, zero_smul, zero_smul, add_zero]

/-- **A metric connection on an oriented plane bundle is unitary.** A smooth real vector bundle of
rank two with fibre inner products, a smooth field `J` of skew-adjoint complex structures and a
metric connection `∇` form a Hermitian line: `J` is parallel for `∇`. -/
private theorem hermitianLine_of_metric (hcov : cov.IsMetricCompatible)
    (hF : finrank ℝ F = 2)
    (hJ : ContMDiff I (I.prod 𝓘(ℝ, F →L[ℝ] F)) ∞
      (fun x ↦ TotalSpace.mk' (F →L[ℝ] F) (E := fun y ↦ V y →L[ℝ] V y) x (J x)))
    (hskew : ∀ x (a b : V x), ⟪J x a, b⟫_ℝ = -⟪a, J x b⟫_ℝ)
    (hsq : ∀ x (a : V x), J x (J x a) = -a) : cov.IsHermitianLine J where
  finrank_eq_two := hF
  isMetricCompatible := hcov
  contMDiff := hJ
  inner_apply_left := hskew
  apply_apply := hsq
  hom_eq_zero x := by
    obtain ⟨e, he, U, hU, hxU, he₁⟩ :=
      VectorBundle.exists_contMDiff_section_norm_eq_one I F V (by rw [hF]; norm_num) x
    have hJd := (hJ x).mdifferentiableAt (by simp)
    have hed : MDiffAt (T% e) x := he.mdifferentiableAt (by simp)
    have hJe : MDiffAt (T% fun y ↦ J y (e y)) x := hJd.clm_bundle_apply hed
    have he₁' : ∀ᶠ y in 𝓝 x, ‖e y‖ = 1 := eventually_of_mem (hU.mem_nhds hxU) he₁
    have hJe₁ : ∀ᶠ y in 𝓝 x, ‖J y (e y)‖ = 1 := he₁'.mono fun y hy ↦
      (norm_apply_of_skew_of_sq_neg_id (hskew y) (hsq y) _).trans hy
    have hfib : finrank ℝ (V x) = 2 := (VectorBundle.finrank_eq ℝ F V x).trans hF
    have h₁ := hom_apply cov cov hJd hed
    have h₂ := hom_apply cov cov hJd hJe
    ext v w
    rw [(orthonormal_self_apply_of_skew_of_sq_neg_id (hskew x) (hsq x)
      (he₁ x hxU)).eq_inner_smul_add_inner_smul hfib w]
    simp only [map_add, map_smul, h₁, h₂,
      parallel_on_unit_section hcov hF hJ hskew hsq hed he₁',
      parallel_on_unit_section hcov hF hJ hskew hsq hJe hJe₁, sub_self, smul_zero, add_zero,
      zero_apply]

end Unitarity

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]

/-- In a positive orthonormal frame the positive quarter-turn sends the first vector to
the second. -/
theorem exists_positive_orthonormal_frame (o : Manifold.Orientation I M (Fin 2)) (x : M) :
    ∃ b : OrthonormalBasis (Fin 2) ℝ (TangentSpace I x),
      b.toBasis.orientation = o.toVectorBundleOrientation x ∧
        o.rightAngleAlmostComplexStructure x (b 0) = b 1 := by
  let b := (o.orientationAt x).finOrthonormalBasis (by norm_num) (o.finrank_tangentSpace_eq x)
  have hb : b.toBasis.orientation = o.orientationAt x :=
    (o.orientationAt x).finOrthonormalBasis_orientation (by norm_num)
      (o.finrank_tangentSpace_eq x)
  let := o.fact_finrank_tangentSpace x
  refine ⟨b, hb.trans (o.toVectorBundleOrientation_apply x).symm, ?_⟩
  rw [o.rightAngleAlmostComplexStructure_apply]
  exact (o.orientationAt x).rightAngleRotation_basis_zero hb

/-- The positive quarter-turn on the tangent plane is skew-adjoint. -/
private theorem right_angle_skew (o : Manifold.Orientation I M (Fin 2)) (x : M)
    (a b : TangentSpace I x) :
    ⟪o.rightAngleAlmostComplexStructure x a, b⟫_ℝ =
      -⟪a, o.rightAngleAlmostComplexStructure x b⟫_ℝ := by
  let := o.fact_finrank_tangentSpace x
  simp only [o.rightAngleAlmostComplexStructure_apply]
  exact (o.orientationAt x).inner_rightAngleRotation_swap' a b

variable {cov : CovariantDerivative I E (fun x : M ↦ TangentSpace I x)}

/-- **The tangent bundle of an oriented Riemannian surface is a Hermitian line.** With the
rotation by a right angle in the positive direction as complex structure, every metric connection
on the tangent bundle of an oriented Riemannian surface is unitary. -/
theorem tangent_hermitianLine (o : Manifold.Orientation I M (Fin 2))
    (hcov : CovariantDerivative.IsMetricCompatible (V := fun x : M ↦ TangentSpace I x) cov) :
    cov.IsHermitianLine o.rightAngleAlmostComplexStructure.toEndomorphism :=
  hermitianLine_of_metric hcov o.card_eq.symm
    o.rightAngleAlmostComplexStructure.toEndomorphism.contMDiff
    (right_angle_skew o) o.rightAngleAlmostComplexStructure.apply_apply

variable [ContMDiffCovariantDerivative cov ∞]

/-- **The curvature form of an oriented Riemannian surface.** The curvature form of a metric
connection on the tangent bundle of an oriented Riemannian surface, for the complex structure given
by the rotation by a right angle, is `-(Scal / 2) dA`: minus the Gaussian curvature times the area
form. -/
theorem tangent_lineCurvatureForm (o : Manifold.Orientation I M (Fin 2))
    (hcov : CovariantDerivative.IsMetricCompatible (V := fun x : M ↦ TangentSpace I x) cov) :
    cov.lineCurvatureForm o.rightAngleAlmostComplexStructure.toEndomorphism =
      fun x ↦ (-(cov.scalarCurvature x / 2)) • riemannianVolumeForm o x := by
  funext x
  ext v
  let := o.fact_finrank_tangentSpace x
  have hv : ![v 0, v 1] = v := FinVec.etaExpand_eq v
  rw [← hv, smul_apply, smul_eq_mul]
  refine (tangent_hermitianLine o hcov).lineCurvatureForm_apply_eq
    fun w ↦ ?_
  rw [cov.curvatureTensor_eq_scalarCurvature_div_two_smul hcov (o.finrank_tangentSpace_eq x),
    neg_mul, neg_smul, mul_smul, ← smul_neg]
  congr 1
  refine ext_inner_right ℝ fun z ↦ ?_
  have hrot (a : TangentSpace I x) : o.rightAngleAlmostComplexStructure.toEndomorphism x a =
      (o.orientationAt x).rightAngleRotation a := o.rightAngleAlmostComplexStructure_apply x a
  rw [inner_neg_left, real_inner_smul_left, o.riemannianVolumeForm_eq_areaForm,
    hrot, (o.orientationAt x).inner_rightAngleRotation_left,
    (o.orientationAt x).areaForm_mul_areaForm, inner_sub_left, real_inner_smul_left,
    real_inner_smul_left]
  ring

end GrassmannianYangyang.Library.GaussBonnet
