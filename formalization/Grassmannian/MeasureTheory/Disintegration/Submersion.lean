module

public import Mathlib.Analysis.Calculus.FDeriv.Equiv
public import Mathlib.Analysis.Calculus.FDeriv.Prod
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
public import Mathlib.MeasureTheory.Measure.Haar.Disintegration
public import Mathlib.MeasureTheory.Function.Jacobian
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity

/-!
# Projection of a compact patch by a submersion

We work directly with Borel sets, so no regularity of a measure's density
beyond a local lower bound is required. No global injectivity is used.
-/

open Filter Set MeasureTheory Module
open scoped Topology ENNReal NNReal

@[expose] public noncomputable section

namespace Grassmannian.Submersion

variable {D B : Type*} [NormedAddCommGroup D] [NormedSpace ℝ D] [FiniteDimensional ℝ D]
    [MeasurableSpace D] [BorelSpace D] [NormedAddCommGroup B] [NormedSpace ℝ B]
    [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
    (μ : Measure D) [μ.IsAddHaarMeasure] (ν : Measure B) [ν.IsAddHaarMeasure]

private theorem local_volume {q : D → D} {p : D}
    (hq : HasStrictFDerivAt q (ContinuousLinearMap.id ℝ D) p) :
    ∃ U ∈ 𝓝 p, ∀ S ⊆ U, μ S ≤ (↑(2 : ℝ≥0) : ℝ≥0∞) * μ (q '' S) := by
  have hm : (↑((2 : ℝ≥0)⁻¹) : ℝ≥0∞) <
      ENNReal.ofReal |(ContinuousLinearMap.id ℝ D).det| := by
    rw [show (ContinuousLinearMap.id ℝ D).det = 1 from LinearMap.det_id, abs_one, ENNReal.ofReal_one,
         ← ENNReal.coe_one, ENNReal.coe_lt_coe]
    exact inv_lt_one_of_one_lt₀ (by norm_num)
  obtain ⟨δ, hδ, hd⟩ :=
    ((mul_le_addHaar_image_of_lt_det μ _ hm).and self_mem_nhdsWithin).exists
  obtain ⟨U, hU, h⟩ := hq.approximates_deriv_on_nhds (Or.inr hd)
  refine ⟨U, hU, fun S hS ↦ ?_⟩
  have hh := mul_le_mul_right (hδ S q (h.mono_set hS)) (↑(2 : ℝ≥0) : ℝ≥0∞)
  rwa [← mul_assoc, ← ENNReal.coe_mul, mul_inv_cancel₀ (by norm_num : (2 : ℝ≥0) ≠ 0),
    ENNReal.coe_one, one_mul] at hh

omit [MeasurableSpace D] [BorelSpace D] [MeasurableSpace B] [BorelSpace B] [FiniteDimensional ℝ B] in
private theorem split {A : D →L[ℝ] B} (hs : Function.Surjective A) :
    ∃ e : D ≃L[ℝ] (LinearMap.ker A.toLinearMap) × B, ∀ x, (e x).2 = A x := by
  let S := LinearMap.ker A.toLinearMap
  obtain ⟨T, hT⟩ : ∃ T : Submodule ℝ D, IsCompl S T := Submodule.exists_isCompl S
  let M := Submodule.prodEquivOfIsCompl S T hT
  have I : Function.Bijective (LinearMap.domRestrict A.toLinearMap T) :=
    ⟨LinearMap.injective_domRestrict_iff.2 hT.disjoint.symm,
    (LinearMap.surjective_domRestrict_iff hs).2 hT.symm.codisjoint⟩
  let L' := LinearEquiv.ofBijective (LinearMap.domRestrict A.toLinearMap T) I
  let e := (M.symm.trans ((LinearEquiv.refl ℝ S).prodCongr L')).toContinuousLinearEquiv
  refine ⟨e, fun x ↦ ?_⟩
  obtain ⟨y, z, hyz⟩ : ∃ (y : S) (z : T), M.symm x = (y, z) := ⟨_, _, rfl⟩
  have : x = M (y, z) := by rw [← hyz]; simp only [LinearEquiv.apply_symm_apply]
  simp [e, L', M, this]

/-- A strictly differentiable submersion sends volume restricted to a small
neighbourhood to a measure bounded by a constant times target volume. -/
theorem local_bound {q : D → B} {p : D} {A : D →L[ℝ] B}
    (hq : HasStrictFDerivAt q A p) (hs : Function.Surjective A) :
    ∃ U ∈ 𝓝 p, ∃ C : ℝ≥0, ∀ S : Set B, MeasurableSet S →
      μ (q ⁻¹' S ∩ U) ≤ (C : ℝ≥0∞) * ν S := by
  let K := LinearMap.ker A.toLinearMap
  obtain ⟨e, he⟩ := split hs
  let π : D →L[ℝ] K := (ContinuousLinearMap.fst ℝ K B).comp e.toContinuousLinearMap
  let G : D → D := fun x ↦ e.symm (π x, q x)
  have hG : HasStrictFDerivAt G (ContinuousLinearMap.id ℝ D) p := by
    have h := e.symm.hasStrictFDerivAt.comp p (π.hasStrictFDerivAt.prodMk hq)
    refine h.congr_fderiv ?_
    ext x
    change e.symm ((e x).1, A x) = x
    rw [← he, Prod.mk.eta, e.symm_apply_apply]
  obtain ⟨W, hW, hw⟩ := local_volume μ hG
  let V := Metric.closedBall (π p) 1
  have hV : V ∈ 𝓝 (π p) := Metric.closedBall_mem_nhds _ zero_lt_one
  let νK : Measure K := Measure.addHaar
  have hv : νK V ≠ ∞ := (isCompact_closedBall _ _).measure_lt_top.ne
  have : (μ.map e).IsAddHaarMeasure := e.isAddHaarMeasure_map μ
  let c := (μ.map e).addHaarScalarFactor (νK.prod ν)
  refine ⟨W ∩ π ⁻¹' V, inter_mem hW (π.continuous.continuousAt hV),
    2 * c * (νK V).toNNReal, fun S hS ↦ ?_⟩
  refine (hw _ (inter_subset_right.trans inter_subset_left)).trans ?_
  have himg : G '' (q ⁻¹' S ∩ (W ∩ π ⁻¹' V)) ⊆ e ⁻¹' (V ×ˢ S) := by
    rintro _ ⟨x, hx, rfl⟩
    change e (e.symm (π x, q x)) ∈ V ×ˢ S
    rw [e.apply_symm_apply]
    exact ⟨hx.2.2, hx.1⟩
  refine (mul_le_mul_right (measure_mono himg) (↑(2 : ℝ≥0) : ℝ≥0∞)).trans_eq ?_
  rw [← Measure.map_apply e.continuous.measurable (measurableSet_closedBall.prod hS),
    Measure.isAddLeftInvariant_eq_smul (μ.map e) (νK.prod ν), smul_apply,
    Measure.prod_prod, ENNReal.smul_def, smul_eq_mul, ENNReal.coe_mul,
    ENNReal.coe_mul, ENNReal.coe_toNNReal hv, mul_assoc, mul_assoc]

variable {M : Type*} [TopologicalSpace M] [MeasurableSpace M]
   (σ : Measure M)

/-- Local bounds in target coordinates are sufficient, by compactness of the
source. Distinct sheets of the submersion are counted with their multiplicity. -/
theorem compact_bound {K : Set D} (hK : IsCompact K) {Q : D → M} (hc : ∀ p ∈ K, ContinuousAt Q p)
    (χ : M → M → B)
    (hvol : ∀ z : M, ∃ V ∈ 𝓝 z, ∃ C : ℝ≥0, ∀ S : Set M, MeasurableSet S →
      MeasurableSet (χ z '' (S ∩ V)) ∧ ν (χ z '' (S ∩ V)) ≤ (C : ℝ≥0∞) * σ S)
    (hsub : ∀ p ∈ K, ∃ A : D →L[ℝ] B,
      HasStrictFDerivAt (χ (Q p) ∘ Q) A p ∧ Function.Surjective A) :
    ∃ C : ℝ≥0, ∀ S : Set M, MeasurableSet S →
       μ (Q ⁻¹' S ∩ K) ≤ (C : ℝ≥0∞) * σ S := by
  apply hK.induction_on (p := fun U ↦ ∃ C : ℝ≥0, ∀ S : Set M, MeasurableSet S →
       μ (Q ⁻¹' S ∩ U) ≤ (C : ℝ≥0∞) * σ S)
  · exact ⟨0, by simp⟩
  · rintro s t hst ⟨C, hC⟩
    exact ⟨C, fun S hS ↦ (measure_mono (Set.inter_subset_inter_right _ hst)).trans (hC S hS)⟩
  · rintro s t ⟨c, hs⟩ ⟨d, ht⟩
    refine ⟨c + d, fun S hS ↦ ?_⟩
    rw [inter_union_distrib_left, ENNReal.coe_add, add_mul]
    exact (measure_union_le _ _).trans (add_le_add (hs S hS) (ht S hS))
  intro p hp
  obtain ⟨V, hV, c, hv⟩ := hvol (Q p)
  obtain ⟨A, hA, hs⟩ := hsub p hp
  obtain ⟨U, hU, d, hu⟩ := local_bound μ ν hA hs
  refine ⟨U ∩ Q ⁻¹' V, mem_nhdsWithin_of_mem_nhds (inter_mem hU (hc p hp hV)),
    d * c, fun S hS ↦ ?_⟩
  have hpre : Q ⁻¹' S ∩ (U ∩ Q ⁻¹' V) ⊆ (χ (Q p) ∘ Q) ⁻¹' (χ (Q p) '' (S ∩ V)) ∩ U :=
    fun x hx ↦ ⟨⟨Q x, ⟨hx.1, hx.2.2⟩, rfl⟩, hx.2.1⟩
  rw [ENNReal.coe_mul, mul_assoc]
  exact (measure_mono hpre).trans ((hu _ (hv S hS).1).trans (mul_le_mul_right (hv S hS).2 _))

end Grassmannian.Submersion
