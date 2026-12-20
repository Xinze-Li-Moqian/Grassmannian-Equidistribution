module

public import Grassmannian.Analysis.Microlocal.PositiveWaveFront
public import Grassmannian.Analysis.Fourier.OneSidedTests
import all Grassmannian.Analysis.Fourier.Szego
import all Grassmannian.Analysis.Microlocal.SmoothVertical
import Grassmannian.Analysis.Fourier.Expansion
import TauCeti.Analysis.Distribution.WaveFrontSet.Localization
import Mathlib.Analysis.PSeries

/-!
# Wave front directions for arbitrary one-sided distributions

On a fixed test, all angular modes are bounded by the sum of their absolute
values. Uniform boundedness on a compact chart support therefore gives a
common polynomial growth exponent for the localized transforms of all modes.
Angular differentiation of the cutoff preserves that support. It compensates
for the polynomial loss before we sum over the nonnegative modes.
-/

@[expose] public noncomputable section

open Bundle Real Set Filter TopologicalSpace Module TestFunction Distribution LineDeriv MeasureTheory
open scoped Distributions RealInnerProductSpace ContDiff Manifold Topology

namespace Grassmannian.Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}

local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "V" => L (0,1)
local notation "S" => UnitTangent 𝓘(ℝ, B) M

variable {u : (UnitTangent 𝓘(ℝ, B) M → ℂ) → ℂ}

/-- Each transposed angular projection defines a distribution. -/
theorem IsDistribution.project_mode (hu : IsDistribution o u) (k : ℤ) :
    IsDistribution o (fun f ↦ u (dualMode o k f)) := by
  refine ⟨fun f g hf hg ↦ ?_, fun a f hf ↦ ?_, fun ψ hψ ↦ ?_⟩
  · have he : dualMode o k (fun z ↦ f z + g z) =
        fun z ↦ dualMode o k f z + dualMode o k g z := by
      funext z
      simpa using dualMode_sub_const_mul hf hg (-1) k z
    dsimp only
    rw [he, hu.1 _ _ (smooth_dualMode hf _) (smooth_dualMode hg _)]
  · dsimp only
    rw [Surfaces.projection_mul a k f, hu.2.1 _ _ (smooth_dualMode hf _)]
  · exact hu.2.2 _ (Surfaces.projection_testNull hψ (fun _ ↦ k)
      (fun n ↦ smooth_dualMode (hψ.1 n) k))

variable [T2Space M]

private theorem mode_derivative (hu : IsDistribution o u)
    (c : AngularFrame o ∞) (φ : 𝓓(c.smoothDomain L, ℂ)) (η : E) (k : ℤ) :
    |(k : ℝ) - 2 * π * ⟪V, η⟫| * ‖u (dualMode o k (c.waveTest φ η))‖ =
      ‖u (dualMode o k (c.waveTest (∂_{V} φ) η))‖ := by
  have hder : verticalDerivative o (c.waveTest φ η) = fun y ↦
      c.waveTest (∂_{V} φ) η y - (2 * π * Complex.I * ⟪V, η⟫ : ℂ) * c.waveTest φ η y := by
    unfold AngularFrame.waveTest
    rw [verticalDerivative_indicator_chart, lineDerivOp_bilinLeftCLM_fourierAtom]
    funext y
    by_cases hy : y ∈ c.source <;> simp [hy]
  have he : dualMode o k (c.waveTest (∂_{V} φ) η) =
      fun z ↦ (((k : ℝ) - 2 * π * ⟪V, η⟫ : ℝ) : ℂ) * (-Complex.I) *
        dualMode o k (c.waveTest φ η) z := by
    funext z
    have h := dualMode_verticalDerivative (c.smoothTest_waveTest φ η) k z
    rw [hder, dualMode_sub_const_mul (c.smoothTest_waveTest _ η) (c.smoothTest_waveTest _ η)] at h
    push_cast
    linear_combination h
  rw [he, hu.2.1 _ _ (smooth_dualMode (c.smoothTest_waveTest φ η) k), norm_mul, norm_mul,
    norm_neg, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs]

variable [CompactSpace M]

