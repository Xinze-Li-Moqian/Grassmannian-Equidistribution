-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/RelativeAngle.lean (last changed 7f9e95840, sha256 c555d80ddf15a21d3ecd3ffcf2451ef25c482ecb2ea1156015b5c1c23276dd1f).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.CircleAction

/-! # Characters of the angle between two unit vectors

Extend by zero off the fiber product. This gives a jointly measurable
kernel without selecting a reference vector over every point.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open UnitTangent

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

variable (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

def turnGraph (p : SM × Θ) : SM × SM := (p.1, turn o p.2 p.1)

private theorem turnGraph_injective : Function.Injective (turnGraph o) := by
  rintro ⟨z,s⟩ ⟨w,t⟩ h
  obtain ⟨rfl,hst⟩ := Prod.mk.inj h
  exact Prod.ext rfl (framedDirection_injective
    (I := IB) (M := M) ⟨z.val.proj, basedFrame o z⟩ hst)

def angleCharacter (k : ℤ) : SM × SM → ℂ :=
  Function.extend (turnGraph o) (fun p ↦ AddCircle.fourier k p.2) (fun _ ↦ 0)

theorem angleCharacter_apply (k : ℤ) (z : SM) (s : Θ) :
    angleCharacter o k (z, turn o s z) = AddCircle.fourier k s :=
  (turnGraph_injective o).extend_apply _ _ (z,s)

theorem angleCharacter_zero (k : ℤ) {z w : SM} (h : w.val.proj ≠ z.val.proj) :
    angleCharacter o k (z,w) = 0 := by
  apply Function.extend_apply'
  rintro ⟨⟨a,t⟩,ha⟩
  obtain ⟨rfl,rfl⟩ := Prod.mk.inj ha
  exact h rfl

theorem exists_turn {z w : SM} (h : w.val.proj = z.val.proj) :
    ∃ θ, turn o θ z = w :=
  framedDirection_range (I := IB) (M := M) ⟨z.val.proj, basedFrame o z⟩ w h

theorem angleCharacter_bound (k : ℤ) (z w : SM) : ‖angleCharacter o k (z,w)‖ ≤ 1 := by
  by_cases h : w.val.proj = z.val.proj
  · obtain ⟨s,rfl⟩ := exists_turn o h
    rw [angleCharacter_apply, fourier_radians, norm_zpow, angularVector_norm, one_zpow]
  · simp [angleCharacter_zero o k h]

theorem angleCharacter_turn (k : ℤ) (z w : SM) (s : Θ) :
    angleCharacter o k (z,turn o s w) =
      AddCircle.fourier k s * angleCharacter o k (z,w) := by
  by_cases h : w.val.proj = z.val.proj
  · obtain ⟨t,rfl⟩ := exists_turn o h
    rw [← turn_add, angleCharacter_apply, angleCharacter_apply, fourier_translate]
  · rw [angleCharacter_zero o k (w := turn o s w) h, angleCharacter_zero o k h, mul_zero]

theorem angleCharacter_from_turn (k : ℤ) (z : SM) (s : Θ) :
    angleCharacter o k (turn o s z,z) = AddCircle.fourier (-k) s := by
  have hs := angleCharacter_apply o k (turn o s z) (-s)
  rw [← turn_add, neg_add_cancel, turn_zero] at hs
  rw [hs, AddCircle.fourier_apply, AddCircle.fourier_apply, smul_neg, neg_smul]

variable [T2Space M] [CompactSpace M] [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)]
  [BorelSpace (UnitTangent 𝓘(ℝ, B) M)] [SecondCountableTopology (UnitTangent 𝓘(ℝ, B) M)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

theorem measurable_angleCharacter (k : ℤ) : Measurable (angleCharacter o k) := by
  have := UnitTangent.compactSpace IB M
  have hc : Continuous (turnGraph o) :=
    continuous_fst.prodMk ((continuous_turn o).comp continuous_swap)
  exact (hc.isClosedEmbedding (turnGraph_injective o)).measurableEmbedding.measurable_extend
    ((AddCircle.fourier k).continuous.measurable.comp measurable_snd) measurable_const

end GrassmannianEquidistribution.Surface
