module

public import Grassmannian.Paper.Preliminaries.PositiveModes
import Grassmannian.Analysis.Fourier.Expansion
import Grassmannian.Analysis.Fourier.AngularTests
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# A weak angular gap inequality

The unnormalized Fejér polynomial dominates half the difference of the
constant mode and the last cosine. Pair this finite inequality against
rotations of a nonnegative test, then pass to the limit using summability
for the vertical derivative. No conditional measures are needed.
-/

open MeasureTheory Filter Set Finset Bundle Module
open scoped ContDiff Manifold Topology ComplexConjugate Grassmannian.SmoothMetric

noncomputable section
namespace Grassmannian.Surfaces
open Surface

private theorem fejer_minorant (w : ℂ) (hw : ‖w‖ = 1) (n : ℕ) :
    1 - (w^(n+1)).re ≤ 2 * ((n+1 : ℝ) +
      2 * ∑ j ∈ range n, ((n:ℝ) - j) * (w^(j+1)).re) := by
  let s (m : ℕ) := ∑ j ∈ range m, w^j
  have hu (m : ℕ) : Complex.normSq (w^m) = 1 := by
    rw [← Complex.sq_norm, norm_pow, hw, one_pow, one_pow]
  have cross (m : ℕ) : w^m * conj (s m) = ∑ j ∈ range m, w^(j+1) := by
    induction m with
    | zero => simp [s]
    | succ m ih =>
      have hs : s (m+1) = 1 + w * s m := by
        unfold s
        rw [sum_range_succ', pow_zero, mul_sum, add_comm]
        simp only [pow_succ']
      rw [hs, map_add, map_one, map_mul, mul_add, mul_one, pow_succ, mul_assoc,
        ← mul_assoc w, Complex.mul_conj, show Complex.normSq w = 1 by rw [← Complex.sq_norm, hw, one_pow], Complex.ofReal_one, one_mul, ih,
        sum_range_succ, pow_succ, add_comm]
  have square (k : ℕ) : Complex.normSq (s (k+1)) =
      (k+1 : ℝ) + 2 * ∑ j ∈ range k, ((k:ℝ)-j) * (w^(j+1)).re := by
    induction k with
    | zero => simp [s]
    | succ k ih =>
      have hs : s (k+1+1) = w^(k+1) + s (k+1) := by unfold s; rw [sum_range_succ, add_comm]
      rw [hs, Complex.normSq_add, hu, ih, cross, Complex.re_sum, sum_range_succ,
        sum_range_succ]
      push_cast
      simp_rw [show ∀ j : ℕ, (k:ℝ)+1-j = ((k:ℝ)-j)+1 from fun _ ↦ by ring,
        add_mul, one_mul, sum_add_distrib]
      ring
  have h : ‖w^(n+1) - 1‖ ≤ ‖s (n+1)‖ * 2 := by
    rw [← geom_sum_mul, norm_mul]
    exact mul_le_mul_of_nonneg_left ((norm_sub_le _ _).trans (by simp [hw]; norm_num))
      (norm_nonneg _)
  have h2 := pow_le_pow_left₀ (norm_nonneg _) h 2
  rw [Complex.sq_norm, Complex.normSq_sub, hu, Complex.normSq_one, map_one,
    mul_one, mul_pow, Complex.sq_norm, square] at h2
  linarith

/-- The triangular sums have a limit when the total mass at angle zero
vanishes and the first moment of the Fourier coefficients is summable. -/
private theorem fejer_limit (m : ℝ) (a : ℕ → ℝ) (ha : Summable a)
    (hb : Summable (fun j : ℕ ↦ ((j:ℝ)+1) * a j))
    (h0 : m + 2 * ∑' j, a j = 0)
    (h : ∀ n : ℕ, m - a n ≤ 2 * (((n:ℝ)+1)*m +
      2 * ∑ j ∈ range n, ((n:ℝ)-j) * a j)) :
    m ≤ 2 * (-2 * ∑' j : ℕ, ((j:ℝ)+1) * a j) := by
  let b (n j : ℕ) := (min (n+1) (j+1) : ℕ) * a j
  have bd (n j : ℕ) : ‖b n j‖ ≤ ‖((j:ℝ)+1) * a j‖ := by
    simp only [b, norm_mul, Real.norm_eq_abs, Nat.abs_cast, abs_of_nonneg (show (0:ℝ) ≤ j+1 by positivity)]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast min_le_right (n+1) (j+1)) (abs_nonneg _)
  have ht : Tendsto (fun n ↦ ∑' j, b n j) atTop (𝓝 (∑' j : ℕ, ((j:ℝ)+1)*a j)) := by
    apply tendsto_tsum_of_dominated_convergence hb.norm _ (Eventually.of_forall bd)
    intro j
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop j] with n hn
    simp only [b, min_eq_right (Nat.succ_le_succ hn), Nat.cast_succ]
  conv_lhs => rw [← sub_zero m]
  apply le_of_tendsto_of_tendsto (tendsto_const_nhds.sub ha.tendsto_atTop_zero)
    ((ht.const_mul (-2)).const_mul 2)
  filter_upwards with n
  have he : ((n:ℝ)+1) * (∑' j, a j) - ∑' j, b n j =
      ∑ j ∈ range n, ((n:ℝ)-j) * a j := by
    rw [← tsum_mul_left, ← (ha.mul_left _).tsum_sub (hb.norm.of_norm_bounded (bd n))]
    rw [tsum_eq_sum (s := range n) (fun j hj ↦ by
      have hnj : n ≤ j := Nat.le_of_not_gt (mt mem_range.mpr hj)
      simp only [b, min_eq_left (Nat.succ_le_succ hnj), Nat.cast_succ, sub_self])]
    apply sum_congr rfl
    intro j hj
    simp only [b, min_eq_right (Nat.succ_le_succ (mem_range.mp hj).le)]
    push_cast
    ring
  have hn := h n
  rw [← he] at hn
  linarith [congrArg (fun x ↦ ((n:ℝ)+1)*x) h0]

/-- Integrate the polynomial inequality against a nonnegative weight. -/
private theorem integrated_fejer {X : Type*} [MeasurableSpace X] [TopologicalSpace X]
    [OpensMeasurableSpace X] [CompactSpace X] (μ : Measure X) [IsFiniteMeasure μ]
    (w : X → ℂ) (hw : Continuous w) (hu : ∀ x, ‖w x‖ = 1)
    (q : X → ℝ) (hq : Continuous q) (hp : ∀ x, 0 ≤ q x) (n : ℕ) :
    let m := ∫ x, q x ∂μ
    let a (j : ℕ) := ∫ x, (w x^(j+1)).re * q x ∂μ
    m - a n ≤ 2 * (((n:ℝ)+1)*m + 2 * ∑ j ∈ range n, ((n:ℝ)-j) * a j) := by
  let b (j : ℕ) (x : X) := (w x^(j+1)).re * q x
  have hi (f : X → ℝ) (hf : Continuous f) : Integrable f μ :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hb (j : ℕ) : Continuous (b j) := (hw.pow _).re.mul hq
  let c (j : ℕ) (x : X) := ((n:ℝ)-j) * b j x
  have hc (j : ℕ) : Continuous (c j) := continuous_const.mul (hb j)
  have hs : Continuous (fun x ↦ ∑ j ∈ range n, c j x) :=
    continuous_finsetSum _ (fun j _ ↦ hc j)
  have h := integral_mono ((hi _ hq).sub (hi _ (hb n)))
    (((hi _ hq).const_mul ((n:ℝ)+1) |>.add ((hi _ hs).const_mul 2)).const_mul 2)
    (fun x ↦ show q x - b n x ≤
      2 * (((n:ℝ)+1)*q x + 2 * ∑ j ∈ range n, c j x) by
        have ht := mul_le_mul_of_nonneg_right (fejer_minorant (w x) (hu x) n) (hp x)
        simp only [sub_mul, one_mul, add_mul, mul_assoc, sum_mul] at ht
        simpa only [b, c, sub_mul, add_mul, one_mul] using ht)
  simp only [Pi.sub_apply, Pi.add_apply] at h
  rw [integral_sub (hi _ hq) (hi _ (hb n)), integral_const_mul,
    integral_add ((hi _ hq).const_mul _) ((hi _ hs).const_mul _),
    integral_const_mul, integral_const_mul,
    integral_finsetSum _ (fun j _ ↦ hi _ (hc j))] at h
  simp only [c, integral_const_mul] at h
  exact h

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "Θ" => AddCircle (2 * Real.pi)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * Real.pi) _

private theorem mode_bound (μ : ProbabilityMeasure S) (h : μ ∈ admissible g)
    (ψ : S → ℝ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let f := fun z ↦ (ψ z : ℂ)
    let a := fun j : ℕ ↦ (pairing μ.toMeasure (dualMode o ((j:ℤ)+1) f)).re
    let m := (pairing (liouville g) f).re
    SmoothTest o f → (∀ z, 0 ≤ ψ z) → ∀ n : ℕ,
    m - a n ≤ 2 * (((n:ℝ)+1)*m + 2 * ∑ j ∈ range n, ((n:ℝ)-j) * a j) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : MeasurableSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  let : BorelSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  intro f a m hs hp n
  let ρ := μ.toMeasure.prod 𝕙
  let w (p : S × Θ) := AddCircle.fourier 1 p.2
  let q (p : S × Θ) := ψ (turn o p.2 p.1)
  have hw : Continuous w := (AddCircle.fourier 1).continuous.comp continuous_snd
  have hq : Continuous q := hs.continuous.re.comp
    ((continuous_turn o).comp (continuous_snd.prodMk continuous_fst))
  have he (k : ℤ) :
      (pairing μ.toMeasure (dualMode o k f)).re =
        ∫ p : S × Θ, (AddCircle.fourier k p.2).re * q p ∂ρ := by
    let F (p : S × Θ) := AddCircle.fourier k p.2 * (q p : ℂ)
    have hi : Integrable F ρ := (((AddCircle.fourier k).continuous.comp continuous_snd).mul
      hq.ofReal).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    have hF : pairing μ.toMeasure (dualMode o k f) = ∫ p, F p ∂ρ :=
      (integral_prod F hi).symm
    rw [hF]
    change Complex.reCLM _ = _
    rw [← Complex.reCLM.integral_comp_comm hi]
    simp [F, Complex.mul_re]
  have ha (j : ℕ) : a j = ∫ p, (w p ^ (j+1)).re * q p ∂ρ := by
    unfold a
    rw [he]
    refine integral_congr_ae (Eventually.of_forall fun p ↦ ?_)
    have hwj : AddCircle.fourier ((j:ℤ)+1) p.2 = w p ^ (j+1) := by
      induction j with
      | zero => simp [w]
      | succ j ih =>
        rw [pow_succ, Nat.cast_succ, AddCircle.fourier_add, ih]
    simp only [hwj]
  have hm : m = ∫ p, q p ∂ρ := by
    have h0 := ((positiveModes g o).2 μ h).2.2.2.1 f hs
    unfold m
    rw [← h0, he]
    simp
  simp_rw [hm, ha]
  exact integrated_fejer ρ w hw (fun _ ↦ Circle.norm_coe _) q hq (fun _ ↦ hp _) n


/-- A zero-mass nonnegative test detects a *strictly* positive weak
vertical derivative of the negative imaginary part of the completion.
The estimate is quantitative, with half the Liouville mass as lower bound. -/
public theorem weakGap (μ : ProbabilityMeasure S) (h : μ ∈ admissible g)
    (u : (S → ℂ) → ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
        2 * ∑ k ∈ range n, pairing μ.toMeasure (dualMode o ((k : ℤ)+1) f))
        atTop (𝓝 (u f))) →
    (∀ f : S → ℂ, SmoothTest o f →
      (u f + conj (u (fun z ↦ conj (f z)))) / 2 = pairing μ.toMeasure f) →
    ∀ ψ : S → ℝ, SmoothTest o (fun z ↦ (ψ z : ℂ)) → (∀ z, 0 ≤ ψ z) →
      (∃ z, 0 < ψ z) → tsupport ψ ⊆ μ.toMeasure.supportᶜ →
      0 < (u (verticalDerivative o (fun z ↦ (ψ z : ℂ)))).im := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : MeasurableSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  let : BorelSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  intro hvlim hr ψ hs hp hn ht
  let f := fun z ↦ (ψ z : ℂ)
  let v := verticalDerivative o f
  let m : Measure S := liouville g
  let c (b : S → ℂ) (n : ℕ) := pairing μ.toMeasure (dualMode o ((n:ℤ)+1) b)
  have summ (b : S → ℂ) (hb : SmoothTest o b) : Summable (c b) :=
    (hasSum_dualMode (pairing_distribution μ.toMeasure) hb).summable.comp_injective
      ((add_left_injective 1).comp Nat.cast_injective)
  have he (b : S → ℂ) (hb : SmoothTest o b) :
      u b = pairing m b + 2 * ∑' n, c b n :=
    tendsto_nhds_unique (hvlim b hb)
      (tendsto_const_nhds.add ((summ b hb).hasSum.tendsto_sum_nat.const_mul 2))
  have hz : (u f).re = 0 := by
    have he0 : pairing μ.toMeasure f = 0 := by
      apply integral_eq_zero_of_ae
      filter_upwards [Measure.support_mem_ae] with z hz
      exact Complex.ofReal_eq_zero.mpr (image_eq_zero_of_notMem_tsupport fun h' ↦ ht h' hz)
    have he1 := hr f hs
    rw [he0, show (fun z ↦ conj (f z)) = f by ext z; simp [f],
      div_eq_zero_iff] at he1
    have := congrArg Complex.re (he1.resolve_right (by norm_num))
    simp only [Complex.add_re, Complex.conj_re, Complex.zero_re] at this
    linarith
  have hvi : (pairing m v).im = 0 := by
    have hi : Integrable v m :=
      hs.vertical.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    change Complex.imCLM (∫ z, v z ∂m) = 0
    rw [← Complex.imCLM.integral_comp_comm hi]
    apply integral_eq_zero_of_ae
    filter_upwards with z
    have hd : HasDerivAt (fun _ : ℝ ↦ (0:ℝ)) (v z).im 0 :=
      Complex.imCLM.hasFDerivAt.comp_hasDerivAt 0 ((hs z).hasDerivAt_rotate)
    exact hd.unique (hasDerivAt_const _ _)
  let a := fun n ↦ (c f n).re
  have hec (n : ℕ) : (c v n).im = -(((n:ℝ)+1)*a n) := by
    let k := (n:ℤ)+1
    have hk : k ≠ 0 := by unfold k; omega
    have heq : c v n = (-(k:ℂ) * Complex.I) * c f n := by
      change (∫ z, dualMode o k v z ∂μ.toMeasure) =
        _ * ∫ z, dualMode o k f z ∂μ.toMeasure
      rw [← integral_const_mul]
      refine integral_congr_ae (Eventually.of_forall fun z ↦ ?_)
      change dualMode o k v z = _ * dualMode o k f z
      rw [projection_vertical hs hk, mul_inv_cancel_left₀
        (mul_ne_zero (neg_ne_zero.mpr (by exact_mod_cast hk)) Complex.I_ne_zero)]
    rw [heq, mul_assoc]
    simp [k, Complex.mul_im, a]
    ring
  have ha : Summable a := (summ f hs).norm.of_norm_bounded
    (fun n ↦ Complex.abs_re_le_norm (c f n))
  have hb : Summable (fun n : ℕ ↦ ((n:ℝ)+1)*a n) := by
    apply (summ v hs.vertical).norm.of_norm_bounded
    intro n
    rw [← norm_neg, ← hec]
    exact Complex.abs_im_le_norm _
  have h0 : (pairing m f).re + 2 * ∑' j, a j = 0 := by
    rw [he f hs] at hz
    simpa [Complex.mul_re, Complex.re_tsum (summ f hs), a] using hz
  have hl := fejer_limit _ a ha hb h0 (mode_bound g o μ h ψ hs hp)
  have hm : 0 < (pairing m f).re := by
    let _ : m.IsOpenPosMeasure := g.liouville_open_pos
    have hc : Continuous ψ := hs.continuous.re
    obtain ⟨z, hz⟩ := hn
    have hi : Integrable f m := hs.continuous.integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
    change 0 < Complex.reCLM (∫ z, f z ∂m)
    rw [← Complex.reCLM.integral_comp_comm hi]
    change 0 < ∫ z, ψ z ∂m
    exact integral_pos_of_integrable_nonneg_ne_zero hc
      (hc.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)) hp hz.ne'
  change 0 < (u v).im
  rw [he v hs.vertical, Complex.add_im, hvi, zero_add]
  simp only [Complex.mul_im, Complex.re_ofNat, Complex.im_ofNat, zero_mul, add_zero,
    Complex.im_tsum (summ v hs.vertical), hec, tsum_neg]
  linarith

end Grassmannian.Surfaces
