module

public import Grassmannian.Paper.Preliminaries.PositiveModes
import Grassmannian.Analysis.Fourier.Expansion
import Grassmannian.Analysis.Fourier.AngularTests
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# Gap inequality with the full Liouville constant

A linear tangent minorant uses the vanishing first mode.
-/

open MeasureTheory Filter Set Finset Bundle Module
open scoped ContDiff Manifold Topology ComplexConjugate Grassmannian.SmoothMetric

noncomputable section
namespace Grassmannian.Surfaces
open Surface

private theorem fejer_minorant (w : ℂ) (hw : ‖w‖ = 1) (n : ℕ) :
    1 + w.re - (w^(n+1)).re - ((w^(n+2)).re + (w^n).re) / 2 ≤ ((n+1 : ℝ) +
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
  have he := congrArg Complex.normSq (geom_sum_mul w (n+1))
  change Complex.normSq (s (n+1) * (w-1)) = _ at he
  rw [map_mul, Complex.normSq_sub, Complex.normSq_sub, hu, Complex.normSq_one,
    Complex.normSq_eq_norm_sq w, hw, one_pow, map_one, mul_one, mul_one] at he
  have hstep : (w^(n+2)).re + (w^n).re = 2 * w.re * (w^(n+1)).re := by
    have ha : w^(n+1) * conj w = w^n := by
      rw [pow_succ, mul_assoc, Complex.mul_conj, Complex.normSq_eq_norm_sq, hw]
      simp
    rw [pow_succ w (n+1), ← ha, Complex.mul_re, Complex.mul_re, Complex.conj_re,
      Complex.conj_im]
    ring
  rw [← square, hstep]
  have h0 := mul_nonneg (sq_nonneg w.re) (Complex.normSq_nonneg (s (n+1)))
  linear_combination h0 - (1 + w.re) / 2 * he

/-- The triangular sums have a limit when the total mass at angle zero
vanishes and the first moment of the Fourier coefficients is summable. -/
private theorem fejer_limit (m : ℝ) (a : ℕ → ℝ) (ha : Summable a)
    (hb : Summable (fun j : ℕ ↦ ((j:ℝ)+1) * a j))
    (h0 : m + 2 * ∑' j, a j = 0)
    (h1 : a 0 = 0)
    (h : ∀ n : ℕ, m + a 0 - a (n+1) - (a (n+2) + a n) / 2 ≤
      ((n:ℝ)+2)*m + 2 * ∑ j ∈ range (n+1), ((n:ℝ)+1-j) * a j) :
    m ≤ -2 * ∑' j : ℕ, ((j:ℝ)+1) * a j := by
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
  have hv := ha.tendsto_atTop_zero
  have hl := ((tendsto_const_nhds (x := m + a 0)).sub
    (hv.comp (tendsto_add_atTop_nat 1))).sub
    (((hv.comp (tendsto_add_atTop_nat 2)).add hv).div_const 2)
  simp only [h1, add_zero, zero_div, sub_zero] at hl
  apply le_of_tendsto_of_tendsto hl ((ht.comp (tendsto_add_atTop_nat 1)).const_mul (-2))
  filter_upwards with k
  let n := k + 1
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
  have hn := h k
  change m - a (k+1) - (a (k+2) + a k) / 2 ≤ -2 * ∑' j, b n j
  rw [h1, add_zero, show (k:ℝ)+2 = (↑n : ℝ)+1 by simp [n]; ring,
    show (k:ℝ)+1 = (↑n : ℝ) by simp [n], ← he] at hn
  linarith [congrArg (fun x ↦ ((n:ℝ)+1)*x) h0]

/-- Integrate the polynomial inequality against a nonnegative weight. -/
private theorem integrated_fejer {X : Type*} [MeasurableSpace X] [TopologicalSpace X]
    [OpensMeasurableSpace X] [CompactSpace X] (μ : Measure X) [IsFiniteMeasure μ]
    (w : X → ℂ) (hw : Continuous w) (hu : ∀ x, ‖w x‖ = 1)
    (q : X → ℝ) (hq : Continuous q) (hp : ∀ x, 0 ≤ q x) (n : ℕ) :
    let m := ∫ x, q x ∂μ
    let a (j : ℕ) := ∫ x, (w x^(j+1)).re * q x ∂μ
    m + a 0 - a (n+1) - (a (n+2) + a n) / 2 ≤
      ((n:ℝ)+2)*m + 2 * ∑ j ∈ range (n+1), ((n:ℝ)+1-j) * a j := by
  let b (j : ℕ) (x : X) := (w x^(j+1)).re * q x
  have hi (f : X → ℝ) (hf : Continuous f) : Integrable f μ :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hb (j : ℕ) : Continuous (b j) := (hw.pow _).re.mul hq
  let c (j : ℕ) (x : X) := ((n:ℝ)+1-j) * b j x
  have hc (j : ℕ) : Continuous (c j) := continuous_const.mul (hb j)
  have hs : Continuous (fun x ↦ ∑ j ∈ range (n+1), c j x) :=
    continuous_finsetSum _ (fun j _ ↦ hc j)
  have h₁ := (hi _ hq).add (hi _ (hb 0))
  have h₂ := h₁.sub (hi _ (hb (n+1)))
  have h₃ := (hi _ (hb (n+2))).add (hi _ (hb n))
  have h := integral_mono (h₂.sub (h₃.div_const 2))
    (((hi _ hq).const_mul ((n:ℝ)+2)).add ((hi _ hs).const_mul 2))
    (fun x ↦ show q x + b 0 x - b (n+1) x - (b (n+2) x + b n x) / 2 ≤
      ((n:ℝ)+2)*q x + 2 * ∑ j ∈ range (n+1), c j x by
        have ht := mul_le_mul_of_nonneg_right (fejer_minorant (w x) (hu x) (n+1)) (hp x)
        rw [Nat.cast_succ, show (n:ℝ)+1+1 = n+2 by ring] at ht
        simp only [sub_mul, one_mul, add_mul, mul_assoc, sum_mul, div_mul_eq_mul_div] at ht
        simpa only [b, c, sub_mul, add_mul, one_mul, Nat.zero_add, pow_one, show n+1+2=n+2+1 by omega] using ht)
  erw [integral_sub h₂ (h₃.div_const 2), integral_sub h₁ (hi _ (hb (n+1))),
    integral_add (hi _ hq) (hi _ (hb 0)), integral_div,
    integral_add (hi _ (hb (n+2))) (hi _ (hb n)),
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
    m + a 0 - a (n+1) - (a (n+2) + a n) / 2 ≤
      ((n:ℝ)+2)*m + 2 * ∑ j ∈ range (n+1), ((n:ℝ)+1-j) * a j := by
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


/-- A zero-mass nonnegative test gives a lower bound on the weak
vertical derivative of the negative imaginary part of the completion.
The estimate is quantitative, with the Liouville mass as lower bound. -/
public theorem sharpGap (μ : ProbabilityMeasure S) (h : μ ∈ admissible g)
    (u : (S → ℂ) → ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
        2 * ∑ k ∈ range n, pairing μ.toMeasure (dualMode o ((k : ℤ)+1) f))
        atTop (𝓝 (u f))) →
    (∀ f : S → ℂ, SmoothTest o f →
      (u f + conj (u (fun z ↦ conj (f z)))) / 2 = pairing μ.toMeasure f) →
    ∀ ψ : S → ℝ, SmoothTest o (fun z ↦ (ψ z : ℂ)) → (∀ z, 0 ≤ ψ z) →
      pairing μ.toMeasure (fun z ↦ (ψ z : ℂ)) = 0 →
      (pairing (liouville g) (fun z ↦ (ψ z : ℂ))).re ≤ (u (verticalDerivative o (fun z ↦ (ψ z : ℂ)))).im := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : MeasurableSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  let : BorelSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  intro hvlim hr ψ hs hp ht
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
    have he0 : pairing μ.toMeasure f = 0 := ht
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
  have h1 : a 0 = 0 := by
    have hh := ((positiveModes g o).2 μ h).2.2.2.2 f hs
    simpa [a, c] using congrArg Complex.re hh
  have hl := fejer_limit _ a ha hb h0 h1 (mode_bound g o μ h ψ hs hp)
  change (pairing m f).re ≤ (u v).im
  rw [he v hs.vertical, Complex.add_im, hvi, zero_add]
  simp only [Complex.mul_im, Complex.re_ofNat, Complex.im_ofNat, zero_mul, add_zero,
    Complex.im_tsum (summ v hs.vertical), hec, tsum_neg]
  linarith

end Grassmannian.Surfaces

#print axioms Grassmannian.Surfaces.sharpGap
