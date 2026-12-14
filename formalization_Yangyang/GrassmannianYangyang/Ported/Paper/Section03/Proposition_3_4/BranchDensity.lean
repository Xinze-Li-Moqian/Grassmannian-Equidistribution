-- Ported from formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/BranchDensity.lean (last changed 7f9e95840, sha256 b90a78e7aa52e9b4cc541eca629f6ae6b85f823aa1aa9532c0e72e261c6afc73).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Section03.Proposition_3_4.AngularIntegral

/-! # Proposition 3.4. Fubini in the angular branch -/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface.AngularFrame

open Microlocal UnitTangent

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  (c : AngularFrame o) (e : (B × ℝ) ≃L[ℝ] E)

variable [MeasurableSpace E] [BorelSpace E] [MeasurableSpace B] [BorelSpace B]

omit [MeasurableSpace B] [BorelSpace B] in
theorem integrable_weighted {F : SM → ℂ} (hf : Continuous F) (hk : HasCompactSupport F)
    (hs : tsupport F ⊆ c.source) {ρ : E → ℝ} (hr : ContinuousOn ρ (c.target e)) :
    IntegrableOn (fun w ↦ (ρ w : ℂ) * F ((c.chart e).symm w)) (c.target e) := by
  let a := c.chart e
  have ha : ContinuousOn (fun w ↦ (ρ w : ℂ) * F (a.symm w)) (c.target e) :=
    hr.ofReal.mul (hf.comp_continuousOn a.continuousOn_symm)
  have hc : IsCompact (a '' tsupport F) := hk.image_of_continuousOn (a.continuousOn.mono hs)
  have hi := (ha.mono (show a '' tsupport F ⊆ c.target e from
    image_subset_iff.mpr fun _ hx ↦ a.map_source (hs hx))).integrableOn_compact (μ := volume) hc
  apply IntegrableOn.of_inter_support (c.open_target e).measurableSet
  apply hi.mono_set
  rintro w ⟨hw,hn⟩
  refine ⟨a.symm w, subset_tsupport F ?_, a.right_inv hw⟩
  exact right_ne_zero_of_mul (show (ρ w : ℂ) * F (a.symm w) ≠ 0 from hn)

variable [Fact (Module.finrank ℝ B = 2)]
  [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]

theorem branch_integral (he : MeasurePreserving e volume volume)
    {F : SM → ℂ} (hf : Continuous F) (hk : HasCompactSupport F)
    (hs : tsupport F ⊆ c.source) {ρ : B → ℝ} (hr : ContinuousOn ρ c.baseDomain) :
    (∫ x in c.baseDomain, (ρ x : ℂ) *
      ∫ z, F z ∂(angularLaw (I := IB) (M := M) ((chartAt B c.center).symm x) : Measure SM)) =
    ∫ w in c.target e, (↑(ρ (baseCoord e w) * (2 * π)⁻¹) : ℂ) * F ((c.chart e).symm w) := by
  let D (w : E) := ρ (baseCoord e w) * (2 * π)⁻¹
  let G (w : E) := (D w : ℂ) * F ((c.chart e).symm w)
  have hd : ContinuousOn D (c.target e) := (hr.comp (baseCoord e).continuous.continuousOn
    (fun _ hw ↦ c.base_mem e hw)).mul continuousOn_const
  have ht : e ⁻¹' (c.target e) = c.baseDomain ×ˢ Ioo (c.δ - π/2) (c.δ + π/2) :=
    Set.ext fun _ ↦ c.target_pair e
  have hm := e.toHomeomorph.measurableEmbedding
  have hi : IntegrableOn (G ∘ e) (e ⁻¹' (c.target e)) volume :=
    (he.integrableOn_comp_preimage hm).mpr (c.integrable_weighted e hf hk hs hd)
  rw [Measure.volume_eq_prod, ht] at hi
  rw [← he.setIntegral_preimage_emb hm G, Measure.volume_eq_prod, ht, setIntegral_prod (fun x ↦ G (e x)) hi]
  apply setIntegral_congr_fun c.isOpen_baseDomain.measurableSet
  intro x hx
  simp only [c.integral_angular e hx hf hs, G, D, baseCoord_apply, Complex.ofReal_mul, mul_assoc, integral_const_mul,
    Complex.real_smul]

end GrassmannianEquidistribution.Surface.AngularFrame

