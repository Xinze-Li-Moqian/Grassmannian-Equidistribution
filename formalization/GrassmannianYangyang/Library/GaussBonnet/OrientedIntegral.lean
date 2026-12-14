/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license.
Adapted from TauCeti PR #56495, merge 5a51bf5a3e70.
-/
module

public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Library.GaussBonnet.OrientedSurfaceCurvature
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
import TauCeti.Geometry.Manifold.Riemannian.VolumeForm.Measure
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.HermitianLine.EulerNumber
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Regularity
import TauCeti.Geometry.Manifold.VectorBundle.Tangent.EulerClass

/-!
# Total curvature of a closed oriented surface

The tangent Hermitian line has curvature form `-(Scal / 2) dA`. The rank-one
Chern–Weil integral of that form is minus `2π` times the tangent Euler number,
which is the Euler characteristic. The Euler-class results at this pin
are stated in universe zero.
-/

public noncomputable section

open Bundle CovariantDerivative MeasureTheory Module TauCeti
open CovariantDerivative.IsHermitianLine
open scoped ContDiff Manifold

namespace GrassmannianYangyang.Library.GaussBonnet

/-- The oriented Gauss–Bonnet formula in the universes of the pinned Euler-class results. -/
theorem oriented_integral {B : Type} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) :
    (∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M)) =
      2 * Real.pi * (surfaceEuler B M : ℝ) := by
  let : RiemannianBundle (TangentSpace 𝓘(ℝ, B) : M → Type) := ⟨g.toRiemannianMetric⟩
  let := g.continuous_metric
  let : IsContMDiffRiemannianBundle 𝓘(ℝ, B) 1 B (TangentSpace 𝓘(ℝ, B) : M → Type) :=
    IsContMDiffRiemannianBundle.of_le (n := ∞) (by exact_mod_cast le_top)
  let := FiniteCWType.of_isManifold (I := 𝓘(ℝ, B)) M
  let cov := leviCivitaConnection 𝓘(ℝ, B) M
  have hcov := isMetricCompatible_leviCivitaConnection (I := 𝓘(ℝ, B)) (M := M)
  have hdim : finrank ℝ B = 2 := o.card_eq.symm
  have hform := tangent_lineCurvatureForm o hcov
  have heuler := o.evalFundamentalClass_eulerClass_eq_eulerChar hdim
  have hchern := integralTopForm_lineCurvatureForm_eq_neg_two_pi_mul_evalFundamentalClass_eulerClass
    hdim o (tangent_hermitianLine o hcov) o.toVectorBundleOrientation
    (exists_positive_orthonormal_frame o)
  rw [hform, integralTopForm_smul_riemannianVolumeForm o
    (f := fun x ↦ -((leviCivitaConnection 𝓘(ℝ, B) M).scalarCurvature x / 2))
    (cov.continuous_scalarCurvature.div_const 2).neg (HasCompactSupport.of_compactSpace _),
    integral_neg, neg_inj, heuler] at hchern
  have hscalar (x : M) :
      g.scalarCurvature x = (leviCivitaConnection 𝓘(ℝ, B) M).scalarCurvature x :=
    g.scalarCurvature_eq_scalarCurvature_leviCivitaConnection rfl x
  have harea : (area g : Measure M) = riemannianVolume 𝓘(ℝ, B) M := rfl
  simpa only [hscalar, harea, surfaceEuler] using hchern

end GrassmannianYangyang.Library.GaussBonnet
