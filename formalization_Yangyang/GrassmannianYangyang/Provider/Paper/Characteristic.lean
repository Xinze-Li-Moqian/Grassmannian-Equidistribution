module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianEquidistribution.Analysis.Distribution.AnalyticTransport
import GrassmannianEquidistribution.Analysis.Distribution.TestFunction.DerivativeCutoff
import GrassmannianEquidistribution.Analysis.Distribution.TestFunction.WeightedCutoff
import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.Symbol
import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.TransportIdentity

/-! # The characteristic set of weak analytic transport -/

@[expose] public noncomputable section

open Filter LineDeriv Metric Set TopologicalSpace
open scoped Distributions Topology RealInnerProductSpace ContDiff
open GrassmannianEquidistribution.Microlocal

namespace GrassmannianYangyang.Provider

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Dilate a bounded neighborhood to obtain one open cone and a uniform radial norm comparison. -/
private theorem open_radial_cone {ξ : E} {W : Set E} (hW : W ∈ 𝓝 ξ) :
    ∃ L : ℝ, 0 < L ∧ ∃ Γ : Set E, IsOpen Γ ∧ ξ ∈ Γ ∧
      (∀ t : ℝ, 0 < t → ∀ η ∈ Γ, t • η ∈ Γ) ∧
      ∀ η ∈ Γ, ∃ w ∈ W, ∃ r : ℝ, 0 < r ∧ η = r • w ∧ 1 + ‖η‖ ≤ L * max 1 r := by
  obtain ⟨δ, hδ, hsub⟩ := Metric.mem_nhds_iff.mp hW
  let Γ := {η : E | ∃ r : ℝ, 0 < r ∧ r⁻¹ • η ∈ ball ξ δ}
  refine ⟨1 + (δ + ‖ξ‖), by positivity, Γ, ?_, ⟨1, one_pos, by simpa using hδ⟩, ?_, ?_⟩
  · refine isOpen_iff_mem_nhds.mpr fun η hη ↦ ?_
    obtain ⟨r, hr, hw⟩ := hη
    have ht : Continuous (fun z : E ↦ r⁻¹ • z) := continuous_const_smul _
    filter_upwards [(ht.tendsto η).eventually (isOpen_ball.eventually_mem hw)] with y hy
    exact ⟨r, hr, hy⟩
  · rintro t ht η ⟨r, hr, hw⟩
    refine ⟨t * r, mul_pos ht hr, ?_⟩
    rwa [mul_inv_rev, mul_smul, inv_smul_smul₀ ht.ne']
  · rintro η ⟨r, hr, hw⟩
    let w := r⁻¹ • η
    have he : η = r • w := (smul_inv_smul₀ hr.ne' η).symm
    refine ⟨w, hsub hw, r, hr, he, ?_⟩
    have hbound : ‖w‖ ≤ δ + ‖ξ‖ :=
      (norm_le_norm_sub_add w ξ).trans (add_le_add_left
        (by simpa [dist_eq_norm] using (mem_ball.mp hw).le : ‖w - ξ‖ ≤ δ) _)
    rw [he, norm_smul, Real.norm_eq_abs, abs_of_pos hr, add_mul, one_mul, mul_comm r]
    exact add_le_add (le_max_left _ _) (mul_le_mul hbound (le_max_right _ _) hr.le (by positivity))

/-- The fixed distribution order contributes a polynomial factor in the cutoff index. -/
private theorem absorb_polynomial_loss (m : ℕ) {A D L P : ℝ} (hA : 0 ≤ A)
    (hD : 0 < D) (hL : 0 < L) (hP : 0 < P) :
    ∃ C : ℝ, 0 < C ∧ ∀ (N : ℕ) (R t F : ℝ), 0 < R → 0 ≤ F → R ≤ L * t →
      t ^ (N + m) * F ≤ A * (D * (P * (D * N)) ^ (N + m) * (D * N) ^ m) * R ^ m →
      R ^ N * F ≤ C * (C * N) ^ N := by
  let B := L ^ m * A * D * (P * D) ^ m * D ^ m
  let Q := L * P * D * 2 ^ (m + m)
  have hQ : 0 < Q := by unfold Q; positivity
  have hB : 0 ≤ B := by unfold B; positivity
  refine ⟨max B Q, hQ.trans_le (le_max_right _ _), fun N R t F hR hF ht hd ↦ ?_⟩
  have hn : (N : ℝ) ^ (m + m) ≤ (2 ^ (m + m) : ℝ) ^ N := by
    rw [← pow_mul, Nat.mul_comm, pow_mul]
    exact pow_le_pow_left₀ (by positivity) (by exact_mod_cast N.lt_two_pow_self.le) _
  apply le_of_mul_le_mul_right _ (pow_pos hR m)
  calc
    R ^ N * F * R ^ m = R ^ (N + m) * F := by rw [pow_add]; ring
    _ ≤ (L * t) ^ (N + m) * F := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hR.le ht _) hF
    _ = L ^ (N + m) * (t ^ (N + m) * F) := by rw [mul_pow, mul_assoc]
    _ ≤ L ^ (N + m) * (A * (D * (P * (D * N)) ^ (N + m) * (D * N) ^ m) * R ^ m) :=
      mul_le_mul_of_nonneg_left hd (by positivity)
    _ = B * (L * P * D * N) ^ N * (N : ℝ) ^ (m + m) * R ^ m := by
      simp only [B, pow_add, mul_pow]
      ring
    _ ≤ B * (L * P * D * N) ^ N * (2 ^ (m + m) : ℝ) ^ N * R ^ m := by gcongr
    _ = B * (Q * N) ^ N * R ^ m := by
      simp only [Q, mul_pow]
      ring
    _ ≤ _ := by
      have h₁ : B ≤ max B Q := le_max_left _ _
      have h₂ : Q ≤ max B Q := le_max_right _ _
      gcongr

variable {ι : Type*} [Fintype ι] {Ω : Opens E} {u : 𝓓'(Ω, ℂ)}
  {v : ι → E} {a : ι → E → ℝ} {p ξ : E}

private theorem radial_fourier_estimate (ha : ∀ i, ContDiff ℝ ∞ (a i))
    (hu : (∑ i, Distribution.smulLeftCLM (ha i) (∂_{v i} u)) = 0)
    {K : Compacts E} {m : ℕ} {A : ℝ}
    (h : ∀ φ : 𝓓(Ω, ℂ), tsupport φ ⊆ K → ∀ B : ℝ, 0 ≤ B →
      (∀ i ≤ m, ∀ x, ‖iteratedFDeriv ℝ i (φ : E → ℂ) x‖ ≤ B) →
      ∀ η : E, ‖cutoffFourier u φ η‖ ≤ A * B * (1 + ‖η‖) ^ m)
    {g : E → ℝ} (hg : ContDiff ℝ ∞ g) {C : ℝ} (hC : 0 ≤ C) {w : E}
    (hcoeff : ∀ x ∈ K, ⟪∑ i, a i x • v i, w⟫ * g x = 1 ∧
      ∀ i (j : ℕ), ‖iteratedFDeriv ℝ j (fun z ↦ a i z * g z) x‖ ≤
        C * C ^ j * j.factorial)
    {N : ℕ} {D R : ℝ} (hD : 0 ≤ D) (hR : 1 ≤ R)
    (hq : 2 * C * (↑(N + (m + m) : ℕ) : ℝ) ≤ R)
    {φ : 𝓓(Ω, ℂ)} (hs : tsupport φ ⊆ K)
    (hφ : ∀ j ≤ N + (m + m), ∀ x, ‖iteratedFDeriv ℝ j (φ : E → ℂ) x‖ ≤ D * R ^ j)
    {r : ℝ} (hr : 0 < r) :
    let P := 1 + ∑ i, ‖v i‖ * (2 * C)
    max 1 r ^ (N + m) * ‖cutoffFourier u φ (r • w)‖ ≤
      A * (D * (P * R) ^ (N + m) * R ^ m) * (1 + ‖r • w‖) ^ m := by
  intro P
  have hP : 1 ≤ P := le_add_of_nonneg_right (Finset.sum_nonneg fun i _ ↦ by positivity)
  have hR' := zero_le_one.trans hR
  obtain ⟨k, hk, hkr⟩ : ∃ k : ℕ, k ≤ N + m ∧ max 1 r ^ (N + m) = r ^ k := by
    rcases le_total r 1 with ht | ht
    · exact ⟨0, Nat.zero_le _, by rw [max_eq_left ht, one_pow, pow_zero]⟩
    · exact ⟨N + m, le_rfl, by rw [max_eq_right ht]⟩
  let hb := fun i ↦ (ha i).mul hg
  let ψ := (transportStep v hb)^[k] φ
  have hψ : ‖cutoffFourier u ψ (r • w)‖ = r ^ k * ‖cutoffFourier u φ (r • w)‖ := by
    unfold ψ hb
    rw [cutoffFourier_iterate_transportStep ha hg hu
      (fun x hx ↦ (hcoeff x (hs hx)).1) r k, norm_mul, norm_pow, norm_mul, Complex.norm_I,
      one_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hr]
  rw [hkr, ← hψ]
  apply h ψ ((tsupport_iterate_transportStep v hb φ k).trans hs) _ (by positivity)
  intro j hj x
  refine (iterate_transportStep_bound v hb φ hs hC hD hR' (fun y hy ↦ (hcoeff y hy).2)
    hq hφ k j (by omega) x).trans ?_
  have hPR := one_le_mul_of_one_le_of_one_le hP hR
  exact mul_le_mul (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hPR hk) hD)
    (pow_le_pow_right₀ hR hj) (by positivity) (by positivity)

variable [FiniteDimensional ℝ E]

/-- Direct analytic estimate on an open cone about a noncharacteristic
direction. The same cutoff sequence works on that entire cone. -/
private theorem noncharacteristic_cutoffs (ha : ∀ i, ContDiff ℝ ∞ (a i))
    (hu : (∑ i, Distribution.smulLeftCLM (ha i) (∂_{v i} u)) = 0)
    (hp : p ∈ Ω) (han : ∀ i, AnalyticAt ℝ (a i) p)
    (hn : ⟪∑ i, a i p • v i, ξ⟫ ≠ 0) : HasAnalyticCutoffs u p ξ := by
  obtain ⟨G, C, hC, hg, U, hU, W, hW, hcoeff⟩ := exists_inverse_symbol v ha han hn
  obtain ⟨L, hL, Γ, ho, hξ, hc, hrad⟩ := open_radial_cone hW
  obtain ⟨s, hs, hcut⟩ := exists_weighted_cutoffs hp hU
  obtain ⟨m, A, hA, h⟩ := exists_cutoffFourier_bound u s.subset
  have hC₀ : 0 ≤ C := zero_le_one.trans hC
  obtain ⟨D, hD, hd⟩ := CutoffSequence.Weighted.scaled (s := s) hcut hC₀ (m + m)
  let P := 1 + ∑ i, ‖v i‖ * (2 * C)
  have hP : 0 < P := by unfold P; positivity
  obtain ⟨F, hF, hf⟩ := absorb_polynomial_loss m hA (one_pos.trans_le hD) hL hP
  refine ⟨s, Γ, ho, hξ, hc, F, hF, fun N hN η hη ↦ ?_⟩
  obtain ⟨w, hw, r, hr, rfl, hnorm⟩ := hrad η hη
  have hNr : 1 ≤ (N : ℝ) := by exact_mod_cast hN
  have hR := one_le_mul_of_one_le_of_one_le hD hNr
  refine hf N _ _ _ (by positivity) (norm_nonneg _) hnorm
    (radial_fourier_estimate ha hu h (hg w) hC₀ (fun x hx ↦ hcoeff w hw x (hs hx))
      (zero_le_one.trans hD) hR (hd N hN).1 (s.support N) (hd N hN).2 hr)

variable {Ω : Opens E} (u : 𝓓'(Ω, ℂ))

/-- Analytic singular directions of a weak solution annihilate its transport field. -/
theorem characteristic :
    ∀ (X : E → E) (p ξ : E), SolvesAnalyticTransport u X →
      (p, ξ) ∈ analyticWaveFront u → ⟪X p, ξ⟫ = 0 := by
  intro X p ξ hX hWF
  change (p, ξ) ∈ chartAnalyticWaveFrontSet u at hWF
  obtain ⟨n, directions, coefficients, analytic, hfield, htransport⟩ := hX
  obtain ⟨b, hb, hgerm, hlocal⟩ := localize_transport
    (fun i ↦ (analytic i).contDiffOn_of_completeSpace) htransport hWF.1
  have ha (i : Fin n) : AnalyticAt ℝ (b i) p := (analytic i p hWF.1).congr (hgerm i)
  have hsymbol : X p = ∑ i, b i p • directions i := by
    rw [hfield p hWF.1]
    exact Finset.sum_congr rfl fun i _ ↦
      congrArg (fun c : ℝ ↦ c • directions i) (hgerm i).eq_of_nhds
  by_contra hne
  have hcutoff := noncharacteristic_cutoffs hb hlocal hWF.1 ha (hsymbol ▸ hne)
  exact hWF.2.2 (hcutoff.isAnalyticDirection hWF.1)

end GrassmannianYangyang.Provider
