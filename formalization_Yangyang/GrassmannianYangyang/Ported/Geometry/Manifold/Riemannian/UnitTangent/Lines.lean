-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Lines.lean (last changed 7f9e95840, sha256 649d42ea9915cb25466b7c7e59fe62feda35bdf3cd47c6a2a4519456c6a713e5).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.Reversal
public import TauCeti.Topology.VectorBundle.Projectivization.NonzeroVector

/-!
# The real projectivized tangent bundle and the two unit representatives of each line
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Module
open scoped ContDiff Manifold LinearAlgebra.Projectivization

namespace GrassmannianEquidistribution.UnitTangent

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace I x)]
  {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [CompleteSpace V]
  [FiniteDimensional ℝ V] [Fact (finrank ℝ V = finrank ℝ B)]

variable (I M V) in
/-- The Grassmann bundle of unoriented tangent lines, in the projective model V. -/
abbrev Lines :=
  TotalSpace (ℙ ℝ V) (ProjectiveBundle ℝ B (fun x : M ↦ TangentSpace I x) V)

omit [FiniteDimensional ℝ B] [IsManifold I ∞ M]
    [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace I x)] in
theorem velocity_ne_zero (u : UnitTangent I M) : u.val.snd ≠ 0 :=
  norm_ne_zero_iff.mp (by rw [u.property]; exact one_ne_zero)

variable (I M V) in
def line : C(UnitTangent I M, Lines I M V) where
  toFun u := ProjectiveBundle.lineOf (𝕜 := ℝ) V u.val (velocity_ne_zero u)
  continuous_toFun := ProjectiveBundle.continuous_lineOf.comp
    (continuous_subtypeVal.subtype_mk velocity_ne_zero)

theorem line_surjective : Function.Surjective (line I M V) := by
  intro y
  let v := (ProjectiveBundle.fiberHomeomorph y.proj y.snd).rep
  have hv : v ≠ 0 := Projectivization.rep_ne_zero _
  have h₀ : ‖v‖ ≠ 0 := norm_ne_zero_iff.mpr hv
  have h₁ : ‖‖v‖⁻¹ • v‖ = 1 := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity), inv_mul_cancel₀ h₀]
  refine ⟨⟨⟨y.proj, ‖v‖⁻¹ • v⟩, h₁⟩, ?_⟩
  exact (ProjectiveBundle.lineOf_smul hv (inv_ne_zero h₀)).trans
    (ProjectiveBundle.lineOf_rep y)

variable (V) in
theorem line_reversal (u : UnitTangent I M) :
    line I M V (reversal I M u) = line I M V u :=
  (ProjectiveBundle.lineOf_eq_lineOf_iff _ _).mpr ⟨-1, neg_one_smul ℝ _⟩

variable (V) in
theorem line_eq_iff (u w : UnitTangent I M) :
    line I M V u = line I M V w ↔ w = u ∨ w = reversal I M u := by
  constructor
  · rintro h
    obtain ⟨⟨p, v⟩, hv⟩ := u
    obtain ⟨⟨b, z⟩, hz⟩ := w
    have he : p = b := congrArg TotalSpace.proj h
    subst b
    obtain ⟨a, ha⟩ := (ProjectiveBundle.lineOf_eq_lineOf_iff _ _).mp h.symm
    change a • v = z at ha
    change ‖v‖ = 1 at hv
    change ‖z‖ = 1 at hz
    have hc : |a| = 1 := by simpa only [← ha, norm_smul, Real.norm_eq_abs, hv, mul_one] using hz
    rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).mp hc with h | h
    · rw [h, one_smul] at ha
      exact Or.inl (Subtype.ext (TotalSpace.mk_inj.mpr ha.symm))
    · rw [h, neg_one_smul] at ha
      exact Or.inr (Subtype.ext (TotalSpace.mk_inj.mpr ha.symm))
  · rintro (rfl | rfl)
    · rfl
    · exact (line_reversal V _).symm

end GrassmannianEquidistribution.UnitTangent
