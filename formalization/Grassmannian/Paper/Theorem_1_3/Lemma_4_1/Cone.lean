module

public import Grassmannian.Analysis.Microlocal.AnalyticWaveFront
public import Grassmannian.Paper.Theorem_1_3.Lemma_4_1.FlowInvariance
import TauCeti.Analysis.Distribution.SmulLeft
public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.MeasureTheory.Probability.Borel
public import Grassmannian.Geometry.Riemannian.AnalyticMetric
public import Grassmannian.Analysis.Fourier.BranchDensity
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.SmoothDensity
import Grassmannian.Analysis.Fourier.FiberAverage
import Grassmannian.Analysis.Microlocal.TestFunction.DerivativeCutoff
public import Grassmannian.Analysis.Fourier.Angles.LocalExpansion
public import Grassmannian.Analysis.Fourier.Angles.PositiveModes
public import Grassmannian.Analysis.Fourier.Angles.Transform
import Grassmannian.Analysis.Microlocal.Analytic.Basic
import Grassmannian.Analysis.Microlocal.WaveFrontSet.CutoffTest
import TauCeti.Analysis.Calculus.ContDiff.Bounds
import TauCeti.Analysis.Fourier.Decay

/-! # Negative angular cones for the positive expansion

First localize the angular Fourier sum in a Euclidean product chart. The
surface argument supplies that sum by incorporating the Liouville density
into its base coefficients.
-/

@[expose] public noncomputable section

open Complex MeasureTheory Metric Set Real Filter TopologicalSpace TestFunction LineDeriv
open scoped ContDiff Distributions FourierTransform Topology RealInnerProductSpace
open Grassmannian.Microlocal

namespace Grassmannian.Surfaces

section Fourier

private theorem integral_norm_derivative_le {f : ℝ → ℂ} (hf : ContDiff ℝ ∞ f)
    {a b A : ℝ} (hs : tsupport f ⊆ Icc a b) {m : ℕ}
    (h : ∀ t, ‖iteratedFDeriv ℝ m f t‖ ≤ A) :
    (∫ t, ‖iteratedFDeriv ℝ m f t‖) ≤ A * volume.real (Icc a b) := by
  have hcompact : HasCompactSupport (iteratedFDeriv ℝ m f) :=
    isCompact_Icc.of_isClosed_subset (isClosed_tsupport _)
        ((tsupport_iteratedFDeriv_subset _).trans hs)
  have hi : Integrable (iteratedFDeriv ℝ m f) :=
    ((hf.of_le (m := m) (by simp)).continuous_iteratedFDeriv le_rfl)
      |>.integrable_of_hasCompactSupport hcompact
  have hJ := (integrable_indicator_iff measurableSet_Icc).2
    (integrableOn_const (isCompact_Icc.measure_ne_top (μ := (volume : Measure ℝ))) :
      IntegrableOn (fun _ : ℝ ↦ A) (Icc a b) volume)
  refine (integral_mono hi.norm hJ ?_).trans_eq ?_
  · intro x
    by_cases hx : x ∈ Icc a b
    · simpa [hx] using h x
    · simp [hx, Function.notMem_support.mp
        (fun he ↦ hx (hs (tsupport_iteratedFDeriv_subset _ (subset_tsupport _ he))))]
  · rw [integral_indicator_const _ measurableSet_Icc, smul_eq_mul, mul_comm]

