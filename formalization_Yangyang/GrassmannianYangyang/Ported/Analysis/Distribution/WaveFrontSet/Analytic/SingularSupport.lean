-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SingularSupport.lean (last changed d40ad8a47, sha256 b55e1f846e3657d7c5cef97722b634928b5a7147e81c17eac5a8ca186a0d0e5e).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.CommonCutoffs
public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.SmoothInclusion
public import GrassmannianYangyang.Ported.Analysis.Fourier.DerivativeBounds
import TauCeti.Analysis.Distribution.WaveFrontSet.SingularSupport
import TauCeti.Analysis.Fourier.Decay

/-!
# Projection of the analytic wave front set

The regularity conclusion is an actual integral representation of the
distribution by a real analytic function. The reverse direction uses
factorial derivative bounds for analytic germs and the same cutoff family.
-/

@[expose] public section

noncomputable section

open Set Filter MeasureTheory TopologicalSpace Distribution TestFunction
open scoped Distributions ContDiff Topology FourierTransform

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {Ω : Opens E} {u : 𝓓'(Ω, ℂ)} {p ξ : E}

/-- A local analytic representative, tested against all real test functions
supported in the stated open neighborhood. -/
def HasAnalyticRepresentative (u : 𝓓'(Ω, ℂ)) (p : E) : Prop :=
  ∃ V : Set E, IsOpen V ∧ p ∈ V ∧ V ⊆ Ω ∧ ∃ f : E → ℂ,
    AnalyticOnNhd ℝ f V ∧ ∀ φ : 𝓓(Ω, ℝ), tsupport φ ⊆ V → u φ = ∫ x, φ x • f x

def chartAnalyticSingularSupport (u : 𝓓'(Ω, ℂ)) : Set E :=
  {p | p ∈ Ω ∧ ¬ HasAnalyticRepresentative u p}

/-- An empty wave front fiber gives an analytic representative near the point. -/
theorem hasAnalyticRepresentative_of_no_waveFront (hp : p ∈ Ω)
    (h : ∀ ξ, (p, ξ) ∉ chartAnalyticWaveFrontSet u) : HasAnalyticRepresentative u p := by
  have hm (ξ : E) (hξ : ξ ≠ 0) : u.IsMicrolocallySmoothAt p ξ :=
    IsAnalyticDirection.isMicrolocallySmoothAt (by_contra fun hn ↦ h ξ ⟨hp, hξ, hn⟩)
  obtain ⟨U, hU, hr⟩ := exists_nhds_forall_decay_of_forall_isMicrolocallySmoothAt hm
  obtain ⟨χ, W, hW, hw, hχ, hχs⟩ := exists_eqOn_one_tsupport_subset
    (n := ⊤) (𝕜 := ℂ) hU hp
  obtain ⟨f, hf, ht⟩ := exists_contDiff_apply_eq_integral_of_forall_decay (hr χ hχs)
  have hu (φ : 𝓓(Ω, ℝ)) (hφ : tsupport φ ⊆ W) : u φ = ∫ x, φ x • f x :=
    ht φ (hχ.mono ((subset_tsupport _).trans hφ))
  obtain ⟨s, hs, D, hD, hd⟩ := exists_common_cutoffs hp h (hW.mem_nhds hw)
  have ha : AnalyticAt ℝ f p := by
    refine analyticAt_of_fourier_sequence hf (fun n x ↦ s.φ n x * f x)
      (fun n ↦ (s.φ n).contDiff.mul hf) (fun n ↦ (s.φ n).hasCompactSupport.mul_right)
      (s.plateau.mono fun x hx n ↦ by rw [hx n, one_mul]) hD ?_
    intro N hN η
    rw [← localFourier_eq_fourier (hf.continuous.locallyIntegrable.locallyIntegrableOn W)
      hu ((s.support N).trans hs)]
    exact hd _ hN η
  obtain ⟨V, hv, ho, hpV⟩ := mem_nhds_iff.mp
    (inter_mem (Ω.isOpen.mem_nhds hp) (inter_mem (hW.mem_nhds hw) ha.eventually_analyticAt))
  exact ⟨V, ho, hpV, fun _ hx ↦ (hv hx).1, f, fun _ hx ↦ (hv hx).2.2,
    fun φ hφ ↦ hu φ (fun _ hx ↦ (hv (hφ hx)).2.1)⟩

/-- An analytic germ is regular in every direction. -/
theorem HasAnalyticRepresentative.isAnalyticDirection (h : HasAnalyticRepresentative u p)
    (ξ : E) : IsAnalyticDirection u p ξ := by
  obtain ⟨W, hW, hw, hsub, f, hf, ht⟩ := h
  have hp := hsub hw
  have hf' : ContDiffOn ℝ ∞ f W := hf.contDiffOn_of_completeSpace
  obtain ⟨C, hC, hcoeff⟩ := factorial_bound_of_analyticAt (hf p hw)
  have hC' := zero_le_one.trans hC
  obtain ⟨s, hs, hweight⟩ := exists_weighted_cutoffs hp (inter_mem (hW.mem_nhds hw) hcoeff)
  obtain ⟨D, hD, hd⟩ := CutoffSequence.Weighted.scaled (s := s) hweight hC' 0
  have hD' := zero_le_one.trans hD
  let A := max (2 * D) (2 * C * D * volume.real (s.K : Set E))
  have hA : 2 * D ≤ A := le_max_left _ _
  have hD₀ : 0 < D := one_pos.trans_le hD
  apply HasAnalyticCutoffs.isAnalyticDirection _ hp
  refine hasAnalyticCutoffs_of_localFourier s isOpen_univ (mem_univ ξ) (fun _ _ _ _ ↦ trivial)
    ((show 0 < 2 * D by positivity).trans_le hA) (fun N hN η _ ↦ ?_)
  let F : E → ℂ := fun x ↦ f x * s.φ N x
  have hsN : tsupport (s.φ N) ⊆ W := fun _ hx ↦ (hs (s.support N hx)).1
  have hF : ContDiff ℝ ∞ F :=
    (ContinuousLinearMap.mul ℝ ℂ).contDiff_of_tsupport_subset_right hf'
      (s.φ N).contDiff.contDiffOn hW hsN
  have hfs : tsupport F ⊆ (s.K : Set E) := tsupport_mul_subset_right.trans (s.support N)
  have he : u.localFourier (s.φ N) η = 𝓕 F η := by
    rw [localFourier_eq_fourier (hf'.continuousOn.locallyIntegrableOn hW.measurableSet) ht hsN]
    simp only [F, mul_comm (f _) (s.φ N _)]
  rw [he]
  have hR := one_le_mul_of_one_le_of_one_le hD (show 1 ≤ (N : ℝ) by exact_mod_cast hN)
  have hb (j : ℕ) (hj : j ≤ N) (x : E) :
      ‖iteratedFDeriv ℝ j F x‖ ≤ 2 * (C * D * (D * N) ^ N) := by
    by_cases hx : x ∈ s.K
    · have hj' : 2 * C * j ≤ D * N :=
        (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hj) (by positivity)).trans (hd N hN).1
      exact (weighted_smul hW hf' (s.φ N) hC' hD' (zero_le_one.trans hR)
        (hs hx).1 (hs hx).2 hj' (fun i hi ↦ hd N hN |>.2 i (hi.trans hj) x)).trans
          (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hR hj)
            (by positivity)) (by positivity))
    · have hz : iteratedFDeriv ℝ j F x = 0 :=
        by_contra fun hn ↦ hx (hfs (support_iteratedFDeriv_subset j hn))
      rw [hz, norm_zero]
      positivity
  refine (TauCeti.one_add_norm_pow_mul_norm_fourier_le_of_tsupport_subset
    (hF.of_le (by simp)) s.K.isCompact.measure_ne_top hfs hb η).trans ?_
  have hvol := measureReal_nonneg (μ := volume) (s := (s.K : Set E))
  have hA' : 2 * C * D * volume.real (s.K : Set E) ≤ A := le_max_right _ _
  calc
    _ = 2 * C * D * volume.real (s.K : Set E) * (2 * D * N) ^ N := by
      simp only [mul_pow]; ring
    _ ≤ _ := by gcongr

theorem hasAnalyticRepresentative_iff (hp : p ∈ Ω) :
    HasAnalyticRepresentative u p ↔ ∀ ξ, (p, ξ) ∉ chartAnalyticWaveFrontSet u :=
  ⟨fun h ξ hw ↦ hw.2.2 (h.isAnalyticDirection ξ), hasAnalyticRepresentative_of_no_waveFront hp⟩

theorem fst_image_chartAnalyticWaveFrontSet (u : 𝓓'(Ω, ℂ)) :
    Prod.fst '' chartAnalyticWaveFrontSet u = chartAnalyticSingularSupport u := by
  ext x
  constructor
  · rintro ⟨⟨p, ξ⟩, hw, rfl⟩
    exact ⟨hw.1, fun h ↦ hw.2.2 (h.isAnalyticDirection ξ)⟩
  · rintro ⟨hp, hn⟩
    obtain ⟨ξ, hξ⟩ := not_forall.mp (mt (hasAnalyticRepresentative_iff hp).mpr hn)
    exact ⟨(x, ξ), not_not.mp hξ, rfl⟩

end GrassmannianEquidistribution.Microlocal
