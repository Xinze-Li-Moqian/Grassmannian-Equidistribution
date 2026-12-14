-- Ported from formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/AngularIntegral.lean (last changed 7f9e95840, sha256 01c007103972fa8d4fcd906bfcd22180385f2624b741303dce3eeba0573c9cc7).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Section03.Proposition_3_4.LocalModes

/-! # Proposition 3.4. Angular probability in a single branch -/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface.AngularFrame

open Microlocal UnitTangent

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

theorem turn_zero_val {x : B} (hx : x ∈ c.baseDomain) (t : ℝ) :
    (turn o t (c.zeroDirection e x)).val = c.decode e (e (x,t)) := by
  have h := c.branchCenter_mem e hx
  rw [zeroDirection, ← turn_add, ← AddCircle.coe_add, turn_coe,
    show (c.chart e).symm (e (x,c.δ)) = (⟨_,c.decode_unit e h⟩ : SM) from
      Subtype.ext (c.chart_symm_val e h), ← c.decode_rotate e h]
  congr 1
  apply e.symm.injective
  rw [map_add, map_smul, e.symm_apply_apply, e.symm_apply_apply]
  ext <;> simp

theorem turn_zero_mem {x : B} (hx : x ∈ c.baseDomain) (t : ℝ) :
    turn o t (c.zeroDirection e x) ∈ c.source ↔ 0 < cos (t - c.δ) := by
  let p (v : TangentBundle IB M) := v.proj ∈ c.U ∧ 0 < inner ℝ (direction c.s v.proj c.δ) v.snd
  change p (turn o t (c.zeroDirection e x)).val ↔ _
  rw [c.turn_zero_val e hx]
  have heq : c.decode e (e (x,t)) =
      TotalSpace.mk' B ((chartAt B c.center).symm x)
        (direction c.s ((chartAt B c.center).symm x) t) := by
    unfold decode
    exact congrArg₂ (fun y s ↦ TotalSpace.mk' B ((chartAt B c.center).symm y)
      (direction c.s ((chartAt B c.center).symm y) s))
      (baseCoord_apply e x t) (angleCoord_apply e x t)
  rw [heq]
  change ((chartAt B c.center).symm x ∈ c.U ∧
    0 < inner ℝ (direction c.s _ c.δ) (direction c.s ((chartAt B c.center).symm x) t)) ↔ _
  rw [(inner_direction (c.ortho _ hx.2) _ _).1]
  exact and_iff_right hx.2

omit [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
theorem target_pair {x : B} {t : ℝ} :
    e (x,t) ∈ c.target e ↔ x ∈ c.baseDomain ∧ t ∈ Ioo (c.δ - π/2) (c.δ + π/2) := by
  simp only [target, mem_ofPred_eq, baseCoord_apply, angleCoord_apply, baseDomain, mem_Ioo]
  constructor
  · rintro ⟨h, k, a, b⟩
    exact ⟨⟨h,k⟩,by linarith,by linarith⟩
  · rintro ⟨⟨h,k⟩, a, b⟩
    exact ⟨h,k,by linarith,by linarith⟩

variable [Fact (Module.finrank ℝ B = 2)]
  [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]

theorem integral_angular {x : B} (hx : x ∈ c.baseDomain)
    {F : SM → ℂ} (hf : Continuous F) (hs : tsupport F ⊆ c.source) :
    (∫ z, F z ∂(angularLaw (I := IB) (M := M) ((chartAt B c.center).symm x) : Measure SM)) =
      (2 * π)⁻¹ • ∫ t in Ioo (c.δ - π/2) (c.δ + π/2), F ((c.chart e).symm (e (x,t))) := by
  let z := c.zeroDirection e x
  have hp : z.val.proj = (chartAt B c.center).symm x := by
    have h := c.turn_zero_val e hx 0
    rw [AddCircle.coe_zero, turn_zero] at h
    change (c.zeroDirection e x).val.proj = _
    rw [h]
    simp [decode]
  have hturn : Continuous (fun t : Θ ↦ turn o t z) :=
    (continuous_turn o).comp (continuous_id.prodMk continuous_const)
  rw [← hp, ← map_turn_haar o z, integral_map hturn.measurable.aemeasurable
    hf.aestronglyMeasurable, AddCircle.integral_haarAddCircle,
    ← AddCircle.integral_preimage (2 * π) (c.δ - π/2)]
  congr 1
  have sub : Ioo (c.δ - π/2) (c.δ + π/2) ⊆ Ioc (c.δ - π/2) (c.δ - π/2 + 2*π) :=
    fun t h ↦ ⟨h.1,by linarith [h.2,pi_pos]⟩
  rw [setIntegral_eq_of_subset_of_forall_sdiff_eq_zero measurableSet_Ioc sub]
  · apply setIntegral_congr_fun measurableSet_Ioo
    intro t ht
    have h := c.from_zeroDirection e ((c.target_pair e).mpr ⟨hx,ht⟩)
    rw [baseCoord_apply, angleCoord_apply] at h
    exact congrArg F h
  · rintro t ⟨ht,hn⟩
    apply image_eq_zero_of_notMem_tsupport
    intro h
    have hc := (c.turn_zero_mem e hx t).mp (hs h)
    have hl : c.δ + π/2 ≤ t := le_of_not_gt fun h' ↦ hn ⟨ht.1,h'⟩
    exact hc.not_ge (cos_nonpos_of_pi_div_two_le_of_le (by linarith) (by linarith [ht.2]))

end GrassmannianEquidistribution.Surface.AngularFrame

