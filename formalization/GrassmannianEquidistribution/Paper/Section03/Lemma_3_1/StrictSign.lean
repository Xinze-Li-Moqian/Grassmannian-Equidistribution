module

public import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.FiberIntegration
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-!
# The pointwise sign in `lem:support`

At points with zero angular displacement the bump vanishes. Elsewhere
the imaginary derivative of the boundary kernel is at most −1/2. The
constant comes from the probability normalization on each circle.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open UnitTangent Microlocal

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {z : UnitTangent 𝓘(ℝ, B) M}
  {f g : UnitTangent 𝓘(ℝ, B) M → ℂ}

variable [CompactSpace M] [T2Space M]
  [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]
  [SecondCountableTopology (UnitTangent 𝓘(ℝ, B) M)]
  {μ : Measure (UnitTangent 𝓘(ℝ, B) M)} [IsFiniteMeasure μ]
variable {m : Measure (UnitTangent 𝓘(ℝ, B) M)} [IsFiniteMeasure m]
  {U : Set (UnitTangent 𝓘(ℝ, B) M)}
variable {u S : (UnitTangent 𝓘(ℝ, B) M → ℂ) → ℂ}

omit [IsFiniteMeasure m] in
theorem vertical_test_bound (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    (ha : ∀ a, Continuous a → pairing μ (dualMode o 0 a) = pairing m a)
    {ψ : SM → ℝ} (hψ : Continuous ψ) (hn : ∀ y, 0 ≤ ψ y)
    (hgap : Disjoint (tsupport ψ) μ.support) :
    (∫ p : SM × Θ, angularHerglotzDerivative 1 1 p.2 *
      (ψ (turn o p.2 p.1) : ℂ) ∂μ.prod 𝕙).im ≤ -(1/2) * ∫ z, ψ z ∂m := by
  have := UnitTangent.compactSpace IB M
  let χ := fun x ↦ (ψ x : ℂ)
  have hc : Continuous χ := Complex.continuous_ofReal.comp hψ
  have hs : tsupport χ = tsupport ψ := by simp [tsupport, Function.support, χ]
  have hi := integrable_pole_derivative (μ := μ) o hc (hs.symm ▸ hgap)
  let η := fun p : SM × Θ ↦ ψ (turn o p.2 p.1)
  have hη : Continuous η := hψ.comp ((continuous_turn o).comp continuous_swap)
  have hm : ∫ z, ψ z ∂m = ∫ p, η p ∂μ.prod 𝕙 := by
    have h := (ha χ hc).symm.trans (pairing_average_eq_prod o hc)
    apply Complex.ofReal_injective
    rw [← integral_complex_ofReal, ← integral_complex_ofReal]
    exact h
  rw [hm, ← integral_const_mul]
  have he := integral_im hi
  rw [show (∫ p : SM × Θ, angularHerglotzDerivative 1 1 p.2 *
      (ψ (turn o p.2 p.1) : ℂ) ∂μ.prod 𝕙).im = _ from he.symm]
  have hi' : Integrable η (μ.prod 𝕙) :=
    hη.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  apply integral_mono_ae (Complex.imCLM.integrable_comp hi) (hi'.const_mul _)
  filter_upwards [ae_on_pole_carrier] with p hp
  change (angularHerglotzDerivative 1 1 p.2 * (η p : ℂ)).im ≤ -(1/2) * η p
  rw [Complex.mul_im, Complex.ofReal_im, mul_zero, zero_add, Complex.ofReal_re]
  by_cases ht : p.2 = 0
  · have he' : η p = 0 := by
      unfold η
      rw [ht, turn_zero]
      exact image_eq_zero_of_notMem_tsupport fun hh ↦ Set.disjoint_left.mp hgap hh hp.1
    simp [he']
  · exact mul_le_mul_of_nonneg_right (angularHerglotzDerivative_le ht) (hn _)

variable [Measure.IsOpenPosMeasure m]

theorem RepresentsOn.vertical_im_le (h : RepresentsOn o m u f U) (hU : IsOpen U)
    (ha : ∀ a, Continuous a → pairing μ (dualMode o 0 a) = pairing m a)
    (hs : ∀ f, SmoothTest o f → Tendsto (fun n : ℕ ↦
      ∑ k ∈ Finset.range n, 2 * pairing μ (dualMode o ((k : ℤ)+1) f)) atTop (𝓝 (u f)))
    (hz : z ∈ U) (hout : z ∉ μ.support) :
    (verticalDerivative o f z).im ≤ -(1 / 2) := by
  have := UnitTangent.compactSpace IB M
  have hc : ∀ y ∈ U, ContinuousAt (verticalDerivative o f) y :=
    fun _ hy ↦ (smoothAt_verticalDerivative
      ((hU.eventually_mem hy).mono fun y h' ↦ h.1 y h')).continuousAt
  apply le_neg_iff_add_nonpos_right.mpr
  refine le_zero_of_local_tests (q := fun y ↦ (verticalDerivative o f y).im + 1/2)
    (m := m) o (hU.inter μ.isClosed_support.isOpen_compl) ⟨hz,hout⟩
    (fun y hy ↦ (hc y hy.1).im.add continuousAt_const) ?_
  intro ψ hψ hsub hn
  let χ := fun x ↦ (ψ x : ℂ)
  have he : tsupport χ = tsupport ψ := by simp [tsupport, Function.support, χ]
  have hψc : Continuous ψ := by simpa using hψ.continuous.re
  have hg : Disjoint (tsupport ψ) μ.support :=
    Set.disjoint_left.mpr fun _ hy ↦ (hsub hy).2
  have hs' : tsupport χ ⊆ U := he.symm ▸ hsub.trans inter_subset_left
  have hI := h.vertical_identity hU ha hs hψ hs' (he.symm ▸ hg)
  have hB := vertical_test_bound (μ := μ) o ha hψc hn hg
  rw [← hI] at hB
  have hi := integrable_local_test (m := m) hc hψ hs'
  have hIm : ∫ y, (verticalDerivative o f y).im * ψ y ∂m =
      (functionPairing m (verticalDerivative o f) χ).im := by
    simpa only [functionPairing, RCLike.im_to_complex, Complex.mul_im, Complex.ofReal_im,
      mul_zero, zero_add, Complex.ofReal_re, χ] using integral_im hi
  have hj : Integrable (fun y ↦ (verticalDerivative o f y).im * ψ y) m := by
    have h' := Complex.imCLM.integrable_comp hi
    simpa only [Function.comp_def, Complex.imCLM_apply, Complex.mul_im, Complex.ofReal_im,
      mul_zero, zero_add, Complex.ofReal_re, χ] using h'
  have hψi : Integrable ψ m :=
    hψc.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  simp_rw [add_mul]
  rw [integral_add hj (hψi.const_mul _), integral_const_mul, hIm]
  dsimp only [χ] at *
  linarith

end GrassmannianEquidistribution.Surface
