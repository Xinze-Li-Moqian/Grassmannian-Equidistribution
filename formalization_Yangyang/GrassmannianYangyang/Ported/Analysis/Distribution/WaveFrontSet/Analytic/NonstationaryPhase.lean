-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/NonstationaryPhase.lean (last changed d40ad8a47, sha256 dfd389d6def2bf9e2a58213d2053a5cdf09b23b6bfbd82498b3c98ad53fd2214).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Analytic.Growth
public import GrassmannianYangyang.Ported.Analysis.Distribution.TestFunction.DerivativeCutoff
public import GrassmannianYangyang.Ported.Analysis.Distribution.TestFunction.WeightedCutoff
public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.PhaseIntegral
import TauCeti.Analysis.Distribution.TestFunction.PartitionOfUnity

/-!
# Nonstationary phase for analytic changes of coordinates

The support, plateau and all fixed seminorm bounds are uniform in N.
The diffeomorphism only needs to be analytic near the point in question.
-/

public section

open Filter MeasureTheory TestFunction TopologicalSpace
open scoped Distributions Topology InnerProduct RealInnerProductSpace ContDiff

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {Ω : Opens E} {p : E}

theorem CutoffSequence.uniform_phase_bound (s : CutoffSequence Ω p) :
    ∃ A : ℝ, 0 ≤ A ∧ ∀ (N : ℕ) (f : E → E) (ζ η : E),
      ‖phaseIntegral f (s.φ N) ζ η‖ ≤ A := by
  obtain ⟨M, hM, h⟩ := s.bounded 0
  refine ⟨M * volume.real (s.K : Set E), mul_nonneg hM measureReal_nonneg,
    fun N f ζ η ↦ phaseIntegral_le f (s.support N) (fun x ↦ ?_) ζ η⟩
  simpa [norm_iteratedFDeriv_zero] using h N 0 le_rfl x

theorem exists_nonstationary_neighborhood {f : E → E} (hf : ContDiffOn ℝ ∞ f Ω)
    (ha : AnalyticAt ℝ f p) (hp : p ∈ Ω) {c : ℝ} (hc : 0 < c) :
    ∃ W ∈ 𝓝 p, ∀ s : CutoffSequence Ω p, (s.K : Set E) ⊆ W → s.Weighted → ∀ l : ℕ,
      ∃ B : ℝ, 1 ≤ B ∧ ∀ N : ℕ, 1 ≤ N → ∀ ζ η : E,
        c * (‖η‖ + ‖ζ‖) ≤ ‖((fderiv ℝ f p)†) ζ - η‖ →
        (1 + ‖(ζ, η)‖) ^ (N + l) * ‖phaseIntegral f (s.φ N) ζ η‖ ≤ B * (B * N) ^ N := by
  obtain ⟨χ, hχ⟩ := TestFunction.exists_eventually_eq_one_nhds (n := ⊤) hp
  let σ : E → E := fun x ↦ χ x • f x
  have hσ : ContDiff ℝ ∞ σ :=
    hf.contDiff_smul_of_tsupport_subset Ω.isOpen χ.contDiff.contDiffOn χ.tsupport_subset
  have he : f =ᶠ[𝓝 p] σ := hχ.mono fun x hx ↦ by simp [σ, hx]
  obtain ⟨U, hU, C, hC, h⟩ := separated_phase_direction hσ (ha.congr he) hc
  have hC' := zero_le_one.trans hC
  refine ⟨_, inter_mem he hU, fun s hs hweight l ↦ ?_⟩
  obtain ⟨D, hD, hd⟩ := hweight.scaled hC' l
  have hD' := zero_le_one.trans hD
  let P := 2 * (1 + C * (2 * C)) * D
  have hP : 0 ≤ P := by unfold P; positivity
  obtain ⟨B, hB, hb⟩ := analytic_growth_shift l
    (mul_nonneg hD' (measureReal_nonneg (μ := volume) (s := (s.K : Set E)))) hP
  refine ⟨B, hB, fun N hN ζ η hsep ↦ ?_⟩
  rw [he.fderiv_eq] at hsep
  obtain ⟨v, g, hv, hg, hg'⟩ := h ζ η hsep
  have hI : phaseIntegral f (s.φ N) ζ η = phaseIntegral σ (s.φ N) ζ η := by
    apply integral_congr_ae
    filter_upwards with x
    by_cases hx : x ∈ tsupport (s.φ N)
    · rw [show f x = σ x from (hs (s.support N hx)).1]
    · simp [image_eq_zero_of_notMem_tsupport hx]
  rw [hI]
  have hR := one_le_mul_of_one_le_of_one_le hD (show 1 ≤ (N : ℝ) by exact_mod_cast hN)
  refine (phase_bound_of_scaled_cutoff hσ hg hC' hD' hR hv (s.support N)
    (fun x hx ↦ hg' x (hs hx).2) (hd N hN).1 (hd N hN).2).trans (le_trans ?_ (hb N hN))
  rw [← mul_assoc (2 * (1 + C * (2 * C))) D]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity)
    (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (Nat.cast_nonneg _)) hP) _)
    (mul_nonneg hD' measureReal_nonneg)

/-- A sequence with controlled nonstationary phase decay in any prescribed
neighborhood. The number of additional orders l is fixed before N. -/
theorem exists_nonstationary_cutoffs {f : E → E} (hf : ContDiffOn ℝ ∞ f Ω)
    (ha : AnalyticAt ℝ f p) (hp : p ∈ Ω) {W : Set E} (hW : W ∈ 𝓝 p)
    {c : ℝ} (hc : 0 < c) (l : ℕ) :
    ∃ s : CutoffSequence Ω p, (s.K : Set E) ⊆ W ∧
      ∃ B : ℝ, 1 ≤ B ∧ ∀ N : ℕ, 1 ≤ N → ∀ ζ η : E,
        c * (‖η‖ + ‖ζ‖) ≤ ‖((fderiv ℝ f p)†) ζ - η‖ →
        (1 + ‖(ζ, η)‖) ^ (N + l) * ‖phaseIntegral f (s.φ N) ζ η‖ ≤ B * (B * N) ^ N := by
  obtain ⟨U, hU, hh⟩ := exists_nonstationary_neighborhood hf ha hp hc
  obtain ⟨s, hs, hw⟩ := exists_weighted_cutoffs hp (inter_mem hW hU)
  exact ⟨s, fun _ hx ↦ (hs hx).1, hh s (fun _ hx ↦ (hs hx).2) hw l⟩

end GrassmannianEquidistribution.Microlocal