private theorem angular_decay_at_top_order {f : ℝ → ℂ} (hf : ContDiff ℝ ∞ f)
    {a b A B : ℝ} (hs : tsupport f ⊆ Icc a b) {m : ℕ}
    (hzero : ∀ t, ‖f t‖ ≤ A) (hhigh : ∀ t, ‖iteratedFDeriv ℝ m f t‖ ≤ B) (t : ℝ) :
    (1 + |t|) ^ m * ‖angularFourier f t‖ ≤ 2 ^ m * (max A B * volume.real (Icc a b)) := by
  have hind (j : ℕ) : Integrable (iteratedFDeriv ℝ j f) :=
    ((hf.of_le (m := j) (by simp)).continuous_iteratedFDeriv le_rfl).integrable_of_hasCompactSupport
      (isCompact_Icc.of_isClosed_subset (isClosed_tsupport _)
        ((tsupport_iteratedFDeriv_subset _).trans hs))
  have hπ : 0 < 2 * π := by positivity
  rcases le_total |t| 1 with ht | ht
  · have hz : ‖angularFourier f t‖ ≤ A * volume.real (Icc a b) := by
      refine (Real.norm_fourier_le_integral_norm _ _).trans ?_
      simpa only [norm_iteratedFDeriv_zero] using
        integral_norm_derivative_le hf hs (m := 0)
          (by simpa only [norm_iteratedFDeriv_zero] using hzero)
    have hpow : (1 + |t|) ^ m ≤ (2 : ℝ) ^ m :=
      pow_le_pow_left₀ (by positivity) (by linarith) _
    exact (mul_le_mul hpow hz (norm_nonneg _) (by positivity)).trans
      (mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_right (le_max_left _ _) (by positivity)) (by positivity))
  · have htdecay := TauCeti.pow_mul_norm_fourier_le_integral_norm_iteratedFDeriv
      (fun j hj ↦ (hf.of_le (m := m) (by simp)).differentiable_iteratedFDeriv
        (by exact_mod_cast hj))
      (fun j _ ↦ hind j) ((2 * π)⁻¹ * t)
    have hscale : 2 * π * ‖(2 * π)⁻¹ * t‖ = |t| := by
      rw [Real.norm_eq_abs, abs_mul, abs_of_pos (inv_pos.mpr hπ), ← mul_assoc,
        mul_inv_cancel₀ hπ.ne', one_mul]
    rw [hscale] at htdecay
    calc
      _ ≤ (2 * |t|) ^ m * ‖angularFourier f t‖ := by gcongr; linarith
      _ = 2 ^ m * (|t| ^ m * ‖angularFourier f t‖) := by rw [mul_pow, mul_assoc]
      _ ≤ 2 ^ m * (B * volume.real (Icc a b)) := by
        exact mul_le_mul_of_nonneg_left
          (htdecay.trans (integral_norm_derivative_le hf hs hhigh)) (by positivity)
      _ ≤ _ := by
        gcongr
        exact le_max_right _ _

/-- The angular cutoff is the ordinary weighted cutoff on the line.
Two extra derivatives give a summable bound for the angular modes. -/
private theorem angular_cutoffs_fourier (J : Set ℝ) (hJ : IsOpen J) (θ : ℝ) (hθ : θ ∈ J) :
    ∃ (ψ : CutoffSequence (⊤ : Opens ℝ) θ) (C : ℝ), (ψ.K : Set ℝ) ⊆ J ∧ 0 < C ∧
      ∀ n : ℕ, 1 ≤ n → ∀ t : ℝ,
        (1 + |t|) ^ (n + 2) * ‖angularFourier (ψ.φ n) t‖ ≤ C * (C * n) ^ n := by
  obtain ⟨r, hr, hs⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (hJ.mem_nhds hθ)
  rw [Real.closedBall_eq_Icc] at hs
  obtain ⟨ψ, hK, hw⟩ := exists_weighted_cutoffs (Ω := (⊤ : Opens ℝ))
    (p := θ) (by trivial) (U := Icc (θ-r) (θ+r)) (by apply Icc_mem_nhds <;> linarith)
  obtain ⟨D, hD, hb⟩ := hw 2
  let V := volume.real (Icc (θ-r) (θ+r))
  let C := max (4 * D * V) (2 * D)
  have hC : 0 < C := lt_of_lt_of_le (by linarith : 0 < 2 * D) (le_max_right _ _)
  refine ⟨ψ, C, hK.trans hs, hC, fun n hn t ↦ ?_⟩
  have hDn : 1 ≤ D * (n : ℝ) := one_le_mul_of_one_le_of_one_le hD (by exact_mod_cast hn)
  have hhigh (x : ℝ) : ‖iteratedFDeriv ℝ (n + 2) (ψ.φ n : ℝ → ℂ) x‖ ≤ D * (D * n) ^ n := by
    simpa using hb n hn (n+2) le_rfl x
  have hlow (x : ℝ) : ‖ψ.φ n x‖ ≤ D := by
    simpa [norm_iteratedFDeriv_zero] using hb n hn 0 (Nat.zero_le _) x
  have hD0 : 0 < D := by linarith
  calc
    _ ≤ 2 ^ (n+2) * (max D (D * (D * n) ^ n) * V) :=
      angular_decay_at_top_order (ψ.φ n).contDiff ((ψ.support n).trans hK) hlow hhigh t
    _ = (4 * D * V) * (2 * D * n) ^ n := by
      rw [max_eq_right (le_mul_of_one_le_right hD0.le (one_le_pow₀ hDn)), pow_add,
        mul_assoc 2 D, mul_pow 2]
      ring
    _ ≤ C * (C * n) ^ n := by
      exact mul_le_mul (le_max_left _ _)
        (pow_le_pow_left₀ (by positivity)
          (mul_le_mul_of_nonneg_right (le_max_right _ _) (Nat.cast_nonneg _)) _)
        (by positivity) hC.le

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
  · rw [norm_mul, norm_mul, neg_mul, Complex.exp_neg, norm_inv, norm_exp_I_mul_ofReal,
      inv_one, mul_one]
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
    -I * ↑⟪e (x, 0), η⟫ + -I * ↑⟪e (0, 1), η⟫ * θ by ring, Complex.exp_add]
  rw [show -I * (↑⟪e (0, 1), η⟫ - ((k : ℂ) + 1)) * θ =
    I * ((k : ℂ) + 1) * θ + -I * ↑⟪e (0, 1), η⟫ * θ by ring, Complex.exp_add]
  ring

private theorem uniform_comp {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (L : E →L[ℝ] F) (f : ℕ → F → ℂ) (hf : ∀ n, ContDiff ℝ ∞ (f n))
    (m : ℕ)
    (hb : ∀ j : ℕ, j ≤ m → ∃ A : ℝ, 0 ≤ A ∧ ∀ n x, ‖iteratedFDeriv ℝ j (f n) x‖ ≤ A) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ n j, j ≤ m → ∀ x, ‖iteratedFDeriv ℝ j (f n ∘ L) x‖ ≤ C := by
  choose A hA h using hb
  let D (i : ℕ) := if hi : i ≤ m then A i hi * ‖L‖ ^ i else 0
  have hn (i : ℕ) : 0 ≤ D i := by
    by_cases hi : i ≤ m
    · simpa [D, hi] using mul_nonneg (hA i hi) (show 0 ≤ ‖L‖ ^ i by positivity)
    · simp [D, hi]
  refine ⟨∑ i ∈ Finset.range (m + 1), D i, Finset.sum_nonneg (fun i _ ↦ hn i),
    fun n j hj x ↦ ?_⟩
  rw [L.iteratedFDeriv_comp_right (hf n) x (by simp)]
  refine (ContinuousMultilinearMap.norm_compContinuousLinearMap_le ..).trans ?_
  simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  refine (mul_le_mul_of_nonneg_right (h j hj n _) (by positivity)).trans ?_
  simpa only [D, dite_eq_left hj] using
    Finset.single_le_sum (fun i _ ↦ hn i) (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))

