module

public import Grassmannian.MeasureTheory.InvariantMeasures.SupportedLimits
import Grassmannian.MeasureTheory.Probability.WeightedProbability
import Mathlib.Analysis.LocallyConvex.Separation
import Mathlib.Analysis.LocallyConvex.WeakDual
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.Topology.ContinuousMap.Compact

/-!
# Separating projected probabilities by one test

Project the compact convex family of invariant symmetric probabilities carried by a
closed set. In the weak dual of the real continuous functions the image is again
compact and convex. If it misses the prescribed marginal, strict separation gives
one continuous test and one positive gap, uniform over the entire family.
-/

@[expose] public noncomputable section

open MeasureTheory Set

namespace Grassmannian

variable {M : Type*} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M] [CompactSpace M]

private def lawFunctional (ν : ProbabilityMeasure M) : WeakDual ℝ C(M, ℝ) :=
  let L : C(M, ℝ) →ₗ[ℝ] ℝ :=
    { toFun := fun H ↦ ∫ x, H x ∂ν.toMeasure
      map_add' := fun H G ↦ integral_add
        (H.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
        (G.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      map_smul' := fun c H ↦ integral_smul (μ := ν.toMeasure) c (H : M → ℝ) }
  StrongDual.toWeakDual (L.mkContinuous 1 fun H ↦ by
    simpa [L] using norm_integral_le_of_norm_le_const
      (μ := ν.toMeasure) (Filter.Eventually.of_forall H.norm_coe_le_norm))

private theorem continuous_lawFunctional :
    Continuous (lawFunctional (M := M)) :=
  WeakDual.continuous_of_continuous_eval fun H ↦
    ProbabilityMeasure.continuous_integral_continuousMap H

variable {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
  [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
  {φ : Flow ℝ Y} {R : C(Y,Y)} {K : Set Y} {π : C(Y,M)} {area : ProbabilityMeasure M}

private theorem convex_lawFunctional_image (hK : IsClosed K) :
    Convex ℝ ((fun μ : ProbabilityMeasure Y ↦ lawFunctional (μ.map π)) ''
      invariantSupported φ R K) := by
  rintro _ ⟨μ, ⟨hμ, hμr, hμs⟩, rfl⟩ _ ⟨ν, ⟨hν, hνr, hνs⟩, rfl⟩ a b ha hb hab
  let w : Fin 2 → ℝ := ![a, b]
  let m : Fin 2 → ProbabilityMeasure Y := ![μ, ν]
  have hn : ∀ i ∈ Finset.univ, 0 ≤ w i := by
    intro i _
    fin_cases i
    · exact ha
    · exact hb
  have hw : ∑ i, w i = 1 := by rw [Fin.sum_univ_two]; exact hab
  have hp : 0 < ∑ i, w i := hw.symm ▸ zero_lt_one
  refine ⟨weightedProbability _ w hn hp m, ⟨fun t ↦ ?_, ?_, ?_⟩, ?_⟩
  · have hm : (fun i ↦ (m i).map (φ t)) = m := by
      funext i
      fin_cases i
      · exact hμ t
      · exact hν t
    rw [map_weightedProbability _ _ _ _ _ (φ.continuous_toFun t).measurable, hm]
  · have hm : (fun i ↦ (m i).map R) = m := by
      funext i
      fin_cases i
      · exact hμr
      · exact hνr
    rw [map_weightedProbability _ _ _ _ _ R.continuous.measurable, hm]
  · apply (support_subset_iff_integrals_vanish hK _).mpr
    intro H hH
    have hu := (support_subset_iff_integrals_vanish hK μ).mp hμs H hH
    have hv := (support_subset_iff_integrals_vanish hK ν).mp hνs H hH
    rw [integral_weightedProbability, hw, Fin.sum_univ_two]
    simp [m, hu, hv]
  · apply ContinuousLinearMap.ext
    intro H
    change (∫ x, H x ∂((weightedProbability _ w hn hp m).map π).toMeasure) =
      a * (∫ x, H x ∂(μ.map π).toMeasure) + b * (∫ x, H x ∂(ν.map π).toMeasure)
    rw [map_weightedProbability _ _ _ _ _ π.continuous.measurable,
      integral_weightedProbability, hw, Fin.sum_univ_two, div_one]
    rfl

/-- The approximating invariant measure may depend on the single test and tolerance.
A single measure with the exact marginal follows from separation. -/
theorem exists_admissible_of_single_test [T2Space (ProbabilityMeasure Y)]
    [HasOuterApproxClosed M] (hK : IsClosed K)
    (h : ∀ H : C(M, ℝ), ∀ ε : ℝ, 0 < ε → ∃ μ ∈ invariantSupported φ R K,
      (∫ x, H x ∂area.toMeasure) ≤ (∫ x, H x ∂(μ.map π).toMeasure) + ε) :
    ∃ μ, IsAdmissible φ R π area μ ∧ μ.toMeasure.support ⊆ K := by
  let L := fun μ : ProbabilityMeasure Y ↦ lawFunctional (μ.map π)
  let P := L '' invariantSupported φ R K
  have hc : IsCompact P := (isCompact_invariantSupported φ R hK).image
    (continuous_lawFunctional.comp (ProbabilityMeasure.continuous_map π.continuous))
  have hv : Convex ℝ P := convex_lawFunctional_image hK
  have hmem : lawFunctional area ∈ P := by
    by_contra hm
    have : LocallyConvexSpace ℝ (WeakDual ℝ C(M, ℝ)) :=
      WeakBilin.locallyConvexSpace (B := topDualPairing ℝ C(M, ℝ))
    obtain ⟨l, b, hl, hb⟩ := geometric_hahn_banach_closed_point hv hc.isClosed hm
    obtain ⟨H, hH⟩ := LinearMap.dualEmbedding_surjective (topDualPairing ℝ C(M, ℝ)) l
    have he (ν : ProbabilityMeasure M) : l (lawFunctional ν) = ∫ x, H x ∂ν.toMeasure :=
      (congrArg (fun T ↦ T (lawFunctional ν)) hH).symm
    rw [he] at hb
    obtain ⟨μ, hμ, hu⟩ := h H _ (sub_pos.mpr hb)
    have hu' : l (lawFunctional (μ.map π)) < b := hl _ (mem_image_of_mem _ hμ)
    rw [he] at hu'
    linarith
  obtain ⟨μ, ⟨hμ, hr, hs⟩, hm⟩ := hmem
  refine ⟨μ, ⟨hμ, hr, ProbabilityMeasure.toMeasure_injective ?_⟩, hs⟩
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro F
  exact congrArg (fun l : WeakDual ℝ C(M, ℝ) ↦ l F.toContinuousMap) hm

end Grassmannian
