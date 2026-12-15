module

public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module

/-!
# Three observations of a scalar Jacobi field (§§2–4)

The Wronskian handles uniqueness and the sign at a return to zero.
The same three observations work for every solution, including the
vertical components of transported covectors.
-/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace Grassmannian

/-- Scalar normal equation on the entire parameter line. -/
def Jacobi (q w : ℝ → ℝ) : Prop :=
  ∀ t, DifferentiableAt ℝ w t ∧ HasDerivAt (deriv w) (-q t * w t) t

variable {q A B w : ℝ → ℝ} {s : ℝ}

theorem Jacobi.wronskian (hA : Jacobi q A) (hB : Jacobi q B) (t s : ℝ) :
    A t * deriv B t - deriv A t * B t = A s * deriv B s - deriv A s * B s := by
  let W := fun r ↦ A r * deriv B r - deriv A r * B r
  have h : ∀ r, HasDerivAt W 0 r := by
    intro r
    convert (((hA r).1.hasDerivAt.mul (hB r).2).sub
      ((hA r).2.mul (hB r).1.hasDerivAt)) using 1
    ring
  exact is_const_of_deriv_eq_zero (fun x ↦ (h x).differentiableAt)
    (fun x ↦ (h x).deriv) t s

/-- Normalized fundamental solutions at time `s`. -/
structure Fundamental (q : ℝ → ℝ) (s : ℝ) (A B : ℝ → ℝ) : Prop where
  left : Jacobi q A
  right : Jacobi q B
  A₀ : A s = 1
  A₁ : deriv A s = 0
  B₀ : B s = 0
  B₁ : deriv B s = 1

theorem Fundamental.det (h : Fundamental q s A B) (t : ℝ) :
    A t * deriv B t - deriv A t * B t = 1 := by
  simpa [h.A₀, h.A₁, h.B₀, h.B₁] using h.left.wronskian h.right t s

theorem Fundamental.eval (h : Fundamental q s A B) (hw : Jacobi q w) (t : ℝ) :
    w t = A t * w s + B t * deriv w s := by
  have h₁ := hw.wronskian h.right t s
  have h₂ := h.left.wronskian hw t s
  simp only [h.A₀, h.A₁, h.B₀, h.B₁, one_mul, mul_one, zero_mul, mul_zero, sub_zero] at h₁ h₂
  rw [← h₁, ← h₂]
  linear_combination -w t * h.det t

/-- The later zero need not be the first. The witness need not be normalized. -/
def ScalarConjugate (q : ℝ → ℝ) (s : ℝ) : Prop :=
  ∃ w, Jacobi q w ∧ (∃ t, w t ≠ 0) ∧ w s = 0 ∧ ∃ t > s, w t = 0

theorem Fundamental.conjugate_iff (h : Fundamental q s A B) :
    ScalarConjugate q s ↔ ∃ t > s, B t = 0 := by
  constructor
  · rintro ⟨w, hw, ⟨u, hu⟩, hs, t, ht, hz⟩
    have hd : deriv w s ≠ 0 := by
      intro he
      exact hu (by simp [h.eval hw u, hs, he])
    rw [h.eval hw t, hs, mul_zero, zero_add] at hz
    exact ⟨t, ht, (mul_eq_zero.mp hz).resolve_right hd⟩
  · intro hz
    refine ⟨B, h.right, ?_, h.B₀, hz⟩
    by_contra! he
    have hd := h.B₁
    simp [show B = fun _ ↦ 0 from funext he] at hd

private theorem Fundamental.positive_after (h : Fundamental q s A B) {T : ℝ} (hT : s < T) :
    ∃ u ∈ Ioo s T, 0 < B u := by
  have hd : HasDerivAt B 1 s := h.B₁ ▸ (h.right s).1.hasDerivAt
  have hs := (hasDerivAt_iff_tendsto_slope_left_right.mp hd).2.eventually
    (lt_mem_nhds zero_lt_one)
  obtain ⟨u, hu, hpos⟩ := ((eventually_mem_set.mpr (Ioo_mem_nhdsGT hT)).and hs).exists
  exact ⟨u, hu, h.B₀ ▸ (slope_pos_iff_of_le hu.1.le).mp hpos⟩