omit [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B] in
private theorem uniform_product (e : (B × ℝ) ≃L[ℝ] E)
    (χ : 𝓓((⊤ : Opens B), ℂ)) (ψ : ℕ → 𝓓((⊤ : Opens ℝ), ℂ))
    (m : ℕ)
    (hb : ∀ j : ℕ, j ≤ m → ∃ A : ℝ, 0 ≤ A ∧ ∀ n y, ‖iteratedFDeriv ℝ j (ψ n : ℝ → ℂ) y‖ ≤ A) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ n j, j ≤ m → ∀ z : E,
      ‖iteratedFDeriv ℝ j (fun p ↦ χ (e.symm p).1 * ψ n (e.symm p).2) z‖ ≤ C := by
  let L := (ContinuousLinearMap.fst ℝ B ℝ).comp e.symm.toContinuousLinearMap
  let R := (ContinuousLinearMap.snd ℝ B ℝ).comp e.symm.toContinuousLinearMap
  have hχ (j : ℕ) : ∃ C : ℝ, 0 ≤ C ∧ ∀ _n : ℕ, ∀ x, ‖iteratedFDeriv ℝ j (χ : B → ℂ) x‖ ≤ C := by
    obtain ⟨C, hC, h⟩ := χ.hasCompactSupport.exists_bound_iteratedFDeriv_of_contDiff
      (χ.contDiff.of_le (m := j) (by simp))
    exact ⟨C, hC, fun _ ↦ h j le_rfl⟩
  obtain ⟨C, hC, hL⟩ := uniform_comp L (fun _ ↦ χ) (fun _ ↦ χ.contDiff) m (fun j _ ↦ hχ j)
  obtain ⟨D, hD, hR⟩ := uniform_comp R (fun n ↦ ψ n) (fun n ↦ (ψ n).contDiff) m hb
  refine ⟨2 ^ m * (C * D), by positivity, fun n j hj z ↦ ?_⟩
  have hl : ContDiff ℝ m (χ ∘ L) := (χ.contDiff.of_le (by simp)).comp L.contDiff
  have hr : ContDiff ℝ m (ψ n ∘ R) := ((ψ n).contDiff.of_le (by simp)).comp R.contDiff
  exact hl.norm_iteratedFDeriv_mul_le_two_pow hr (x := z)
    (fun i hi ↦ hL n i hi z) (fun i hi ↦ hR n i hi z) j hj

