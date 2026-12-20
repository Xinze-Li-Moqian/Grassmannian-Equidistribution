module

public import Grassmannian.MeasureTheory.InvariantMeasures.Admissible
public import Mathlib.MeasureTheory.Measure.Support
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.Topology.UrysohnsLemma

/-! # Weak limits with a fixed closed support constraint

Continuous tests vanishing on a closed set characterize the probabilities
carried by that set. Imposing flow and reversal invariance preserves
compactness, so their projections already form a closed set of probabilities.
-/

@[expose] public noncomputable section

open MeasureTheory Set Filter
open scoped Topology

namespace Grassmannian

variable {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
  [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y] {K : Set Y}

/-- A closed carrier is detected by continuous test functions. -/
theorem support_subset_iff_integrals_vanish (hK : IsClosed K) (μ : ProbabilityMeasure Y) :
    μ.toMeasure.support ⊆ K ↔
      ∀ F : C(Y, ℝ), EqOn F 0 K → (∫ y, F y ∂μ.toMeasure) = 0 := by
  constructor
  · intro h F hF
    have he : F =ᵐ[μ.toMeasure] (0 : Y → ℝ) := by
      filter_upwards [Measure.support_mem_ae (μ := μ.toMeasure)] with y hy
      exact hF (h hy)
    exact (integral_congr_ae he).trans (integral_zero _ _)
  · intro h z hz
    by_contra hn
    obtain ⟨F, h₀, h₁, hI⟩ := exists_continuous_zero_one_of_isClosed hK
      (isClosed_singleton (x := z)) (by simpa using hn)
    have hp : 0 < ∫ y, F y ∂μ.toMeasure := by
      apply (integral_pos_iff_support_of_nonneg (fun y ↦ (hI y).1)
        (F.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))).mpr
      apply (Measure.mem_support_iff_forall _).mp hz
      exact F.continuous.continuousAt.eventually_ne
        ((show F z = 1 from h₁ (mem_singleton z)).trans_ne one_ne_zero)
    exact hp.ne' (h F h₀)

/-- Concentration on a fixed closed set is weakly closed. -/
theorem isClosed_probabilities_supported (hK : IsClosed K) :
    IsClosed {μ : ProbabilityMeasure Y | μ.toMeasure.support ⊆ K} := by
  simp_rw [support_subset_iff_integrals_vanish hK, ofPred_forall]
  exact isClosed_iInter fun F ↦ isClosed_iInter fun _ ↦
    isClosed_eq (ProbabilityMeasure.continuous_integral_continuousMap F) continuous_const

/-- The carrier need not consist of periodic points and need not be invariant. -/
def invariantSupported (φ : Flow ℝ Y) (R : C(Y,Y)) (K : Set Y) : Set (ProbabilityMeasure Y) :=
  {μ | (∀ t, μ.map (φ t) = μ) ∧ μ.map R = μ ∧ μ.toMeasure.support ⊆ K}

variable [T2Space (ProbabilityMeasure Y)] {φ : Flow ℝ Y} {R : C(Y,Y)}

theorem isCompact_invariantSupported (φ : Flow ℝ Y) (R : C(Y,Y)) (hK : IsClosed K) :
    IsCompact (invariantSupported φ R K) := by
  have hf : IsClosed {μ : ProbabilityMeasure Y | ∀ t, μ.map (φ t) = μ} := by
    rw [ofPred_forall]
    exact isClosed_iInter fun t ↦
      isClosed_eq (ProbabilityMeasure.continuous_map (φ.continuous_toFun t)) continuous_id
  have hr : IsClosed {μ : ProbabilityMeasure Y | μ.map R = μ} :=
    isClosed_eq (ProbabilityMeasure.continuous_map R.continuous) continuous_id
  exact (hf.inter (hr.inter (isClosed_probabilities_supported hK))).isCompact

variable {M : Type*} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M]
  [T2Space (ProbabilityMeasure M)] {π : C(Y,M)} {area : ProbabilityMeasure M}

/-- Weak approximation of the base target is enough. The witness on the total
space is an admissible probability with the same closed support constraint. -/
theorem exists_admissible_of_mem_closure_projections (hK : IsClosed K)
    (h : area ∈ closure ((fun μ : ProbabilityMeasure Y ↦ μ.map π) ''
      invariantSupported φ R K)) :
    ∃ μ, IsAdmissible φ R π area μ ∧ μ.toMeasure.support ⊆ K := by
  have hc := (isCompact_invariantSupported φ R hK).image
    (ProbabilityMeasure.continuous_map π.continuous)
  rw [hc.isClosed.closure_eq] at h
  obtain ⟨μ, ⟨hf, hr, hs⟩, hp⟩ := h
  exact ⟨μ, ⟨hf, hr, hp⟩, hs⟩

end Grassmannian
