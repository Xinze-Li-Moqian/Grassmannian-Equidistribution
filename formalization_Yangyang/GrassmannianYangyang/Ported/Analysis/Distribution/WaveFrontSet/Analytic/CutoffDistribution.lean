-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/CutoffDistribution.lean (last changed d40ad8a47, sha256 338d9f887efe51b30d585bc7ad259d837944c5d8ec940de5044a22beac15cf30).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.TestFunction.CutoffSequence
public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.FourierConvention
public import TauCeti.Analysis.Distribution.TemperedDistribution.Cutoff
import TauCeti.Analysis.Calculus.ContDiff.Bounds

/-!
# Uniform distribution order for a family of localizations

The compact K is fixed before the order of the distribution is chosen. The
terms of a CutoffSequence are uniformly bounded at *each fixed order*, so the
Leibniz estimate works without knowing the order of u in advance.
-/

@[expose] public section

noncomputable section

open Filter Set TopologicalSpace TestFunction
open scoped Distributions Topology ContDiff

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {Ω : Opens E}
  {p : E}

namespace CutoffSequence

variable (s : CutoffSequence Ω p) (u : 𝓓'(Ω, ℂ))

/-- A genuine distribution on Ω, obtained by restricting Tau Ceti's compactly
supported tempered extension of the product. -/
def localized (n : ℕ) : 𝓓'(Ω, ℂ) :=
  TemperedDistribution.toDistribution Ω (u.cutoffTempered (s.φ n))

/-- The distributional product acts by multiplying the test by the cutoff. -/
theorem pairing (n : ℕ) (f : 𝓓(Ω, ℂ)) :
    (s.localized u n).complexPairing f =
      u.complexPairing (bilinLeftCLM (ContinuousLinearMap.mul ℝ ℂ) f.contDiff (s.φ n)) := by
  rw [localized, Distribution.complexPairing_toDistribution]
  exact u.cutoffTempered_apply _ fun x ↦ by simp

theorem dsupport_subset (n : ℕ) : Distribution.dsupport (s.localized u n) ⊆ s.K := by
  intro x hx
  refine (Distribution.mem_dsupport_iff x).mp hx s.K ?_ s.K.isCompact.isClosed
  intro f hf
  rw [← Distribution.complexPairing_postcompCLM_ofRealCLM, pairing]
  have hzero : bilinLeftCLM (ContinuousLinearMap.mul ℝ ℂ)
      (postcompCLM (𝕜 := ℝ) Complex.ofRealCLM f).contDiff (s.φ n) = 0 := by
    ext y
    by_cases hy : y ∈ tsupport f
    · have hy' : y ∉ tsupport (s.φ n) := fun h ↦ hf hy (s.support n h)
      simp [image_eq_zero_of_notMem_tsupport hy']
    · simp [image_eq_zero_of_notMem_tsupport hy]
  rw [hzero, map_zero]

/-- All localizations equal u on the same open neighborhood. -/
theorem agree (hp : p ∈ Ω) :
    ∃ W : Opens E, W ≤ Ω ∧ p ∈ W ∧ ∀ n,
      (Distribution.restrictCLM (s.localized u n) : 𝓓'(W, ℂ)) = Distribution.restrictCLM u := by
  obtain ⟨U, h, ho, hU⟩ := eventually_nhds_iff.mp s.plateau
  let W : Opens E := ⟨U ∩ Ω, ho.inter Ω.isOpen⟩
  have hW : W ≤ Ω := fun _ hy ↦ hy.2
  exact ⟨W, hW, ⟨hU, hp⟩, fun n ↦
    u.restrictCLM_toDistribution_cutoffTempered hW hW (fun z hz ↦ h z hz.1 n)⟩

/-- One order, one constant and one compact set work for every member of the
sequence. This estimate holds even on smooth functions without compact support. -/
theorem uniform_order :
    ∃ (m : ℕ) (C : ℝ), 0 ≤ C ∧ ∀ n (f : E → ℂ) (hf : ContDiff ℝ ∞ f) (B : ℝ), 0 ≤ B →
      (∀ i ≤ m, ∀ z ∈ s.K, ‖iteratedFDeriv ℝ i f z‖ ≤ B) →
      ‖u.complexPairing (bilinLeftCLM (ContinuousLinearMap.mul ℝ ℂ) hf (s.φ n))‖ ≤ C * B := by
  obtain ⟨m, C, -, hC, hu⟩ := u.exists_norm_complexPairing_le s.subset
  obtain ⟨A, hA, h⟩ := s.bounded m
  refine ⟨m, C * 2 ^ m * A, by positivity, fun n f hf B hB hb ↦ ?_⟩
  have heq : ⇑(bilinLeftCLM (ContinuousLinearMap.mul ℝ ℂ) hf (s.φ n)) =
      fun z ↦ f z * s.φ n z := by ext z; simp [mul_comm]
  refine (hu _ ?_ (2 ^ m * B * A) (by positivity) ?_).trans_eq (by ring)
  · rw [heq]
    exact tsupport_mul_subset_right.trans (s.support n)
  · intro i hi z
    rw [heq]
    refine (TauCeti.norm_iteratedFDeriv_mul_le_of_tsupport_subset isOpen_univ
      (subset_univ _) hf.contDiffOn (s.φ n).contDiff (s.support n) (n := i) (by simp) hB
      (fun j hj ↦ hb j (hj.trans hi)) (fun j hj ↦ h n j (hj.trans hi)) z).trans ?_
    gcongr
    norm_num

/-- Evaluating the Fourier transform of a compactly supported localization by
any test equal to one on K gives exactly the physical frequency used in the chart. -/
theorem fourier_eq (n : ℕ) {χ : 𝓓(Ω, ℂ)} (hχ : ∀ x ∈ s.K, χ x = 1) (η : E) :
    cutoffFourier (s.localized u n) χ η = cutoffFourier u (s.φ n) η := by
  rw [cutoffFourier, cutoffFourier, Distribution.localFourier_def, pairing,
    Distribution.localFourier_def]
  congr 1
  ext x
  by_cases hx : x ∈ tsupport (s.φ n)
  · simp [hχ x (s.support n hx)]
  · simp [image_eq_zero_of_notMem_tsupport hx]

end CutoffSequence

end GrassmannianEquidistribution.Microlocal