omit [MeasurableSpace B] [BorelSpace B] in
private theorem product_tests [FiniteDimensional ℝ E] {p : E} (hp : p ∈ Ω) :
    ∃ (χ : 𝓓((⊤ : Opens B), ℂ)) (ψ : ℕ → ℝ → ℂ) (Φ : CutoffSequence Ω p) (C : ℝ),
      0 < C ∧
      (∀ n, 1 ≤ n → ∀ t, (1 + |t|) ^ (n + 2) * ‖angularFourier (ψ n) t‖ ≤ C * (C*n)^n) ∧
      (∀ x ∈ tsupport χ, ∃ t : ℝ, e (x, t) ∈ Ω) ∧
      ∀ n x t, Φ.φ n (e (x, t)) = χ x * ψ n t := by
  let x := (e.symm p).1
  let θ := (e.symm p).2
  have hbox : e ⁻¹' (Ω : Set E) ∈ 𝓝 (x, θ) :=
    e.continuous.continuousAt.preimage_mem_nhds (Ω.isOpen.mem_nhds (by simpa [x, θ] using hp))
  obtain ⟨U, hU, J, hJ, hrect⟩ := mem_nhds_prod_iff.mp hbox
  obtain ⟨χ, W, hW, hxW, hχ, hsχ⟩ := TestFunction.exists_eqOn_one_tsupport_subset
    (Ω := (⊤ : Opens B)) (n := ⊤) (𝕜 := ℂ) hU (Set.mem_univ x)
  obtain ⟨J₀, hJJ, ho, hθ⟩ := _root_.mem_nhds_iff.mp hJ
  obtain ⟨ψ, C, hI, hC, hdecay⟩ := angular_cutoffs_fourier J₀ ho θ hθ
  let K : Compacts E := ⟨e '' (tsupport χ ×ˢ (ψ.K : Set ℝ)),
    (χ.hasCompactSupport.isCompact.prod ψ.K.isCompact).image e.continuous⟩
  have hK : (K : Set E) ⊆ Ω := image_subset_iff.mpr ((prod_mono hsχ (hI.trans hJJ)).trans hrect)
  let f (n : ℕ) (z : E) := χ (e.symm z).1 * ψ.φ n (e.symm z).2
  have hf (n : ℕ) : ContDiff ℝ ∞ (f n) :=
    (χ.contDiff.comp (contDiff_fst.comp e.symm.contDiff)).mul
      ((ψ.φ n).contDiff.comp (contDiff_snd.comp e.symm.contDiff))
  have hfs (n : ℕ) : tsupport (f n) ⊆ K := by
    refine closure_minimal (fun z hz ↦ ?_) K.isCompact.isClosed
    change χ (e.symm z).1 * ψ.φ n (e.symm z).2 ≠ 0 at hz
    exact ⟨e.symm z, ⟨subset_tsupport χ (left_ne_zero_of_mul hz),
      ψ.support n (subset_tsupport (ψ.φ n) (right_ne_zero_of_mul hz))⟩, e.apply_symm_apply z⟩
  let Φ (n : ℕ) : 𝓓(Ω, ℂ) :=
    ⟨f n, hf n, K.isCompact.of_isClosed_subset (isClosed_tsupport _) (hfs n), (hfs n).trans hK⟩
  have hunif (m : ℕ) : ∃ C : ℝ, 0 ≤ C ∧ ∀ n j, j ≤ m → ∀ z,
      ‖iteratedFDeriv ℝ j (Φ n : E → ℂ) z‖ ≤ C := by
    obtain ⟨D, hD, hd⟩ := ψ.bounded m
    exact uniform_product e χ ψ.φ m (fun j hj ↦ ⟨D, hD, fun n ↦ hd n j hj⟩)
  refine ⟨χ, fun n ↦ ψ.φ n, ⟨K, hK, Φ, hfs, ?_, hunif⟩, C, hC, hdecay,
    fun y hy ↦ ⟨θ, hrect (show (y, θ) ∈ U ×ˢ J from ⟨hsχ hy, mem_of_mem_nhds hJ⟩)⟩, ?_⟩
  · have hχ' := (hW.eventually_mem hxW).mono fun _ hx ↦ hχ hx
    filter_upwards [(e.symm.continuous.fst.tendsto p).eventually hχ',
      (e.symm.continuous.snd.tendsto p).eventually ψ.plateau] with z hz hz'
    intro n
    change f n z = 1
    simp [f, hz, hz' n]
  · intro n y t
    change f n (e (y, t)) = _
    simp [f]

private theorem closed_cone_bound (hu : HasPositiveAngularExpansion u e a)
    {χ : 𝓓((⊤ : Opens B), ℂ)} (hχ : ∀ x ∈ tsupport χ, ∃ t : ℝ, e (x, t) ∈ Ω)
    {ψ : ℕ → ℝ → ℂ} {Φ : ℕ → 𝓓(Ω, ℂ)}
    (hΦ : ∀ n x t, Φ n (e (x, t)) = χ x * ψ n t)
    {C δ : ℝ} (hC : 0 < C) (hδ : 0 < δ)
    (hψ : ∀ n, 1 ≤ n → ∀ t, (1 + |t|) ^ (n + 2) * ‖angularFourier (ψ n) t‖ ≤ C * (C*n)^n) :
    ∃ F : ℝ, 0 < F ∧ ∀ n : ℕ, 1 ≤ n → ∀ ξ : E, ⟪ξ, e (0, 1)⟫ ≤ -δ * ‖ξ‖ →
      ‖cutoffFourier u (Φ n) ξ‖ ≤ F * (F*n)^n / (1+‖ξ‖)^n := by
  obtain ⟨A, hA, hbase⟩ := bounded_baseTransform hu χ hχ
  let c := min 1 δ
  have hc : 0 < c := lt_min one_pos hδ
  let Z := ∑' k : ℕ, 1 / ((k : ℝ) + 1) ^ 2
  let F := max (A * C * Z) (C / c)
  have hF : 0 < F := (div_pos hC hc).trans_le (le_max_right _ _)
  refine ⟨F, hF, fun n hn ξ hξ ↦ ?_⟩
  rw [le_div_iff₀ (by positivity), mul_comm]
  have hξ' : ⟪e (0, 1), ξ⟫ ≤ -c * ‖ξ‖ := by
    rw [real_inner_comm] at hξ
    exact hξ.trans (by
      rw [neg_mul, neg_mul, neg_le_neg_iff]
      exact mul_le_mul_of_nonneg_right (min_le_right _ _) (norm_nonneg _))
  have hsum := separated_sum hu (hΦ n) ξ
  calc
    _ ≤ A * (C * (C*n)^n) / c^n * Z := by
      refine norm_sum_positive_modes hc (min_le_left _ _) (norm_nonneg ξ) hξ' hsum fun k ↦ ?_
      rw [norm_mul, mul_left_comm]
      exact mul_le_mul (hbase k ξ) (hψ n hn _) (by positivity) hA
    _ = A * C * Z * (C / c * n)^n := by rw [mul_pow (C / c), div_pow, mul_pow C]; ring
    _ ≤ _ := by
      exact mul_le_mul (le_max_left _ _)
        (pow_le_pow_left₀ (by positivity)
          (mul_le_mul_of_nonneg_right (le_max_right _ _) (Nat.cast_nonneg _)) _)
        (by positivity) hF.le

private theorem euclidean_negative_cone [FiniteDimensional ℝ E]
    (hu : HasPositiveAngularExpansion u e a) {p : E} (hp : p ∈ Ω) :
    ∀ ξ : E, ⟪ξ,e (0,1)⟫ < 0 → (p, ξ) ∉ analyticWaveFront u := by
  obtain ⟨χ, ψ, Φ, C, hC, hψ, hχ, hΦ⟩ := product_tests (e := e) hp
  intro ξ hξ hwf
  let τ := innerSL ℝ (e (0, 1))
  have hneg : τ ξ < 0 := by simpa [τ, real_inner_comm] using hξ
  obtain ⟨δ, hδ, _, Γ, hΓ, hξΓ, hcone, hnegative⟩ := exists_negative_cone hneg
  obtain ⟨A, hA, hdecay⟩ := closed_cone_bound hu hχ hΦ hC hδ hψ
  apply hwf.2.2
  refine HasAnalyticCutoffs.isAnalyticDirection
    ⟨Φ, Γ, hΓ, hξΓ, hcone, A, hA, fun n hn w hw ↦ ?_⟩ hp
  rw [mul_comm]
  exact (le_div_iff₀ (by positivity)).mp
    (hdecay n hn w (by simpa [τ, real_inner_comm] using hnegative w hw))

end Fourier

open StrictPositive

section SurfaceChart

open Bundle Module TauCeti
open Grassmannian.Surface
open scoped Manifold TauCeti.MetricCInfty Grassmannian.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real
open Grassmannian.Surface Grassmannian.Microlocal
open scoped Distributions RealInnerProductSpace
variable [IsManifold 𝓘(ℝ,B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2)) (ha : g.IsAnalytic)
local notation "S" => UnitSphere g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "RA" => IsContMDiffRiemannianBundle 𝓘(ℝ,B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

variable [MeasurableSpace B] [BorelSpace B]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [MeasurableSpace B] [BorelSpace B] in
private theorem angular_source_test
    [R] [RA] (c : AngularFrame o ω) (φ : 𝓓((⟨c.target L, c.open_target L⟩ : Opens E), ℂ)) :
    SmoothTest o (c.source.indicator (φ ∘ c.chart L)) ∧
      tsupport (c.source.indicator (φ ∘ c.chart L)) ⊆ c.source := by
  let η := c.chart L
  let K := η.symm '' tsupport φ
  have hK : IsCompact K :=
    φ.hasCompactSupport.isCompact.image_of_continuousOn (η.continuousOn_symm.mono φ.tsupport_subset)
  have hKs : K ⊆ c.source :=
    image_subset_iff.mpr fun _ hz ↦ η.map_target (φ.tsupport_subset hz)
  let f := c.source.indicator (φ ∘ η)
  have hs : tsupport f ⊆ K := by
    refine closure_minimal ?_ hK.isClosed
    intro x hx
    have hxs : x ∈ c.source := by
      by_contra hn
      exact hx (indicator_of_notMem hn _)
    exact ⟨η x, subset_tsupport φ (by simpa [f, hxs, Function.comp_def] using hx), η.left_inv hxs⟩
  exact ⟨smoothTest_indicator_chart o c φ, hs.trans hKs⟩

omit [Fact (finrank ℝ B = 2)] [T2Space M] [ConnectedSpace M] in
private theorem analytic_area_chart (ha : g.IsAnalytic) :
    ∀ x : M, ∃ ρ : B → ℝ, AnalyticOnNhd ℝ ρ (chartAt B x).target ∧
      (∀ y ∈ (chartAt B x).target, 0 < ρ y) ∧
      ∀ F : M → ℂ, Continuous F → HasCompactSupport F →
        tsupport F ⊆ (chartAt B x).source →
        (∫ y, F y ∂(area g).toMeasure) =
          ∫ y in (chartAt B x).target, ρ y • F ((chartAt B x).symm y) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  intro x
  let e := chartAt B x
  have he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, B) ω M := IsManifold.chart_mem_maximalAtlas x
  have hd := contMDiffOn_symm_of_mem_maximalAtlas he
  have hinj (y : B) (hy : y ∈ e.target) :
      Function.Injective (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) e.symm y) := by
    obtain ⟨A, hA⟩ :=
      (e.isLocalDiffeomorphAt_symm_of_mem_maximalAtlas he hy).isInvertible_mfderiv (by simp)
    rw [← hA]
    exact A.injective
  let b := Module.finBasis ℝ B
  -- The basis Haar measure and the fixed coordinate volume differ by this constant.
  let d := b.addHaar.addHaarScalarFactor volume
  let ρ : B → ℝ := fun y ↦ d * riemannianJacobian (I := 𝓘(ℝ, B)) b e.symm y
  have hr : ContDiffOn ℝ ω ρ e.target :=
    contDiffOn_const.mul (contDiffOn_riemannianJacobian b hd (by simp) e.open_target hinj)
  refine ⟨ρ, fun y hy ↦ (hr.contDiffAt (e.open_target.mem_nhds hy)).analyticAt,
    fun y hy ↦ mul_pos
      (NNReal.coe_pos.2 (Measure.addHaarScalarFactor_pos_of_isAddHaarMeasure _ _))
      (riemannianJacobian_pos b (hinj y hy)), ?_⟩
  intro F _ _ hs
  have := g.continuous_metric
  change (∫ y, F y ∂riemannianVolume 𝓘(ℝ, B) M) = _
  rw [← setIntegral_eq_integral_of_forall_compl_eq_zero
      (fun y hy ↦ image_eq_zero_of_notMem_tsupport (fun h ↦ hy (hs h))),
    ← e.symm_image_target_eq_source,
    b.setIntegral_riemannianVolume_image_of_injOn rfl e.open_target.measurableSet e.symm.injOn
      (fun y hy ↦ (hd.contMDiffAt (e.open_target.mem_nhds hy)).mdifferentiableAt (by simp)),
    Measure.isAddLeftInvariant_eq_smul b.addHaar volume]
  simp [integral_smul_nnreal_measure, NNReal.smul_def, Complex.real_smul, ← integral_const_mul,
    mul_assoc, ρ, e, d]

