module

public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.CutoffTest
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Cutoff
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Expansion
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.PositiveModes
import TauCeti.Analysis.Calculus.ContDiff.Bounds

/-!
# One-sided analytic Fourier estimates in an angular chart

A linear equivalence e identifies a product of a Euclidean base and one angle
coordinate with the chart space. A test is evaluated as φ(e(x,θ)). The coordinate
distribution is taken relative to dx dθ. In particular the phase is measured
in radians and mode k + 1 has angular frequency k + 1.
-/

@[expose] public section

noncomputable section

open Complex Filter MeasureTheory Metric Set TopologicalSpace
open scoped Distributions Topology RealInnerProductSpace ContDiff FourierTransform

namespace GrassmannianEquidistribution.Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] {Ω : Opens E}

private def baseTransform (e : (B × ℝ) ≃L[ℝ] E) (a : ℕ → B → ℂ)
    (χ : B → ℂ) (k : ℕ) (η : E) : ℂ :=
  ∫ x : B, a k x * (χ x * exp (-I * ⟪e (x, 0), η⟫))

variable {u : 𝓓'(Ω, ℂ)} {e : (B × ℝ) ≃L[ℝ] E} {a : ℕ → B → ℂ}

private theorem bounded_baseTransform (hu : HasPositiveAngularExpansion u e a)
    (χ : 𝓓((⊤ : Opens B), ℂ)) (hχ : ∀ x ∈ tsupport χ, ∃ θ : ℝ, e (x, θ) ∈ Ω) :
    ∃ M : ℝ, 0 ≤ M ∧ ∀ k η, ‖baseTransform e a χ k η‖ ≤ M := by
  obtain ⟨A, hA, ha⟩ := hu.bounded _ χ.hasCompactSupport hχ
  have hi := (χ.continuous.integrable_of_hasCompactSupport
    (μ := volume) χ.hasCompactSupport).norm.const_mul A
  refine ⟨∫ x, A * ‖χ x‖, integral_nonneg (fun x ↦ mul_nonneg hA (norm_nonneg _)),
    fun k η ↦ norm_integral_le_of_norm_le hi ?_⟩
  filter_upwards [ha k] with x hx
  by_cases h : x ∈ tsupport χ
  · rw [norm_mul, norm_mul, neg_mul, exp_neg, norm_inv, norm_exp_I_mul_ofReal, inv_one, mul_one]
    exact mul_le_mul_of_nonneg_right (hx h) (norm_nonneg _)
  · simp [image_eq_zero_of_notMem_tsupport h]

omit [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B] in
private theorem split_phase (e : (B × ℝ) ≃L[ℝ] E) (x : B) (θ : ℝ) (η : E) :
    ⟪e (x, θ), η⟫ = ⟪e (x, 0), η⟫ + θ * ⟪e (0, 1), η⟫ := by
  have hp : (x, θ) = (x, (0 : ℝ)) + θ • ((0 : B), (1 : ℝ)) := by ext <;> simp
  rw [hp, map_add, map_smul, inner_add_left, real_inner_smul_left]

private theorem separated_sum (hu : HasPositiveAngularExpansion u e a)
    {χ : B → ℂ} {ψ : ℝ → ℂ} {φ : 𝓓(Ω, ℂ)}
    (hφ : ∀ x θ, φ (e (x, θ)) = χ x * ψ θ) (η : E) :
    HasSum (fun k : ℕ ↦ baseTransform e a χ k η *
        angularFourier ψ (⟪e (0, 1), η⟫ - ((k : ℝ) + 1))) (cutoffFourier u φ η) := by
  let Φ := TestFunction.bilinLeftCLM (ContinuousLinearMap.mul ℝ ℂ)
    (TauCeti.contDiff_fourierAtom ((2 * Real.pi)⁻¹ • η)) φ
  have hΦ (z : E) : Φ z = φ z * exp (-I * ⟪z, η⟫) := by
    simp only [Φ, TestFunction.bilinLeftCLM_apply, ContinuousLinearMap.mul_apply',
      TauCeti.fourierAtom_apply, real_inner_smul_right]
    congr 2
    push_cast
    have hp : (Real.pi : ℂ) ≠ 0 := ofReal_ne_zero.mpr Real.pi_ne_zero
    field_simp
  rw [cutoffFourier_eq _ _ _ hΦ]
  refine (hu.pairing Φ).congr_fun (fun k ↦ ?_)
  rw [baseTransform, ← integral_mul_const]
  refine integral_congr_ae (.of_forall fun x ↦ ?_)
  beta_reduce
  rw [mul_assoc, angularFourier_eq_integral, ← integral_const_mul]
  congr 1
  refine integral_congr_ae (.of_forall fun θ ↦ ?_)
  beta_reduce
  rw [hΦ, hφ, split_phase e x θ η]
  push_cast
  rw [show -I * (↑⟪e (x, 0), η⟫ + (θ : ℂ) * ↑⟪e (0, 1), η⟫) =
    -I * ↑⟪e (x, 0), η⟫ + -I * ↑⟪e (0, 1), η⟫ * θ by ring, exp_add]
  rw [show -I * (↑⟪e (0, 1), η⟫ - ((k : ℂ) + 1)) * θ =
    I * ((k : ℂ) + 1) * θ + -I * ↑⟪e (0, 1), η⟫ * θ by ring, exp_add]
  ring

private theorem uniform_comp {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (L : E →L[ℝ] F) (f : ℕ → F → ℂ) (hf : ∀ n, ContDiff ℝ ∞ (f n))
    (hb : ∀ j : ℕ, ∃ A : ℝ, 0 ≤ A ∧ ∀ n x, ‖iteratedFDeriv ℝ j (f n) x‖ ≤ A)
    (m : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ n j, j ≤ m → ∀ x, ‖iteratedFDeriv ℝ j (f n ∘ L) x‖ ≤ C := by
  choose A hA h using hb
  have hn (i : ℕ) : 0 ≤ A i * ‖L‖ ^ i := mul_nonneg (hA i) (by positivity)
  refine ⟨∑ i ∈ Finset.range (m + 1), A i * ‖L‖ ^ i, Finset.sum_nonneg (fun i _ ↦ hn i),
    fun n j hj x ↦ ?_⟩
  rw [L.iteratedFDeriv_comp_right (hf n) x (by simp)]
  refine (ContinuousMultilinearMap.norm_compContinuousLinearMap_le ..).trans ?_
  simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  exact (mul_le_mul_of_nonneg_right (h j n _) (by positivity)).trans
    (Finset.single_le_sum (fun i _ ↦ hn i) (Finset.mem_range.mpr (Nat.lt_succ_of_le hj)))

omit [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B] in
private theorem uniform_product (e : (B × ℝ) ≃L[ℝ] E)
    (χ : 𝓓((⊤ : Opens B), ℂ)) (ψ : ℕ → 𝓓((⊤ : Opens ℝ), ℂ))
    (hb : ∀ j : ℕ, ∃ A : ℝ, 0 ≤ A ∧ ∀ n y, ‖iteratedFDeriv ℝ j (ψ n : ℝ → ℂ) y‖ ≤ A)
    (m : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ n j, j ≤ m → ∀ z : E,
      ‖iteratedFDeriv ℝ j (fun p ↦ χ (e.symm p).1 * ψ n (e.symm p).2) z‖ ≤ C := by
  let L := (ContinuousLinearMap.fst ℝ B ℝ).comp e.symm.toContinuousLinearMap
  let R := (ContinuousLinearMap.snd ℝ B ℝ).comp e.symm.toContinuousLinearMap
  have hχ (j : ℕ) : ∃ C : ℝ, 0 ≤ C ∧ ∀ _n : ℕ, ∀ x, ‖iteratedFDeriv ℝ j (χ : B → ℂ) x‖ ≤ C := by
    obtain ⟨C, hC, h⟩ := χ.hasCompactSupport.exists_bound_iteratedFDeriv_of_contDiff
      (χ.contDiff.of_le (m := j) (by simp))
    exact ⟨C, hC, fun _ ↦ h j le_rfl⟩
  obtain ⟨C, hC, hL⟩ := uniform_comp L (fun _ ↦ χ) (fun _ ↦ χ.contDiff) hχ m
  obtain ⟨D, hD, hR⟩ := uniform_comp R (fun n ↦ ψ n) (fun n ↦ (ψ n).contDiff) hb m
  refine ⟨2 ^ m * (C * D), by positivity, fun n j hj z ↦ ?_⟩
  have hl : ContDiff ℝ m (χ ∘ L) := (χ.contDiff.of_le (by simp)).comp L.contDiff
  have hr : ContDiff ℝ m (ψ n ∘ R) := ((ψ n).contDiff.of_le (by simp)).comp R.contDiff
  exact hl.norm_iteratedFDeriv_mul_le_two_pow hr (x := z)
    (fun i hi ↦ hL n i hi z) (fun i hi ↦ hR n i hi z) j hj

omit [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B] in
private theorem product_sequence {p : E} {θ : ℝ} {R : ℝ} (hR : 0 < R)
    (χ : 𝓓((⊤ : Opens B), ℂ)) (ψ : ℕ → 𝓓((⊤ : Opens ℝ), ℂ))
    (hχ : ∀ᶠ x in 𝓝 (e.symm p).1, χ x = 1) (hθ : (e.symm p).2 = θ)
    (hp : ∀ n, ∀ y ∈ closedBall θ R, ψ n y = 1)
    (hs : ∀ n, tsupport (ψ n) ⊆ closedBall θ (4 * R))
    (hb : ∀ j : ℕ, ∃ A : ℝ, 0 ≤ A ∧ ∀ n y, ‖iteratedFDeriv ℝ j (ψ n : ℝ → ℂ) y‖ ≤ A)
    (hK : e '' (tsupport χ ×ˢ closedBall θ (4 * R)) ⊆ Ω) :
    ∃ Φ : CutoffSequence Ω p, ∀ n x y, Φ.φ n (e (x, y)) = χ x * ψ n y := by
  let K : Compacts E := ⟨_, (χ.hasCompactSupport.isCompact.prod
    (isCompact_closedBall θ (4 * R))).image e.continuous⟩
  let f (n : ℕ) (z : E) := χ (e.symm z).1 * ψ n (e.symm z).2
  have hf (n : ℕ) : ContDiff ℝ ∞ (f n) :=
    (χ.contDiff.comp (contDiff_fst.comp e.symm.contDiff)).mul
      ((ψ n).contDiff.comp (contDiff_snd.comp e.symm.contDiff))
  have hfs (n : ℕ) : tsupport (f n) ⊆ K := by
    refine closure_minimal (fun z hz ↦ ?_) K.isCompact.isClosed
    change χ (e.symm z).1 * ψ n (e.symm z).2 ≠ 0 at hz
    exact ⟨e.symm z, ⟨subset_tsupport χ (left_ne_zero_of_mul hz),
      hs n (subset_tsupport (ψ n) (right_ne_zero_of_mul hz))⟩, e.apply_symm_apply z⟩
  let Φ (n : ℕ) : 𝓓(Ω, ℂ) :=
    ⟨f n, hf n, K.isCompact.of_isClosed_subset (isClosed_tsupport _) (hfs n), (hfs n).trans hK⟩
  have hplateau : ∀ᶠ z in 𝓝 p, ∀ n, Φ n z = 1 := by
    have hθ' : closedBall θ R ∈ 𝓝 (e.symm p).2 := hθ ▸ closedBall_mem_nhds θ hR
    filter_upwards [(e.symm.continuous.fst.tendsto p).eventually hχ,
      (e.symm.continuous.snd.tendsto p).eventually (eventually_mem_set.mpr hθ')] with z hz hz'
    intro n
    change χ (e.symm z).1 * ψ n (e.symm z).2 = 1
    rw [hz, hp n _ hz', one_mul]
  refine ⟨⟨K, hK, Φ, hfs, hplateau, uniform_product e χ ψ hb⟩, fun n x y ↦ ?_⟩
  change f n (e (x, y)) = _
  simp [f]

/-- On every negative angular ray, positive modes give both the analytic cutoff
estimate and absence from the *smooth* wave front set. Only the latter
uses the fixed-cutoff definition. No transport equation is needed for this step. -/
theorem HasPositiveAngularExpansion.negative_frequency [FiniteDimensional ℝ E]
    (hu : HasPositiveAngularExpansion u e a) {p ξ : E} (hp : p ∈ Ω)
    (hξ : ⟪e (0, 1), ξ⟫ < 0) :
    HasAnalyticCutoffs u p ξ ∧ (p, ξ) ∉ u.waveFrontSet := by
  let x := (e.symm p).1
  let θ := (e.symm p).2
  have hbox : e ⁻¹' (Ω : Set E) ∈ 𝓝 (x, θ) :=
    e.continuous.continuousAt.preimage_mem_nhds (Ω.isOpen.mem_nhds (by simpa [x, θ] using hp))
  obtain ⟨U, hU, J, hJ, hrect⟩ := mem_nhds_prod_iff.mp hbox
  obtain ⟨χ, W, hW, hxW, hχ, hsχ⟩ := TestFunction.exists_eqOn_one_tsupport_subset
    (Ω := (⊤ : Opens B)) (n := ⊤) (𝕜 := ℂ) hU (Set.mem_univ x)
  obtain ⟨r, hr, hrJ⟩ := Metric.nhds_basis_closedBall.mem_iff.mp hJ
  let R := r / 4
  have hR : 0 < R := by unfold R; positivity
  obtain ⟨ψ, hψ, hsψ, hb, C, hC, hc⟩ := exists_angular_cutoffs θ hR
  have hK : e '' (tsupport χ ×ˢ closedBall θ (4 * R)) ⊆ Ω := by
    rw [show 4 * R = r by unfold R; ring]
    exact image_subset_iff.mpr ((prod_mono hsχ hrJ).trans hrect)
  obtain ⟨Φ, hΦ⟩ := product_sequence (e := e) (p := p) hR χ ψ
    ((hW.eventually_mem hxW).mono fun _ hx ↦ hχ hx) rfl hψ hsψ hb hK
  obtain ⟨A, hA, hbound⟩ := bounded_baseTransform hu χ fun y hy ↦
    ⟨θ, hrect (show (y, θ) ∈ U ×ˢ J from ⟨hsχ hy, mem_of_mem_nhds hJ⟩)⟩
  let τ := innerSL ℝ (e (0, 1))
  have hneg : τ ξ < 0 := by simpa only [τ, innerSL_apply_apply] using hξ
  have hsum (n : ℕ) (η : E) :
      HasSum (fun k : ℕ ↦ baseTransform e a χ k η *
        angularFourier (ψ n) (τ η - ((k : ℝ) + 1))) (cutoffFourier u (Φ.φ n) η) :=
    separated_sum hu (hΦ n) η
  constructor
  · exact ⟨Φ, analytic_estimate_of_positive_modes hneg hA hC hbound hc
      (fun n _ ↦ hsum n)⟩
  · have hne : ξ ≠ 0 := by rintro rfl; simp at hneg
    obtain ⟨c, hc₀, hc₁, Γ, ho, hξΓ, hΓ, ht⟩ := exists_negative_cone hneg
    refine (notMem_waveFrontSet_iff_cutoff hp hne).mpr
      ⟨Φ.φ 0, Φ.plateau.mono (fun _ hy ↦ hy 0), Γ, ho, hξΓ, hΓ, fun N ↦ ?_⟩
    obtain ⟨D, -, hd⟩ := angularFourier_decay (ψ 0).contDiff (ψ 0).hasCompactSupport (N + 2)
    let Z := ∑' k : ℕ, 1 / ((k : ℝ) + 1) ^ 2
    refine ⟨max 1 (A * D / c ^ N * Z), lt_of_lt_of_le one_pos (le_max_left _ _), fun η hη ↦ ?_⟩
    apply (le_div_iff₀ (by positivity)).mpr
    rw [mul_comm]
    refine (norm_sum_positive_modes hc₀ hc₁ (norm_nonneg η) (ht η hη) (hsum 0 η)
      (B := A * D) ?_).trans (le_max_right _ _)
    intro k
    rw [norm_mul, mul_left_comm]
    exact mul_le_mul (hbound k η) (hd _) (by positivity) hA

end GrassmannianEquidistribution.Microlocal
