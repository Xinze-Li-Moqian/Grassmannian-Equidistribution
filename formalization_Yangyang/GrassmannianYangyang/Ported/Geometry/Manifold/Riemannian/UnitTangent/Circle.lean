-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Circle.lean (last changed 7f9e95840, sha256 bfae6793a318d87ac1f05cb0d452fd300a93c418e3d8ccdd62f5b90c10583312).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.AngularLaw
public import Mathlib.MeasureTheory.Measure.Support
import TauCeti.MeasureTheory.Measure.Support

/-!
# Support, antipodal symmetry and normalization on a unit tangent circle
-/

@[expose] public noncomputable section

open Bundle Set TauCeti MeasureTheory Module Real
open scoped ContDiff Manifold

namespace GrassmannianEquidistribution.UnitTangent

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]

local notation "SM" => UnitTangent I M
local notation "Frames" => OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace I x) ℂ
local notation "Θ" => AddCircle (2 * π)

variable [MeasurableSpace (UnitTangent I M)] [BorelSpace (UnitTangent I M)]

theorem integral_framedLaw (p : Frames) (F : C(SM, ℝ)) :
    ∫ z, F z ∂(framedLaw p : Measure SM) =
      (∫ θ in (0 : ℝ)..2 * π, F (framedDirection p θ)) / (2 * π) := by
  change (∫ z, F z ∂Measure.map (framedDirection p) AddCircle.haarAddCircle) = _
  rw [integral_map (continuous_framedDirection_at p).measurable.aemeasurable
    F.continuous.aestronglyMeasurable, AddCircle.integral_haarAddCircle,
    ← AddCircle.integral_preimage (2 * π) 0, intervalIntegral.integral_of_le (by positivity)]
  simp only [zero_add, smul_eq_mul, div_eq_inv_mul]

theorem support_framedLaw (p : Frames) (z : SM) (h : z.val.proj = p.proj) :
    z ∈ (framedLaw p : Measure SM).support := by
  change z ∈ (Measure.map (framedDirection p) AddCircle.haarAddCircle).support
  rw [Measure.support_map_eq_closure_range _ Measure.support_eq_univ
    (continuous_framedDirection_at p)]
  apply subset_closure
  obtain ⟨x, e⟩ := p
  obtain ⟨⟨b, v⟩, hv⟩ := z
  change b = x at h
  subst b
  obtain ⟨t, ht⟩ := angularVector_surjective ((e.symm.norm_map v).trans hv)
  refine ⟨t, Subtype.ext (TotalSpace.mk_inj.mpr ?_)⟩
  exact (congrArg e ht).trans (e.apply_symm_apply _)

theorem map_framedLaw_reverse (p : Frames) :
    (framedLaw p).map (reversal I M) = framedLaw p := by
  let q : Frames := ⟨p.proj, p.frame.trans (LinearIsometryEquiv.neg ℝ)⟩
  refine Eq.trans ?_ (framedLaw_eq q p rfl)
  apply ProbabilityMeasure.toMeasure_injective
  change Measure.map (reversal I M)
    (Measure.map (framedDirection p) AddCircle.haarAddCircle) = _
  rw [Measure.map_map (reversal I M).continuous.measurable
    (continuous_framedDirection_at p).measurable]
  rfl

variable [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]

theorem angularLaw_support (z : SM) : z ∈ (angularLaw (I := I) z.val.proj : Measure SM).support :=
  support_framedLaw _ _ rfl

theorem angularLaw_reverse (x : M) :
    (angularLaw (I := I) x).map (reversal I M) = angularLaw x :=
  map_framedLaw_reverse _

theorem angularLaw_projection [MeasurableSpace M] [BorelSpace M] (x : M) :
    ((angularLaw (I := I) x).map (footpoint I M) : Measure M) = Measure.dirac x := by
  let p : Frames := ⟨x, frameAtPoint x⟩
  change Measure.map (footpoint I M)
    (Measure.map (framedDirection p) AddCircle.haarAddCircle) = _
  rw [Measure.map_map (footpoint I M).continuous.measurable
    (continuous_framedDirection_at p).measurable,
    show footpoint I M ∘ framedDirection p = fun _ ↦ x from rfl,
    Measure.map_const, measure_univ, one_smul]

end GrassmannianEquidistribution.UnitTangent