/-- One analytic coordinate density supplies the chart laws for both the
angular expansion and the reconstruction of a Liouville representative. -/
theorem angular_chart_density (he : MeasurePreserving L volume volume) :
    let : R := ⟨g.toRiemannianMetric⟩
    let : RA := ha.bundle
    ∀ c : AngularFrame o ω, ∃ ρ : B → ℝ,
      AnalyticOnNhd ℝ ρ (chartAt B c.center).target ∧
      (∀ x ∈ (chartAt B c.center).target, 0 < ρ x) ∧
      (((area g).toMeasure).restrict (chartAt B c.center).source).map (chartAt B c.center) =
        (volume.restrict (chartAt B c.center).target).withDensity (fun x ↦ ENNReal.ofReal (ρ x)) ∧
      (((liouville g).toMeasure).restrict c.source).map (c.chart L) =
        (volume.restrict (c.target L)).withDensity
          (fun z ↦ ENNReal.ofReal (((area g).toMeasure.real univ)⁻¹ *
            (ρ (baseCoord L z) * (2 * π)⁻¹))) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let : MeasurableSpace (Grassmannian.UnitTangent 𝓘(ℝ,B) M) := g.sphereMeasurable
  let : BorelSpace (Grassmannian.UnitTangent 𝓘(ℝ,B) M) := g.sphereBorel
  dsimp only
  intro c
  let : Nonempty M := ⟨c.center⟩
  have := g.continuous_metric
  obtain ⟨ρ, han, hp, hi⟩ := analytic_area_chart g ha c.center
  have hr : ContDiffOn ℝ ∞ ρ (chartAt B c.center).target := han.contDiffOn_of_completeSpace
  let A := (g.area : Measure M).real univ
  have hA : 0 < A := by
    have := g.area_open_pos
    exact ENNReal.toReal_pos (isOpen_univ.measure_ne_zero _ univ_nonempty) (measure_ne_top _ _)
  let D (z : E) := A⁻¹ * (ρ (baseCoord L z) * (2 * π)⁻¹)
  have hd : ContDiffOn ℝ ∞ D (c.target L) := contDiffOn_const.mul
    ((hr.comp (baseCoord L).contDiff.contDiffOn
      (show MapsTo (baseCoord L) (c.target L) (chartAt B c.center).target from
        fun _ hz ↦ hz.1)).mul contDiffOn_const)
  have hpD (z : E) (hz : z ∈ c.target L) : 0 < D z := by
    have := hp _ hz.1
    unfold D
    positivity
  refine ⟨ρ, han, hp, ?_, ?_⟩
  · exact TauCeti.map_restrict_source_eq_withDensity_of_forall_integral_eq hr.continuousOn
      (fun x hx ↦ (hp x hx).le) hi
  apply TauCeti.map_restrict_source_eq_withDensity_of_forall_integral_eq
    (e := c.chart L) hd.continuousOn (fun z hz ↦ (hpD z hz).le)
  intro F hf hk hs
  let H (x : M) := ∫ z, F z ∂(g.angular x : Measure g.Sphere)
  have hH : tsupport H ⊆ c.U := by
    intro x hx
    obtain ⟨z,hz,rfl⟩ := Grassmannian.SmoothMetric.tsupport_angular_integral g F hx
    exact (hs hz).1
  rw [Grassmannian.SmoothMetric.liouville_complex_integral g hf,
    hi H (Grassmannian.SmoothMetric.continuous_angular_integral g hf)
    (HasCompactSupport.of_compactSpace _) (hH.trans c.sub)]
  rw [setIntegral_eq_of_subset_of_forall_sdiff_eq_zero
    (chartAt B c.center).open_target.measurableSet (show c.baseDomain ⊆ _ from inter_subset_left)]
  · have hr' : ContinuousOn ρ c.baseDomain := hr.continuousOn.mono inter_subset_left
    have hb := c.branch_integral L he hf hk hs hr'
    erw [hb]
    rw [← integral_smul]
    apply setIntegral_congr_fun (c.open_target L).measurableSet
    intro w _
    simp only [D, A, Complex.ofReal_mul, Complex.real_smul, mul_assoc]
  · rintro x ⟨hx, hn⟩
    rw [image_eq_zero_of_notMem_tsupport (fun h ↦ hn ⟨hx, hH h⟩), smul_zero]

