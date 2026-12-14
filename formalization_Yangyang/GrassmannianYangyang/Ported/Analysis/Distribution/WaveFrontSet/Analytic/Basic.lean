-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Basic.lean (last changed d40ad8a47, sha256 3ebd67d3ab5f47ce4b96340d3229c20394dcc9579b98fdb0dafacab06123f44e).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.CutoffDistribution
public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.CutoffTest

/-!
# Analytic directions in a single chart

We take the Fourier sequence condition as the *definition*
in a real Euclidean chart. The localized distributions are arbitrary, with
common compact support and a common finite-order bound. They need not be
multiples of the original distribution. No coordinate independence or analytic
elliptic regularity is assumed here.
-/

@[expose] public section

noncomputable section

open Filter Set TopologicalSpace TestFunction MeasureTheory
open scoped Distributions Topology RealInnerProductSpace

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {Ω : Opens E} {u : 𝓓'(Ω, ℂ)} {p ξ : E}

/-- Concrete boundedness for compactly supported distributions. The same
seminorm on K works on every test for every member of the family. -/
structure UniformlySupported (v : ℕ → 𝓓'(Ω, ℂ)) (K : Compacts E) : Prop where
  subset : (K : Set E) ⊆ Ω
  support : ∀ n, Distribution.dsupport (v n) ⊆ K
  order : ∃ (m : ℕ) (C : ℝ), 0 ≤ C ∧ ∀ n (f : 𝓓(Ω, ℂ)) (B : ℝ), 0 ≤ B →
    (∀ i ≤ m, ∀ z ∈ K, ‖iteratedFDeriv ℝ i f z‖ ≤ B) → ‖(v n).complexPairing f‖ ≤ C * B

theorem CutoffSequence.uniformlySupported (s : CutoffSequence Ω p) (u : 𝓓'(Ω, ℂ)) :
    UniformlySupported (s.localized u) s.K := by
  obtain ⟨m, C, hC, h⟩ := s.uniform_order u
  refine ⟨s.subset, s.dsupport_subset u, m, C, hC, fun n f B hB hb ↦ ?_⟩
  rw [s.pairing]
  exact h n _ f.contDiff B hB hb

/-- For a compactly supported distribution, a cutoff equal to one on a
neighborhood of the support computes an unambiguous Fourier transform. -/
theorem cutoffFourier_independent {K : Set E} (hu : Distribution.dsupport u ⊆ K)
    {χ ψ : 𝓓(Ω, ℂ)} (hχ : ∀ᶠ x in 𝓝ˢ K, χ x = 1)
    (hψ : ∀ᶠ x in 𝓝ˢ K, ψ x = 1) (η : E) :
    cutoffFourier u χ η = cutoffFourier u ψ η := by
  simp only [cutoffFourier, Distribution.localFourier_def]
  apply u.complexPairing_eq_of_eventuallyEq
  refine Filter.EventuallyEq.filter_mono ?_ (nhdsSet_mono hu)
  filter_upwards [hχ, hψ] with x hx hy
  simp [hx, hy]

/-- Fourier sequence condition with the angular-frequency phase, one fixed
open neighborhood of agreement and a single constant for all N ≥ 1. -/
def IsAnalyticDirection (u : 𝓓'(Ω, ℂ)) (p ξ : E) : Prop :=
  ∃ (W : Opens E) (K : Compacts E) (v : ℕ → 𝓓'(Ω, ℂ)) (χ : 𝓓(Ω, ℂ)),
    W ≤ Ω ∧ p ∈ W ∧ UniformlySupported v K ∧
    (∀ n, (Distribution.restrictCLM (v n) : 𝓓'(W, ℂ)) = Distribution.restrictCLM u) ∧
    (∀ᶠ x in 𝓝ˢ (K : Set E), χ x = 1) ∧
    ∃ Γ : Set E, IsOpen Γ ∧ ξ ∈ Γ ∧ (∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ) ∧
    ∃ C : ℝ, 0 < C ∧ ∀ N : ℕ, 1 ≤ N → ∀ η ∈ Γ,
      ‖η‖ ^ N * ‖cutoffFourier (v N) χ η‖ ≤ C * (C * (N + 1)) ^ N

/-- Analytic wave front set in the given chart, by the Fourier sequence test. -/
def chartAnalyticWaveFrontSet (u : 𝓓'(Ω, ℂ)) : Set (E × E) :=
  {q | q.1 ∈ Ω ∧ q.2 ≠ 0 ∧ ¬ IsAnalyticDirection u q.1 q.2}

theorem isOpen_setOf_isAnalyticDirection (u : 𝓓'(Ω, ℂ)) :
    IsOpen {q : E × E | IsAnalyticDirection u q.1 q.2} := by
  refine isOpen_iff_mem_nhds.mpr fun q h ↦ ?_
  obtain ⟨W, K, v, χ, hW, hx, hb, ha, hχ, Γ, ho, hξ, hc, hd⟩ := h
  filter_upwards [(W.isOpen.prod ho).mem_nhds (show q ∈ (W : Set E) ×ˢ Γ from ⟨hx, hξ⟩)]
    with y hy
  exact ⟨W, K, v, χ, hW, hy.1, hb, ha, hχ, Γ, ho, hy.2, hc, hd⟩

theorem IsAnalyticDirection.smul (h : IsAnalyticDirection u p ξ) {t : ℝ} (ht : 0 < t) :
    IsAnalyticDirection u p (t • ξ) := by
  obtain ⟨W, K, v, χ, hW, hx, hb, ha, hχ, Γ, ho, hξ, hc, hd⟩ := h
  exact ⟨W, K, v, χ, hW, hx, hb, ha, hχ, Γ, ho, hc t ht _ hξ, hc, hd⟩

variable [FiniteDimensional ℝ E]

/-- The stronger product estimate from the angular calculation supplies
all the distributional data in the chart definition. -/
theorem HasAnalyticCutoffs.isAnalyticDirection (h : HasAnalyticCutoffs u p ξ) (hp : p ∈ Ω) :
    IsAnalyticDirection u p ξ := by
  obtain ⟨s, Γ, ho, hξ, hc, D, hD, hd⟩ := h
  obtain ⟨W, hW, hx, ha⟩ := s.agree u hp
  obtain ⟨χ, hχ, -⟩ := exists_complex_cutoff_tsupport_subset (Ω := Ω) (n := ⊤)
    s.K.isCompact Ω.isOpen s.subset subset_rfl
  refine ⟨W, s.K, s.localized u, χ, hW, hx, s.uniformlySupported u, ha, hχ,
    Γ, ho, hξ, hc, D, hD, fun N hN η hη ↦ ?_⟩
  rw [s.fourier_eq u N (fun _ h ↦ (hχ.filter_mono (nhds_le_nhdsSet h)).self_of_nhds)]
  calc
    _ ≤ (1 + ‖η‖) ^ N * ‖cutoffFourier u (s.φ N) η‖ := by gcongr; linarith
    _ ≤ D * (D * N) ^ N := hd N hN η hη
    _ ≤ _ := by gcongr; linarith

/-- Absence over a single point persists on a neighborhood. Compactness is
used only on the unit sphere, with positive rescaling for all other rays. -/
theorem eventually_no_chartAnalyticWaveFrontSet (hp : p ∈ Ω)
    (h : ∀ ξ, (p, ξ) ∉ chartAnalyticWaveFrontSet u) :
    ∀ᶠ x in 𝓝 p, ∀ η, (x, η) ∉ chartAnalyticWaveFrontSet u := by
  have hreg : ∀ ξ ∈ Metric.sphere (0 : E) 1,
      ∀ᶠ q : E × E in 𝓝 (p, ξ), IsAnalyticDirection u q.1 q.2 := by
    intro ξ hξ
    have hdir : IsAnalyticDirection u p ξ := by
      by_contra hn
      exact h ξ ⟨hp, ne_zero_of_mem_unit_sphere ⟨ξ, hξ⟩, hn⟩
    exact (isOpen_setOf_isAnalyticDirection u).mem_nhds hdir
  filter_upwards [(isCompact_sphere (0 : E) 1).eventually_forall_of_forall_eventually
    (P := fun x η ↦ IsAnalyticDirection u x η) hreg] with x hx
  intro η hη
  have ht := norm_pos_iff.mpr hη.2.1
  have hy : ‖η‖⁻¹ • η ∈ Metric.sphere (0 : E) 1 := by
    rw [Metric.mem_sphere, dist_zero_right, norm_smul, Real.norm_eq_abs,
      abs_of_pos (inv_pos.mpr ht), inv_mul_cancel₀ ht.ne']
  exact hη.2.2 (by simpa only [smul_inv_smul₀ ht.ne'] using (hx _ hy).smul ht)

end GrassmannianEquidistribution.Microlocal