/-- The order is fixed before differentiating the cutoff. In particular it
is independent of the number of integrations by parts. -/
private theorem uniform_order (hu : IsDistribution o u) (c : AngularFrame o ∞)
    {K : Compacts E} (hK : (K : Set E) ⊆ c.smoothDomain L) :
    ∃ d : ℕ, ∀ φ : 𝓓(c.smoothDomain L, ℂ), tsupport φ ⊆ K →
      ∃ C : ℝ, 0 ≤ C ∧ ∀ k : ℤ, ∀ η : E,
        ‖u (dualMode o k (c.waveTest φ η))‖ ≤ C * (1 + ‖η‖) ^ d := by
  let T (k : ℤ) := chartDist o (fun f ↦ u (dualMode o k f)) (hu.project_mode k) c
  have hb : ∀ ψ : 𝓓(c.smoothDomain L, ℝ),
      BddAbove ((fun v : 𝓓'(c.smoothDomain L, ℂ) ↦ ‖v ψ‖) '' Set.range T) := by
    intro ψ
    let f := c.source.indicator (fun z ↦ (ψ (c.chart L z) : ℂ))
    have hf : SmoothTest o f := by
      convert smoothTest_indicator_chart o c (TestFunction.postcompCLM (𝕜 := ℝ)
        Complex.ofRealCLM ψ) using 1
      ext z
      by_cases hz : z ∈ c.source <;> simp [f,hz]
    refine ⟨∑' k : ℤ, ‖u (dualMode o k f)‖, ?_⟩
    rintro _ ⟨_,⟨k,rfl⟩,rfl⟩
    exact (hasSum_dualMode hu hf).summable.norm.le_tsum k (fun _ _ ↦ norm_nonneg _)
  obtain ⟨d,C,hC,h⟩ := exists_forall_norm_localFourier_le_of_bddAbove hb hK
  refine ⟨d, fun φ hφ ↦ ?_⟩
  let ψ : 𝓓_{K}(E, ℂ) :=
    ContDiffMapSupportedIn.of_support_subset φ.contDiff ((subset_tsupport _).trans hφ)
  let b := ContDiffMapSupportedIn.supSeminorm ℂ E ℂ ⊤ K d ψ
  have hb' (i : ℕ) (hi : i ≤ d) (x : E) : ‖iteratedFDeriv ℝ i φ x‖ ≤ b := by
    have hh := ContDiffMapSupportedIn.norm_iteratedFDeriv_apply_le_seminorm_top ℂ
      (i := i) (f := ψ) (x := x)
    simp only [ψ] at hh
    exact hh.trans (Finset.le_sup (f := ContDiffMapSupportedIn.seminorm ℂ E ℂ ⊤ K)
      (Finset.mem_Iic.2 hi) ψ)
  refine ⟨C * b, mul_nonneg hC ((norm_nonneg _).trans (hb' 0 (Nat.zero_le _) 0)),
    fun k η ↦ ?_⟩
  have he : (T k).localFourier φ η = u (dualMode o k (c.waveTest φ η)) := by
    unfold T
    rw [localFourier_def, chartDist_lawOn]
    rfl
  rw [← he]
  exact h _ (mem_range_self k) φ hφ b hb' η

/-- Joint negative-cone decay. The loss of d powers is paid only once,
because all vertical derivatives remain on the same compact support. -/
private theorem negative_decay (hu : IsDistribution o u)
    (c : AngularFrame o ∞) (φ : 𝓓(c.smoothDomain L, ℂ)) {δ : ℝ} (hδ : 0 < δ) (N : ℕ) :
    ∃ C : ℝ, ∀ η : E, δ * ‖η‖ < -(2 * π) * ⟪V,η⟫ → ∀ k : ℕ,
      ((k : ℝ) + 1) ^ 2 * ((1 + ‖η‖) ^ N * ‖u (dualMode o k (c.waveTest φ η))‖) ≤ C := by
  let K : Compacts E := ⟨tsupport φ, φ.hasCompactSupport⟩
  obtain ⟨d,hd⟩ := uniform_order hu c (K := K) φ.tsupport_subset
  have hb (m : ℕ) (ψ : 𝓓(c.smoothDomain L, ℂ)) (hs : tsupport ψ ⊆ K) :
      ∃ C : ℝ, ∀ k : ℤ, ∀ η : E,
        (1 + |(k : ℝ) - 2 * π * ⟪V,η⟫|) ^ m * ‖u (dualMode o k (c.waveTest ψ η))‖ ≤
          C * (1 + ‖η‖) ^ d := by
    induction m generalizing ψ with
    | zero =>
      obtain ⟨C,_,h⟩ := hd ψ hs
      exact ⟨C, fun k η ↦ by simpa using h k η⟩
    | succ m ih =>
      obtain ⟨C,hC⟩ := ih ψ hs
      obtain ⟨D,hD⟩ := ih (∂_{V} ψ) ((tsupport_lineDerivOp_subset ψ _).trans hs)
      refine ⟨C + D, fun k η ↦ ?_⟩
      rw [pow_succ, mul_assoc, add_mul, one_mul, mode_derivative hu, mul_add, add_mul]
      exact add_le_add (hC k η) (hD k η)
  obtain ⟨C,hC⟩ := hb (N + d + 2) φ subset_rfl
  refine ⟨(1 + δ⁻¹) ^ (N+d) * C, fun η hη k ↦ ?_⟩
  have h := joint_bound (a := ‖u (dualMode o k (c.waveTest φ η))‖) (norm_nonneg _)
    (Nat.cast_nonneg k) (norm_nonneg η) hδ hη (N := N+d) (C := C * (1 + ‖η‖) ^ d)
    (by simpa only [Int.cast_natCast] using hC k η)
  apply le_of_mul_le_mul_right _ (show 0 < (1 + ‖η‖) ^ d by positivity)
  rw [pow_add] at h
  convert h using 1 <;> ring

/-- On a closed oriented surface the smooth wave front of a distribution
with no negative modes is contained in the closed positive vertical cone.
There is no assumption of a uniform bound for densities of the modes. -/
theorem IsDistribution.nonnegative_waveFront (hu : IsDistribution o u)
    (hn : ∀ k : ℤ, k < 0 → HasMode o u k (fun _ ↦ 0))
    (c : AngularFrame o ∞) {z ξ : E} (hw : (z,ξ) ∈ (chartDist o u hu c).waveFrontSet) :
    0 ≤ ⟪ξ,V⟫ := by
  refine waveFront_nonnegative_of_decay _ V (fun φ δ hδ N ↦ ?_) hw
  obtain ⟨C,hC⟩ := negative_decay hu c φ hδ N
  let w := fun n : ℕ ↦ (((n : ℝ) + 1) ^ 2)⁻¹
  have hs : Summable w := by
    simpa only [w, Nat.cast_add, Nat.cast_one] using
      (summable_nat_add_iff 1).mpr (Real.summable_nat_pow_inv.mpr (by decide : 1 < 2))
  refine ⟨(∑' n, w n) * C, fun η hη ↦ ?_⟩
  let f := c.waveTest φ η
  have hf := c.smoothTest_waveTest φ η
  have hh : HasSum (fun k : ℕ ↦ u (dualMode o k f)) (u f) := by
    simpa only [AddCircle.fourier_eval_zero, one_mul, neg_zero, turn_zero, Function.comp_def, f]
      using hu.hasSum_nonnegative_turn hn hf 0
  have he : (chartDist o u hu c).localFourier φ η = u f := by
    rw [localFourier_def, chartDist_lawOn]
    rfl
  let r := (1 + ‖η‖) ^ N
  have hr : 0 ≤ r := by unfold r; positivity
  rw [he]
  change r * ‖u f‖ ≤ _
  rw [← Real.norm_of_nonneg hr, ← Complex.norm_real, ← norm_mul]
  apply (hh.mul_left (r : ℂ)).norm_le_of_bounded (hs.hasSum.mul_right C)
  intro n
  rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hr]
  exact (le_inv_mul_iff₀ (by positivity : 0 < ((n : ℝ) + 1) ^ 2)).mpr (hC η hη n)

end Grassmannian.Surface