private theorem ae_comp_openChart_symm
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [MeasurableSpace X] [BorelSpace X] [MeasurableSpace Y] [BorelSpace Y]
    {μ : Measure X} (e : OpenPartialHomeomorph X Y) {P : X → Prop}
    (h : ∀ᵐ x ∂μ.restrict e.source, P x) :
    ∀ᵐ y ∂(μ.restrict e.source).map e, P (e.symm y) := by
  have ht := e.open_source.measurableSet
  rw [e.map_restrict_source_eq_map_comap,
    e.isOpenEmbedding_restrict.measurableEmbedding.ae_map_iff]
  rw [← map_comap_subtypeVal ht, (MeasurableEmbedding.subtypeVal ht).ae_map_iff] at h
  filter_upwards [h] with x hx
  simpa only [Set.domRestrict_apply, e.left_inv x.property] using hx

omit [Fact (finrank ℝ B = 2)] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M] in
private theorem local_modes_in_base
    [R] [RA] (c : AngularFrame o ω) (a : ℕ → M → ℂ) (hm : ∀ k, Measurable (a k))
    (hb : ∀ K : Set M, K ⊆ c.U → IsCompact K → ∃ C : ℝ,
      ∀ᵐ x ∂(area g).toMeasure, x ∈ K → ∀ k, ‖a k x‖ ≤ C)
    {ρ : B → ℝ}
    (hr : ContDiffOn ℝ ∞ ρ (chartAt B c.center).target)
    (hp : ∀ x ∈ (chartAt B c.center).target, 0 < ρ x)
    (hmap : (((area g).toMeasure).restrict (chartAt B c.center).source).map (chartAt B c.center) =
      (volume.restrict (chartAt B c.center).target).withDensity (fun x ↦ ENNReal.ofReal (ρ x))) :
    ∀ d : B → ℝ, ContinuousOn d c.baseDomain →
    LocallyBoundedModes c.baseDomain
      (fun k x ↦ (d x : ℂ) * a k ((chartAt B c.center).symm x)) := by
  intro d hd
  let e := chartAt B c.center
  have hρ : ContinuousOn ρ e.target := hr.continuousOn
  have hD : c.baseDomain ⊆ e.target := inter_subset_left
  constructor
  · intro k
    have ham := e.aestronglyMeasurable_comp_symm_restrict_target hmap
      (hρ.aemeasurable e.open_target.measurableSet) hp
      ((hm k).aestronglyMeasurable :
        AEStronglyMeasurable (a k) ((area g).toMeasure.restrict e.source))
    exact (hd.ofReal.aestronglyMeasurable c.isOpen_baseDomain.measurableSet).mul
      (ham.mono_measure (Measure.restrict_mono hD le_rfl))
  · intro K hK hKD
    have hKt := hKD.trans hD
    have hKs : e.symm '' K ⊆ c.U := by
      rintro _ ⟨x, hx, rfl⟩
      exact (hKD hx).2
    obtain ⟨A, hA⟩ := hb _ hKs (hK.image_of_continuousOn (e.continuousOn_symm.mono hKt))
    obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn (hd.mono hKD)
    have ha' := ae_comp_openChart_symm e (ae_restrict_of_ae hA)
    rw [hmap,
      ae_withDensity_iff' (hρ.aemeasurable e.open_target.measurableSet).ennreal_ofReal] at ha'
    have hbound : ∀ᵐ x ∂(volume.restrict K), ‖d x‖ ≤ max 0 M ∧
        ∀ k, ‖a k (e.symm x)‖ ≤ max 0 A := by
      filter_upwards [ae_restrict_of_ae_restrict_of_subset hKt ha',
        ae_restrict_mem hK.measurableSet] with x hx hxK
      exact ⟨(hM x hxK).trans (le_max_right _ _),
        fun k ↦ (hx (ENNReal.ofReal_pos.mpr (hp x (hKt hxK))).ne'
          (mem_image_of_mem _ hxK) k).trans (le_max_right _ _)⟩
    refine ⟨max 0 M * max 0 A, by positivity, fun k ↦ ?_⟩
    filter_upwards [hbound] with x hx
    change ‖(d x : ℂ) * a k (e.symm x)‖ ≤ _
    rw [norm_mul, Complex.norm_real]
    exact mul_le_mul hx.1 (hx.2 k) (norm_nonneg _) (le_max_left _ _)

/-- Absorb the reciprocal frame density into the base coefficients.
The scalar transport distribution then has the same one-sided frequencies. -/
private theorem angular_expansion_in_chart
    (u : (S → ℂ) → ℂ) (he : MeasurePreserving L volume volume) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ (hu : IsDistribution o u) (c : AngularFrame o ω) (a : ℕ → M → ℂ),
      (∀ k, Measurable (a k)) →
      (∀ K : Set M, K ⊆ c.U → IsCompact K → ∃ C : ℝ,
        ∀ᵐ x ∂(area g).toMeasure, x ∈ K → ∀ k, ‖a k x‖ ≤ C) →
      (∀ f : S → ℂ, SmoothTest o f → tsupport f ⊆ c.source →
        Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n, ∫ z : S,
          a k (baseProjection g z) *
              Complex.exp (Complex.I * ((k + 1 : ℝ) * angleCoord L (c.chart L z))) *
            f z ∂(liouville g).toMeasure) atTop (𝓝 (u f))) →
      ∃ b : ℕ → B → ℂ, HasPositiveAngularExpansion (scalarDist o u hu c) L b := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  intro hu c a hm hb hsum
  obtain ⟨ρ, han, hp, hmap, hmap'⟩ := angular_chart_density g o ha he c
  have hr : ContDiffOn ℝ ∞ ρ (chartAt B c.center).target := han.contDiffOn_of_completeSpace
  let d (x : B) := ((area g).toMeasure.real univ)⁻¹ * (ρ x * (2 * π)⁻¹)
  let q (x : B) := |frameDet o c x|
  have hq : ContinuousOn q c.baseDomain := by
    intro x hx
    have hxc : L (x, c.δ) ∈ c.target L := by
      simp only [AngularFrame.target, Set.mem_ofPred_eq, baseCoord_apply, angleCoord_apply,
        sub_self]
      exact ⟨hx.1, hx.2, by constructor <;> linarith [Real.pi_pos]⟩
    have hx' := analyticAt_frameDet o c hxc
    rw [baseCoord_apply] at hx'
    exact hx'.continuousAt.abs.continuousWithinAt
  let b (k : ℕ) (x : B) := (↑(d x * q x) : ℂ) * a k ((chartAt B c.center).symm x)
  let η := c.chart L
  have hD : MapsTo (baseCoord L) (c.target L) c.baseDomain := fun _ hz ↦ c.base_mem L hz
  have hb' : LocallyBoundedModes c.baseDomain b :=
    local_modes_in_base g o c a hm hb hr hp hmap (fun x ↦ d x * q x)
      ((continuousOn_const.mul ((hr.continuousOn.mono inter_subset_left).mul continuousOn_const)).mul hq)
  refine ⟨_, hb'.expansion he c.isOpen_baseDomain hD fun φ ↦
    (hb'.hasSum_iff_partialSums he hD φ _).2 ?_⟩
  let ψ := TestFunction.smulLeftCLMOfContDiffOn
    (show ContDiffOn ℝ ∞ (fun w ↦ (frameDensity o c w)⁻¹) (c.domain L) from
      (analyticOnNhd_inv_frameDensity o c).contDiffOn_of_completeSpace (n := ∞)) φ
  let f := c.source.indicator (ψ ∘ η)
  obtain ⟨hf, hfs⟩ := angular_source_test o c ψ
  rw [scalarDist, Distribution.complexPairing_smulLeftCLMOfContDiffOn, chartDist_lawOn]
  refine (hsum f hf hfs).congr' (Eventually.of_forall fun n ↦ ?_)
  apply Finset.sum_congr rfl
  intro k _
  let G (z : S) := a k (baseProjection g z) * mode k (angleCoord L (η z)) * f z
  have hG0 (z : S) (hz : z ∉ η.source) : G z = 0 := by simp [G, f, show z ∉ c.source from hz]
  have hdc : ContinuousOn (d ∘ baseCoord L) η.target :=
    ((continuousOn_const.mul (hr.continuousOn.mul continuousOn_const)).comp
      (baseCoord L).continuous.continuousOn (fun _ hz ↦ hz.1))
  have hd0 (z : E) (hz : z ∈ η.target) : 0 ≤ d (baseCoord L z) := by
    have := hp _ hz.1
    dsimp only [d]
    positivity
  have hmG : AEStronglyMeasurable G ((liouville g).toMeasure.restrict η.source) := by
    have hm₁ : Measurable (fun z : S ↦ a k (baseProjection g z)) :=
      (hm k).comp (Grassmannian.SmoothMetric.base g).continuous.measurable
    have hm₂ : ContinuousOn (fun z : S ↦ mode k (angleCoord L (η z))) η.source :=
      ((show Continuous (fun t ↦ mode k t) by unfold mode; fun_prop).comp
        (angleCoord L).continuous).comp_continuousOn η.continuousOn
    exact hm₁.aestronglyMeasurable.mul (hm₂.aestronglyMeasurable η.open_source.measurableSet)
      |>.mul hf.continuous.aestronglyMeasurable
  have hG_read := (η.aestronglyMeasurable_comp_symm_map_iff.2 hmG).mono_ac
    (show (volume.restrict η.target : Measure E) ≪
        ((liouville g).toMeasure.restrict η.source).map η from by
      change (volume.restrict (c.target L) : Measure E) ≪ _
      rw [show ((liouville g).toMeasure.restrict η.source).map η =
        (volume.restrict η.target).withDensity
          (fun z ↦ ENNReal.ofReal (d (baseCoord L z))) from hmap']
      refine withDensity_absolutelyContinuous'
        (hdc.aemeasurable η.open_target.measurableSet).ennreal_ofReal ?_
      filter_upwards [ae_restrict_mem η.open_target.measurableSet] with z hz
      have := hp _ hz.1
      have : 0 < (area g).toMeasure.real univ := by
        let : Nonempty M := ⟨c.center⟩
        have := g.area_open_pos
        exact ENNReal.toReal_pos (isOpen_univ.measure_ne_zero _ univ_nonempty) (measure_ne_top _ _)
      exact (ENNReal.ofReal_pos.2 (by positivity)).ne')
  simp only [Complex.ofReal_add, Complex.ofReal_natCast, Complex.ofReal_one, ← mul_assoc]
  change (∫ z, G z ∂(liouville g).toMeasure) = ∫ z, angularTerm L b k z * φ z
  rw [← setIntegral_eq_integral_of_forall_compl_eq_zero hG0,
    η.setIntegral_source_eq_setIntegral_target_smul hmap'
      (hdc.aemeasurable η.open_target.measurableSet) hd0 hG_read,
    ← setIntegral_eq_integral_of_forall_compl_eq_zero
      (fun z hz ↦ mul_eq_zero_of_right _ (image_eq_zero_of_notMem_tsupport
        (fun h ↦ hz (φ.tsupport_subset h))))]
  apply setIntegral_congr_fun η.open_target.measurableSet
  intro z hz
  have hz' : η.symm z ∈ c.source := η.map_target hz
  have hpz : baseProjection g (η.symm z) = (chartAt B c.center).symm (baseCoord L z) := by
    change (η.symm z).val.proj = _
    rw [c.chart_symm_val L hz]
    rfl
  simp only [G, f, indicator_of_mem hz', Function.comp_apply, η.right_inv hz, hpz,
    angularTerm, b, d, q, ψ, TestFunction.smulLeftCLMOfContDiffOn_apply, frameDensity, inv_inv,
    Complex.real_smul, Complex.ofReal_mul]
  ring

end SurfaceChart

section VerticalCone

open Bundle Module
open Grassmannian.Surface
open scoped Manifold TauCeti.MetricCInfty Grassmannian.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real
open Grassmannian.Surface Grassmannian.Microlocal
open scoped Distributions RealInnerProductSpace
variable [IsManifold 𝓘(ℝ,B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2)) (ha : g.IsAnalytic)
local notation "S" => UnitSphere g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "RA" => IsContMDiffRiemannianBundle 𝓘(ℝ,B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "D" => (S → ℂ) → ℂ

/-- The scalar chart distribution has no negative angular wavefront covectors. -/
theorem cone (u : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    let Expansion := fun (u : D) (bound : Option ℝ) ↦
      (verticalModes g o u).1 ∧ WeakFirstIntegral o u ∧
      ∀ c : AngularFrame o ω, ∃ a : ℕ → M → ℂ, (∀ n : ℕ, Measurable (a n)) ∧
        (∀ K : Set M, K ⊆ c.U → IsCompact K → ∃ C : ℝ, (∀ b : ℝ, bound = some b → C ≤ b) ∧
          ∀ᵐ x ∂(area g).toMeasure, x ∈ K → ∀ n : ℕ, ‖a n x‖ ≤ C) ∧
        ∀ f : S → ℂ, SmoothTest o f → tsupport f ⊆ c.source →
          Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n, ∫ z : S,
            a k (baseProjection g z) *
              Complex.exp (Complex.I * ((k + 1 : ℝ) * angleCoord L (c.chart L z))) *
              f z ∂(liouville g).toMeasure) atTop (𝓝 (u f))
    ∀ h : Expansion u none, ∀ (c : AngularFrame o ω) (p : E), p ∈ c.domain L →
      ∀ ξ : E, ⟪ξ,L (0,1)⟫ < 0 → (p, ξ) ∉ analyticWaveFront (scalarDist o u h.1 c) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  dsimp only
  intro h c p hp
  obtain ⟨a, hm, hb, hsum⟩ := h.2.2 c
  let : MeasurableSpace B := borel B
  let : BorelSpace B := ⟨rfl⟩
  have he : MeasurePreserving L volume volume := WithLp.volume_preserving_toLp _ _
  have hb' (K : Set M) (hK : K ⊆ c.U) (hc : IsCompact K) :
      ∃ C : ℝ, ∀ᵐ x ∂(area g).toMeasure, x ∈ K → ∀ k : ℕ, ‖a k x‖ ≤ C := by
    obtain ⟨C, _, hC⟩ := hb K hK hc
    exact ⟨C, hC⟩
  obtain ⟨b, hba⟩ := angular_expansion_in_chart g o ha u he h.1 c a hm hb' hsum
  exact euclidean_negative_cone hba hp

end VerticalCone

end Grassmannian.Surfaces
