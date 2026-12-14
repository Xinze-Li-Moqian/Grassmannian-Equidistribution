-- Ported from formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/CircleMeasure.lean (last changed 7f9e95840c, sha256 0be9a5978116f3a9d1a36dc0f420050b93bc2f9e3fd00fc97c151680312dc779).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.Complex.Isometry
public import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.MeasureTheory.Measure.Haar.Unique

/-!
# Angular probability and change of orthonormal frame

The parameter is in radians. A reflection is included, so these statements
also apply to overlaps on a nonorientable surface.
-/

@[expose] public noncomputable section

open MeasureTheory Real

namespace GrassmannianEquidistribution

theorem angularPeriodPositive : Fact (0 < 2 * π) := ⟨by positivity⟩

attribute [scoped instance] angularPeriodPositive

/-- The complex coordinate of a unit vector of angle t in radians. -/
def angularVector : C(AddCircle (2 * π), ℂ) :=
  ⟨fun t ↦ (AddCircle.toCircle t : ℂ),
    continuous_induced_dom.comp AddCircle.continuous_toCircle⟩

theorem angularVector_norm (t : AddCircle (2 * π)) : ‖angularVector t‖ = 1 :=
  Circle.norm_coe _

theorem circleAngle_surjective : Function.Surjective (@AddCircle.toCircle (2 * π)) := by
  have hp : 2 * π ≠ 0 := by positivity
  intro z
  obtain ⟨t, ht⟩ := (AddCircle.homeomorphCircle hp).surjective z
  exact ⟨t, (AddCircle.homeomorphCircle_apply hp t).symm.trans ht⟩

theorem angularVector_surjective {z : ℂ} (h : ‖z‖ = 1) :
    ∃ t, angularVector t = z := by
  obtain ⟨t, ht⟩ := circleAngle_surjective (⟨z, by simp [Submonoid.unitSphere, h]⟩ : Circle)
  exact ⟨t, congrArg (fun x : Circle ↦ (x : ℂ)) ht⟩

theorem angularVector_coe (t : ℝ) :
    angularVector (t : AddCircle (2 * π)) = Complex.exp (t * Complex.I) := by
  change (AddCircle.toCircle (t : AddCircle (2 * π)) : ℂ) = _
  rw [AddCircle.toCircle_apply_mk, div_self (by positivity : 2 * π ≠ 0),
    one_mul, Circle.coe_exp]

theorem exists_angular_reparametrization (A : ℂ ≃ₗᵢ[ℝ] ℂ) :
    ∃ σ : AddCircle (2 * π) → AddCircle (2 * π),
      MeasurePreserving σ AddCircle.haarAddCircle AddCircle.haarAddCircle ∧
      ∀ t, A (angularVector t) = angularVector (σ t) := by
  obtain ⟨a, ha⟩ := linear_isometry_complex A
  obtain ⟨s, rfl⟩ := circleAngle_surjective a
  rcases ha with rfl | rfl
  · refine ⟨fun t ↦ s + t, measurePreserving_add_left _ s, fun t ↦ ?_⟩
    change rotation (AddCircle.toCircle s) (AddCircle.toCircle t) = (AddCircle.toCircle (s + t) : ℂ)
    rw [AddCircle.toCircle_add, Circle.coe_mul, rotation_apply]
  · refine ⟨fun t ↦ s + -t,
      (measurePreserving_add_left _ s).comp (Measure.measurePreserving_neg _), fun t ↦ ?_⟩
    change rotation (AddCircle.toCircle s) (Complex.conjLIE (AddCircle.toCircle t)) =
      (AddCircle.toCircle (s + -t) : ℂ)
    rw [AddCircle.toCircle_add, AddCircle.toCircle_neg, Circle.coe_mul, Circle.coe_inv_eq_conj,
      rotation_apply]
    rfl

end GrassmannianEquidistribution
