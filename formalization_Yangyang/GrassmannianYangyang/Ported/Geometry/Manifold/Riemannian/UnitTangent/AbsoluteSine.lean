-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AbsoluteSine.lean (last changed 7f9e95840c, sha256 1662a735ce7aa98e4d5876a93759719c195b5558228a8dee2ad1972165b5eff4).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.AngularCoordinates

/-!
# Absolute sine on pairs of unit tangent vectors

Use the Gram determinant on the fibre product and extend by zero
off it. This kernel does not require a measurable choice of frames.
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

open scoped RealInnerProductSpace ComplexConjugate

open Classical in
def absoluteSine (z w : SM) : ℝ :=
  if h : w.val.proj = z.val.proj then
    Real.sqrt (1 - ⟪(h ▸ w.val.snd : TangentSpace I z.val.proj), z.val.snd⟫ ^ 2)
  else 0

omit [IsManifold I ∞ M] in
theorem absoluteSine_bounds (z w : SM) :
    absoluteSine z w ∈ Icc (0 : ℝ) 1 := by
  unfold absoluteSine
  split
  · exact ⟨Real.sqrt_nonneg _, Real.sqrt_le_one.mpr (sub_le_self _ (sq_nonneg _))⟩
  · exact ⟨le_rfl, zero_le_one⟩

omit [IsManifold I ∞ M] in
theorem absoluteSine_frame (p : Frames) (θ φ : Θ) :
    absoluteSine (framedDirection p θ) (framedDirection p φ) =
      |(angularVector (θ - φ)).im| := by
  have hi : ⟪angularVector φ, angularVector θ⟫ = (angularVector (θ - φ)).re := by
    change _ = (AddCircle.toCircle (θ - φ) : ℂ).re
    rw [sub_eq_add_neg, AddCircle.toCircle_add, AddCircle.toCircle_neg, Circle.coe_mul,
      Circle.coe_inv_eq_conj]
    rfl
  have hu : 1 - (angularVector (θ - φ)).re ^ 2 = (angularVector (θ - φ)).im ^ 2 := by
    have e := Complex.normSq_eq_norm_sq (angularVector (θ - φ))
    rw [angularVector_norm, Complex.normSq_apply] at e
    nlinarith
  unfold absoluteSine
  rw [dite_eq_left (by rfl)]
  change Real.sqrt (1 - ⟪p.frame (angularVector φ), p.frame (angularVector θ)⟫ ^ 2) = _
  rw [p.frame.inner_map_map, hi, hu, sqrt_sq_eq_abs]

variable [MeasurableSpace (UnitTangent I M)] [BorelSpace (UnitTangent I M)]

theorem measurable_absoluteSine [T2Space M] [SecondCountableTopology (UnitTangent I M)]
    [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace I x)] :
    Measurable (Function.uncurry (absoluteSine (I := I) (M := M))) := by
  let s := {p : SM × SM | p.2.val.proj = p.1.val.proj}
  have hs : MeasurableSet s :=
    (isClosed_eq ((footpoint I M).continuous.comp continuous_snd)
      ((footpoint I M).continuous.comp continuous_fst)).measurableSet
  apply measurable_of_restrict_of_restrict_compl hs
  · let v (p : s) : TangentSpace I p.val.1.val.proj :=
      (show p.val.2.val.proj = p.val.1.val.proj from p.property) ▸ p.val.2.val.snd
    have hv : Continuous (fun p : s ↦ TotalSpace.mk' B p.val.1.val.proj (v p)) := by
      refine (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)).congr ?_
      intro p
      obtain ⟨⟨⟨⟨x, a⟩, ha⟩, ⟨⟨y, b⟩, hb⟩⟩, h⟩ := p
      change y = x at h
      subst y
      rfl
    have hw : Continuous (fun p : s ↦ TotalSpace.mk' B p.val.1.val.proj p.val.1.val.snd) :=
      continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)
    refine (((continuous_const (y := (1 : ℝ))).sub ((hv.inner_bundle hw).pow 2)).sqrt.congr ?_).measurable
    intro p
    dsimp only [Set.domRestrict_apply, Function.uncurry, absoluteSine]
    rw [dite_eq_left (show p.val.2.val.proj = p.val.1.val.proj from p.property)]
    rfl
  · refine ((continuous_const (y := (0 : ℝ))).congr ?_).measurable
    intro p
    dsimp only [Set.domRestrict_apply, Function.uncurry, absoluteSine]
    rw [dite_eq_right (show p.val.2.val.proj ≠ p.val.1.val.proj from p.property)]

end GrassmannianEquidistribution.UnitTangent
