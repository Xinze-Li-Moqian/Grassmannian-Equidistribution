-- Ported from formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/LocalModes.lean (last changed 7f9e95840c, sha256 b07eadf690dfa2b776175ea6a86b03c4eebb5d40cae4df111cb0a74a5cadf795).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.FourierPhase
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.CircleAction
public import GrassmannianYangyang.Ported.Paper.Section02.Lemma_2_7.Abel

/-! # Reading intrinsic angular densities in every oriented analytic chart

The base section is obtained by undoing the branch center. In particular
the angular branch need not contain the zero angle.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface.AngularFrame

open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  (c : AngularFrame o) (e : (B × ℝ) ≃L[ℝ] E)

def zeroDirection (x : B) : SM := turn o (-c.δ : ℝ) ((c.chart e).symm (e (x,c.δ)))

omit [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
theorem branchCenter_mem {x : B} (hx : x ∈ c.baseDomain) : e (x,c.δ) ∈ c.target e := by
  simp only [target, mem_ofPred_eq, baseCoord_apply, angleCoord_apply, sub_self]
  exact ⟨hx.1, hx.2, neg_lt_zero.mpr (by positivity), by positivity⟩

theorem continuousOn_zeroDirection : ContinuousOn (c.zeroDirection e) c.baseDomain := by
  have h : ContinuousOn (fun x ↦ (c.chart e).symm (e (x,c.δ))) c.baseDomain :=
    (c.chart e).continuousOn_symm.comp
      (e.continuous.comp (continuous_id.prodMk continuous_const)).continuousOn
      (fun _ hx ↦ c.branchCenter_mem e hx)
  exact (continuous_turn o).comp_continuousOn (continuousOn_const.prodMk h)

theorem from_zeroDirection {w : E} (hw : w ∈ c.target e) :
    turn o (angleCoord e w) (c.zeroDirection e (baseCoord e w)) = (c.chart e).symm w := by
  have hx := c.branchCenter_mem e (c.base_mem e hw)
  rw [zeroDirection, ← turn_add, ← AddCircle.coe_add, turn_coe, show (c.chart e).symm (e (baseCoord e w,c.δ)) =
    (⟨_, c.decode_unit e hx⟩ : SM) from Subtype.ext (c.chart_symm_val e hx)]
  apply Subtype.ext
  rw [c.chart_symm_val e hw, ← c.decode_rotate e hx]
  congr 1
  apply e.symm.injective
  rw [map_add, map_smul, e.symm_apply_apply, e.symm_apply_apply]
  ext <;> simp [baseCoord, angleCoord]

variable [MeasurableSpace B] [BorelSpace B]
  [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]

theorem read_modes (A : ℕ → SM → ℂ) (hm : ∀ k, Measurable (A k))
    (hb : ∀ k z, ‖A k z‖ ≤ 2)
    (ht : ∀ k z (s : Θ), A k (turn o s z) = AddCircle.fourier ((k : ℤ)+1) s * A k z) :
    ∃ a : ℕ → B → ℂ, LocallyBoundedModes c.baseDomain a ∧
      ∀ k w, w ∈ c.target e → A k ((c.chart e).symm w) = angularTerm e a k w := by
  let a (k : ℕ) (x : B) := A k (c.zeroDirection e x)
  refine ⟨a, ⟨fun k ↦ ?_, fun K _ _ ↦ ⟨2, by norm_num,
    fun k ↦ ae_of_all _ fun x ↦ hb k _⟩⟩, ?_⟩
  · exact ((hm k).comp_aemeasurable
      ((c.continuousOn_zeroDirection e).aemeasurable c.isOpen_baseDomain.measurableSet)).aestronglyMeasurable
  · intro k w hw
    rw [← c.from_zeroDirection e hw, ht, angularTerm, mode_eq_power, fourier_radians,
      ← Nat.cast_one (R := ℤ), ← Nat.cast_add, zpow_natCast, mul_comm]

end GrassmannianEquidistribution.Surface.AngularFrame
