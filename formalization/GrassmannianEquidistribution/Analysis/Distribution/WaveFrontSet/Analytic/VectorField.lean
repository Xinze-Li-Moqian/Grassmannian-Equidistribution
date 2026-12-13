module

public import GrassmannianEquidistribution.Analysis.Distribution.AnalyticTransport
public import GrassmannianEquidistribution.Analysis.Distribution.TestFunction.DerivativeCutoff
public import GrassmannianEquidistribution.Analysis.Distribution.TestFunction.WeightedCutoff
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.Basic
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.Symbol
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.TransportIdentity

/-!
# Analytic characteristic inclusion for a vector field

For X = ∑ᵢ aᵢ ∂ᵥᵢ and Xu = 0, analytic singular directions annihilate X.
The coefficients are smooth with real analytic germs at the point. The
proof constructs Fourier witnesses directly, without any analytic PDE axiom.
-/

public section

open Filter LineDeriv Metric Set TopologicalSpace
open scoped Distributions Topology RealInnerProductSpace ContDiff

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Work with a bounded set of direction parameters around ξ, before
dilation by a positive real number. -/
private theorem cone_over {ξ : E} {W : Set E} (hW : W ∈ 𝓝 ξ) :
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

/-- With m fixed, N^(2m) can be absorbed into a constant to the power N.
R denotes the frequency weight, t the radial weight. -/
private theorem absorb_loss (m : ℕ) {A D L P : ℝ} (hA : 0 ≤ A)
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

private theorem radial_bound (ha : ∀ i, ContDiff ℝ ∞ (a i))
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
theorem analyticCutoffs_of_transport (ha : ∀ i, ContDiff ℝ ∞ (a i))
    (hu : (∑ i, Distribution.smulLeftCLM (ha i) (∂_{v i} u)) = 0)
    (hp : p ∈ Ω) (han : ∀ i, AnalyticAt ℝ (a i) p)
    (hn : ⟪∑ i, a i p • v i, ξ⟫ ≠ 0) : HasAnalyticCutoffs u p ξ := by
  obtain ⟨G, C, hC, hg, U, hU, W, hW, hcoeff⟩ := exists_inverse_symbol v ha han hn
  obtain ⟨L, hL, Γ, ho, hξ, hc, hrad⟩ := cone_over hW
  obtain ⟨s, hs, hcut⟩ := exists_weighted_cutoffs hp hU
  obtain ⟨m, A, hA, h⟩ := exists_cutoffFourier_bound u s.subset
  have hC' := zero_le_one.trans hC
  obtain ⟨D, hD, hd⟩ := CutoffSequence.Weighted.scaled (s := s) hcut hC' (m + m)
  let P := 1 + ∑ i, ‖v i‖ * (2 * C)
  have hP : 0 < P := by unfold P; positivity
  obtain ⟨F, hF, hf⟩ := absorb_loss m hA (one_pos.trans_le hD) hL hP
  refine ⟨s, Γ, ho, hξ, hc, F, hF, fun N hN η hη ↦ ?_⟩
  obtain ⟨w, hw, r, hr, rfl, hnorm⟩ := hrad η hη
  have hNr : 1 ≤ (N : ℝ) := by exact_mod_cast hN
  have hR := one_le_mul_of_one_le_of_one_le hD hNr
  refine hf N _ _ _ (by positivity) (norm_nonneg _) hnorm
    (radial_bound ha hu h (hg w) hC' (fun x hx ↦ hcoeff w hw x (hs hx))
      (zero_le_one.trans hD) hR (hd N hN).1 (s.support N) (hd N hN).2 hr)

/-- The analytic characteristic inclusion for Xu = 0,
in a fixed chart. No microlocal invariance theorem is used. -/
theorem inner_eq_zero_of_analytic_vector_field (ha : ∀ i, ContDiff ℝ ∞ (a i))
    (hu : (∑ i, Distribution.smulLeftCLM (ha i) (∂_{v i} u)) = 0)
    (han : ∀ i, AnalyticAt ℝ (a i) p)
    (hw : (p, ξ) ∈ chartAnalyticWaveFrontSet u) :
    ⟪∑ i, a i p • v i, ξ⟫ = 0 :=
  by_contra fun hn ↦ hw.2.2
    ((analyticCutoffs_of_transport ha hu hw.1 han hn).isAnalyticDirection hw.1)

/-- Chart-local version. Multiplying the *whole equation* by a smooth
plateau gives globally smooth representatives of the coefficients, without
changing their germs or extending the distribution out of the chart. -/
theorem inner_eq_zero_of_analytic_transport_on (ha : ∀ i, AnalyticOnNhd ℝ (a i) Ω)
    (hu : (∑ i, Distribution.smulLeftCLMOfContDiffOn
      ((ha i).contDiffOn_of_completeSpace (n := ∞)) (∂_{v i} u)) = 0)
    (hw : (p, ξ) ∈ chartAnalyticWaveFrontSet u) :
    ⟪∑ i, a i p • v i, ξ⟫ = 0 := by
  obtain ⟨b, hb, he, hu'⟩ := localize_transport
    (fun i ↦ (ha i).contDiffOn_of_completeSpace) hu hw.1
  have han (i) : AnalyticAt ℝ (b i) p := (ha i p hw.1).congr (he i)
  simp_rw [fun i ↦ (he i).eq_of_nhds]
  exact inner_eq_zero_of_analytic_vector_field hb hu' han hw

theorem SolvesAnalyticTransport.characteristic {Ω : Opens E} {u : 𝓓'(Ω, ℂ)}
    {X : E → E} {z ξ : E} (h : SolvesAnalyticTransport u X)
    (hw : (z, ξ) ∈ chartAnalyticWaveFrontSet u) : ⟪X z, ξ⟫ = 0 := by
  obtain ⟨n, v, a, ha, he, hu⟩ := h
  rw [he z hw.1]
  exact inner_eq_zero_of_analytic_transport_on ha hu hw

end GrassmannianEquidistribution.Microlocal