/-- On the first return after a positive value, both the slope and the
complementary fundamental solution are negative. -/
theorem Fundamental.crossing (h : Fundamental q s A B) (hc : ScalarConjugate q s) :
    ∃ t > s, B t = 0 ∧ A t < 0 ∧ deriv B t < 0 := by
  obtain ⟨T, hT, hzero⟩ := h.conjugate_iff.mp hc
  obtain ⟨u, hu, hpos⟩ := h.positive_after hT
  have hB : Continuous B := (show Differentiable ℝ B from fun x ↦ (h.right x).1).continuous
  have hK := (isCompact_Icc (a := u) (b := T)).inter_right (isClosed_eq hB (continuous_const (y := 0)))
  obtain ⟨t, ⟨⟨hut, htT⟩, ht⟩, hmin⟩ :=
    hK.exists_isLeast ⟨T, ⟨hu.2.le, le_rfl⟩, hzero⟩
  change B t = 0 at ht
  have hlt : u < t := hut.lt_of_ne (by rintro rfl; exact hpos.ne' ht)
  have hd : deriv B t ≤ 0 := by
    apply le_of_tendsto (hasDerivAt_iff_tendsto_slope_left_right.mp
      (h.right t).1.hasDerivAt).1
    filter_upwards [Ioo_mem_nhdsLT hlt] with r hr
    rw [slope_comm]
    apply le_of_not_gt
    intro hp
    have hn := (slope_pos_iff_of_le hr.2.le).mp hp
    rw [ht] at hn
    obtain ⟨x, hx, he⟩ := intermediate_value_Icc' hr.1.le hB.continuousOn ⟨hn.le, hpos.le⟩
    exact (hx.2.trans_lt hr.2).not_ge (hmin ⟨⟨hx.1, (hx.2.trans hr.2.le).trans htT⟩, he⟩)
  have hdet := h.det t
  rw [ht, mul_zero, sub_zero] at hdet
  exact ⟨t, hu.1.trans hlt, ht, (mul_pos_iff.mp (hdet ▸ zero_lt_one : 0 < A t * deriv B t))
    |>.resolve_left (fun hp ↦ hd.not_gt hp.2)⟩

theorem Fundamental.three_times (h : Fundamental q s A B) (hc : ScalarConjugate q s) :
    ∃ l r, s < l ∧ l < r ∧ A l < 0 ∧ 0 < B l ∧ A r < 0 ∧ B r < 0 := by
  obtain ⟨t, hst, ht, hA, hd⟩ := h.crossing hc
  have ha := (h.left t).1.continuousAt.eventually (gt_mem_nhds hA)
  obtain ⟨hl, hr⟩ := hasDerivAt_iff_tendsto_slope_left_right.mp (h.right t).1.hasDerivAt
  obtain ⟨l, hlt, hal, hbl⟩ := ((eventually_mem_set.mpr (Ioo_mem_nhdsLT hst)).and
    ((ha.filter_mono nhdsWithin_le_nhds).and (hl.eventually (gt_mem_nhds hd)))).exists
  obtain ⟨r, htr, har, hbr⟩ := (eventually_mem_nhdsWithin.and
    ((ha.filter_mono nhdsWithin_le_nhds).and (hr.eventually (gt_mem_nhds hd)))).exists
  change t < r at htr
  rw [slope_comm] at hbl
  exact ⟨l, r, hlt.1, hlt.2.trans htr, hal, ht ▸ (slope_neg_iff_of_le hlt.2.le).mp hbl,
    har, ht ▸ (slope_neg_iff_of_le htr.le).mp hbr⟩

theorem Fundamental.sign_criterion (h : Fundamental q s A B) :
    ScalarConjugate q s ↔ ∃ T > s, B T < 0 := by
  constructor
  · intro hc
    obtain ⟨l, r, hsl, hlr, _, _, _, hr⟩ := h.three_times hc
    exact ⟨r, hsl.trans hlr, hr⟩
  · rintro ⟨T, hT, hn⟩
    obtain ⟨u, hu, hp⟩ := h.positive_after hT
    have hB : Continuous B := (show Differentiable ℝ B from fun x ↦ (h.right x).1).continuous
    obtain ⟨t, ht, he⟩ := intermediate_value_Icc' hu.2.le hB.continuousOn ⟨hn.le, hp.le⟩
    exact h.conjugate_iff.mpr ⟨t, hu.1.trans_le ht.1, he⟩

/-- Elimination works in any module, including distributions acted on by
smooth functions. Only the two value equations enter. -/
theorem jacobi_eliminate {R E : Type*} [CommRing R] [AddCommGroup E] [Module R E]
    {a b c d : R} {u v x y : E}
    (hx : x = a • u + b • v) (hy : y = c • u + d • v) :
    (a * d - b * c) • u + (-d) • x + b • y = 0 := by
  rw [hx, hy]
  module

theorem jacobi_positive {a b c d : ℝ} (ha : a < 0) (hb : 0 < b) (hc : c < 0)
    (hd : d < 0) : 0 < a * d - b * c :=
  sub_pos.mpr ((mul_neg_of_pos_of_neg hb hc).trans (mul_pos_of_neg_of_neg ha hd))

/-- The same strict positive dependence for every solution, and a strict
negative sample whenever the solution is not identically zero. -/
theorem Fundamental.positive_dependence (h : Fundamental q s A B) (hc : ScalarConjugate q s) :
    ∃ l r, s < l ∧ l < r ∧ 0 < A l * B r - B l * A r ∧ 0 < -B r ∧ 0 < B l ∧
      ∀ w, Jacobi q w →
        (A l * B r - B l * A r) * w s + (-B r) * w l + B l * w r = 0 ∧
        ((∃ t, w t ≠ 0) → min (w s) (min (w l) (w r)) < 0) := by
  obtain ⟨l, r, hsl, hlr, ha, hb, hd, he⟩ := h.three_times hc
  refine ⟨l, r, hsl, hlr, jacobi_positive ha hb hd he, neg_pos.mpr he, hb, ?_⟩
  intro w hw
  refine ⟨jacobi_eliminate (R := ℝ) (a := A l) (b := B l) (c := A r) (d := B r)
    (u := w s) (v := deriv w s) (h.eval hw l) (h.eval hw r), ?_⟩
  rintro ⟨t, ht⟩
  by_contra! hn
  rw [le_min_iff, le_min_iff] at hn
  have hdl : 0 ≤ deriv w s := nonneg_of_mul_nonneg_right (by
    linarith [h.eval hw l, mul_nonpos_of_nonpos_of_nonneg ha.le hn.1, hn.2.1]) hb
  have hdr : deriv w s ≤ 0 := nonpos_of_mul_nonneg_right (by
    linarith [h.eval hw r, mul_nonpos_of_nonpos_of_nonneg hd.le hn.1, hn.2.2]) he
  have hv := le_antisymm hdr hdl
  have hu : w s = 0 := by
    have hu := h.eval hw l
    rw [hv, mul_zero, add_zero] at hu
    exact le_antisymm (nonpos_of_mul_nonneg_right (hu ▸ hn.2.1) ha) hn.1
  exact ht (by rw [h.eval hw t, hu, hv, mul_zero, mul_zero, add_zero])

/-- The common phase margin in §4, valid on an arbitrary compact set of directions. -/
theorem Fundamental.phase_margin (h : Fundamental q s A B) (hc : ScalarConjugate q s)
    {Ω : Type*} [TopologicalSpace Ω] {K : Set Ω} (hk : IsCompact K) (hne : K.Nonempty)
    (f : Ω → ℝ → ℝ) (hf : ∀ t, ContinuousOn (fun ω ↦ f ω t) K)
    (hj : ∀ ω ∈ K, Jacobi q (f ω)) (hn : ∀ ω ∈ K, ∃ t, f ω t ≠ 0) :
    ∃ l r c, s < l ∧ l < r ∧ 0 < c ∧
      ∀ ω ∈ K, ∃ t ∈ ({s, l, r} : Set ℝ), f ω t ≤ -2 * c := by
  obtain ⟨l, r, hsl, hlr, _, _, _, hp⟩ := h.positive_dependence hc
  let m ω := min (f ω s) (min (f ω l) (f ω r))
  obtain ⟨x, hx, hmax⟩ := hk.exists_isMaxOn hne
    (show ContinuousOn m K from (hf s).inf ((hf l).inf (hf r)))
  have hneg : m x < 0 := (hp _ (hj x hx)).2 (hn x hx)
  refine ⟨l, r, -m x / 2, hsl, hlr, by linarith, fun ω hω ↦ ?_⟩
  have hb : m ω ≤ -2 * (-m x / 2) := by linarith [show m ω ≤ m x from hmax hω]
  rcases min_le_iff.mp hb with hs | hor
  · exact ⟨s, by simp, hs⟩
  rcases min_le_iff.mp hor with hl | hr
  · exact ⟨l, by simp, hl⟩
  · exact ⟨r, by simp, hr⟩

/-- A direction with margin `2c` at the center has a nonstationary
normalized phase throughout a rectangle with oscillation at most `c`. -/
theorem phase_derivative_lower_bound {c w₀ w k ρ : ℝ} (h₀ : w₀ ≤ -2 * c)
    (hw : |w - w₀| ≤ c) (hk : 0 < k) (hρ : 0 ≤ ρ) :
    min 1 c ≤ (k - ρ * w) / (k + ρ) := by
  rw [le_div_iff₀ (add_pos_of_pos_of_nonneg hk hρ), mul_add]
  have hu : w ≤ -c := by linarith [(abs_le.mp hw).2]
  linarith [mul_le_mul_of_nonneg_right (min_le_left 1 c) hk.le,
    mul_le_mul_of_nonneg_right ((min_le_right 1 c).trans (le_neg.mpr hu)) hρ]

section Weak

open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {a b k : E → ℝ → ℝ} {z : E}

/-- Work in a chart and fix one test bump. `W t f` denotes the pairing of
the time-`t` distribution with that bump times the smooth multiplier `f`.
This is weak differentiation against time-dependent test functions. -/
def WeakTimeDerivative (W V : ℝ → (E → ℝ) → ℝ) : Prop :=
  ∀ F G : E → ℝ → ℝ, ContDiff ℝ ∞ (Function.uncurry F) →
    (∀ x t, HasDerivAt (F x) (G x t) t) → ∀ t,
    HasDerivAt (fun r ↦ W r (fun x ↦ F x r))
      (V t (fun x ↦ F x t) + W t (fun x ↦ G x t)) t

private theorem time_deriv_smooth {F : E → ℝ → ℝ}
    (h : ContDiff ℝ ∞ (Function.uncurry F)) :
    ContDiff ℝ ∞ (fun y : E × ℝ ↦ deriv (F y.1) y.2) := by
  have hf : ContDiff ℝ ∞ (Function.uncurry (fun y : E × ℝ ↦ F y.1)) :=
    h.comp (contDiff_fst.fst.prodMk contDiff_snd)
  exact (hf.fderiv contDiff_snd (by simp)).clm_apply contDiff_const

/-- Solve the weak initial-value problem by a single adjoint test.
The test has value zero and slope `f` at the target time. -/
theorem weak_jacobi_eval (h : ∀ x, Fundamental (k x) s (a x) (b x))
    (ha : ContDiff ℝ ∞ (Function.uncurry a)) (hb : ContDiff ℝ ∞ (Function.uncurry b))
    {W V : ℝ → (E → ℝ) → ℝ} (hw : WeakTimeDerivative W V)
    (hv : WeakTimeDerivative V (fun t f ↦ W t (fun x ↦ -k x t * f x)))
    (hv₀ : ∀ t, V t 0 = 0) (t : ℝ) {f : E → ℝ} (hf : ContDiff ℝ ∞ f) :
    W t f = W s (fun x ↦ a x t * f x) - V s (fun x ↦ -(b x t * f x)) := by
  let F x r := (a x t * b x r - b x t * a x r) * f x
  let G x r := (a x t * deriv (b x) r - b x t * deriv (a x) r) * f x
  have h₁ := (ha.comp (contDiff_fst.prodMk (contDiff_const (c := t) :
    ContDiff ℝ ∞ (fun _ : E × ℝ ↦ t))))
  have h₂ := (hb.comp (contDiff_fst.prodMk (contDiff_const (c := t) :
    ContDiff ℝ ∞ (fun _ : E × ℝ ↦ t))))
  have hF : ContDiff ℝ ∞ (Function.uncurry F) :=
    ((h₁.mul hb).sub (h₂.mul ha)).mul (hf.comp contDiff_fst)
  have hG : ContDiff ℝ ∞ (Function.uncurry G) :=
    ((h₁.mul (time_deriv_smooth hb)).sub (h₂.mul (time_deriv_smooth ha))).mul
      (hf.comp contDiff_fst)
  have hF' (x r) : HasDerivAt (F x) (G x r) r :=
    ((((h x).right r).1.hasDerivAt.const_mul (a x t)).sub
      (((h x).left r).1.hasDerivAt.const_mul (b x t))).mul_const (f x)
  have hG' (x r) : HasDerivAt (G x) (-k x r * F x r) r := by
    convert ((((h x).right r).2.const_mul (a x t)).sub
      (((h x).left r).2.const_mul (b x t))).mul_const (f x) using 1
    unfold F
    ring
  let C r := W r (fun x ↦ G x r) - V r (fun x ↦ F x r)
  have hd (r) : HasDerivAt C 0 r := by
    convert (hw G _ hG hG' r).sub (hv F G hF hF' r) using 1
    ring
  have he := is_const_of_deriv_eq_zero (fun r ↦ (hd r).differentiableAt)
    (fun r ↦ (hd r).deriv) t s
  have ht : (fun x ↦ G x t) = f := by
    ext x
    simp [G, mul_comm (b x t), (h x).det t]
  have hs : (fun x ↦ G x s) = fun x ↦ a x t * f x := by
    ext x
    simp [G, (h x).A₁, (h x).B₁]
  have ht' : (fun x ↦ F x t) = 0 := by ext x; simp [F, mul_comm]
  have hs' : (fun x ↦ F x s) = fun x ↦ -(b x t * f x) := by
    ext x
    simp [F, (h x).A₀, (h x).B₀]
  simpa only [C, ht, ht', hs, hs', hv₀, sub_zero] using he

/-- At a conjugate direction there is a whole neighborhood on which
no positive weak solution can exist. For a nonzero nonnegative bump
supported there, use the two signed multipliers `Bᵣ` and `Bₗ`. Their
initial velocity terms coincide, even though that velocity is only
a distribution. -/
theorem weak_jacobi_obstruction (h : ∀ x, Fundamental (k x) s (a x) (b x))
    (ha : ContDiff ℝ ∞ (Function.uncurry a)) (hb : ContDiff ℝ ∞ (Function.uncurry b))
    (hc : ScalarConjugate (k z) s) :
    ∃ U ∈ 𝓝 z, ∀ W V : ℝ → (E → ℝ) → ℝ,
      WeakTimeDerivative W V →
      WeakTimeDerivative V (fun t f ↦ W t (fun x ↦ -k x t * f x)) →
      (∀ t, V t 0 = 0) →
      (∀ t f, ContDiff ℝ ∞ f → W t (-f) = -W t f) →
      (∀ t f, ContDiff ℝ ∞ f → (∀ x ∈ U, 0 < f x) → 0 < W t f) → False := by
  obtain ⟨l, r, _, _, hal, hbl, har, hbr⟩ := (h z).three_times hc
  have hA (t : ℝ) : ContDiff ℝ ∞ (fun x ↦ a x t) :=
    ha.comp (contDiff_id.prodMk contDiff_const)
  have hB (t : ℝ) : ContDiff ℝ ∞ (fun x ↦ b x t) :=
    hb.comp (contDiff_id.prodMk contDiff_const)
  let U := {x | a x l < 0 ∧ 0 < b x l ∧ a x r < 0 ∧ b x r < 0}
  have hu : U ∈ 𝓝 z :=
    ((hA l).continuous.continuousAt.eventually (gt_mem_nhds hal)).and
      (((hB l).continuous.continuousAt.eventually (lt_mem_nhds hbl)).and
      (((hA r).continuous.continuousAt.eventually (gt_mem_nhds har)).and
        ((hB r).continuous.continuousAt.eventually (gt_mem_nhds hbr))))
  refine ⟨U, hu, ?_⟩
  intro W V hw hv hv₀ hneg hp
  have hn (t : ℝ) (f : E → ℝ) (hf : ContDiff ℝ ∞ f) (hf' : ∀ x ∈ U, f x < 0) :
      W t f < 0 := by
    have he := hp t (-f) hf.neg (fun x hx ↦ neg_pos.mpr (hf' x hx))
    rwa [hneg t f hf, neg_pos] at he
  have hl := weak_jacobi_eval h ha hb hw hv hv₀ l (hB r)
  have hr := weak_jacobi_eval h ha hb hw hv hv₀ r (hB l)
  simp only [mul_comm (b _ r)] at hr
  have h₁ := hn l _ (hB r) (fun _ hx ↦ hx.2.2.2)
  have h₂ := hp r _ (hB l) (fun _ hx ↦ hx.2.1)
  have h₃ := hp s _ ((hA l).mul (hB r)) (fun _ hx ↦ mul_pos_of_neg_of_neg hx.1 hx.2.2.2)
  have h₄ := hn s _ ((hA r).mul (hB l)) (fun _ hx ↦ mul_neg_of_neg_of_pos hx.2.2.1 hx.2.1)
  linarith

end Weak

/-- Openness only needs continuity at each fixed observation time. The
initial time may vary from one witness to another. -/
theorem scalar_conjugate_open {X : Type*} [TopologicalSpace X] {k : X → ℝ → ℝ}
    {a b : X → ℝ → ℝ → ℝ} (h : ∀ x s, Fundamental (k x) s (a x s) (b x s))
    (hb : ∀ s t, Continuous (fun x ↦ b x s t)) :
    IsOpen {x | ∃ s, ScalarConjugate (k x) s} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨s, hc⟩
  obtain ⟨t, ht, hn⟩ := (h x s).sign_criterion.mp hc
  filter_upwards [(hb s t).continuousAt.eventually (gt_mem_nhds hn)] with y hy
  exact ⟨s, (h y s).sign_criterion.mpr ⟨t, ht, hy⟩⟩

end Grassmannian
