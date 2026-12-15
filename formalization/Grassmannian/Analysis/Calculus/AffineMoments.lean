module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Function.LocallyIntegrable
public import Mathlib.Topology.Semicontinuity.Basic
import Mathlib.Tactic.Linarith

/-!
# Selection using affine changes of arclength

On a parameter ball choose positive factors `u t = 1 + ∑ i, t i * f i`.
With metric `(u t)^2 g`, the length of *each fixed curve* is affine in `t`.
Write `F n t` for the weighted minimum in class `n`, and `M n t` for
the linear part of the length of a minimizing curve, integrated with
respect to the original arclength. Using that curve at another parameter
`y` gives `F n y ≤ F n t + M n t (y - t)`.

This file proves selection for these supporting affine functions.
Only the moments of each fixed class have to be continuous. There is
no derivative of a marked length or differentiability of the orbits.
-/

@[expose] public section

open Filter Metric Set
open scoped Topology

namespace Grassmannian

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Set E} {F : ℕ → E → ℝ} {M : ℕ → E → E →L[ℝ] ℝ} {L : E → ℝ}

/-- Positivity on the opposite side of `a` bounds the cost of using
a minimizing curve at `a` as a competitor at a nearby parameter `x`. -/
theorem affine_competitor_bound {a x : E} {δ : ℝ} (hδ : 0 < δ)
    {f : E → ℝ} {m : E →L[ℝ] ℝ}
    (hx : f x ≤ f a + m (x - a))
    (hb : 0 ≤ f a + m (a - δ⁻¹ • (x - a) - a)) :
    f x ≤ (1 + δ) * f a := by
  rw [sub_right_comm, sub_self, zero_sub, map_neg, map_smul, smul_eq_mul] at hb
  have h := mul_le_mul_of_nonneg_left hb hδ.le
  rw [mul_add, mul_neg, mul_inv_cancel_left₀ hδ.ne'] at h
  linarith

/-- The pointwise upper estimate on limiting lengths holds uniformly with
any strict slack on a compact set. No continuity of `L` is needed. -/
theorem eventually_affine_upper_bound {K : Set E} (hK : IsCompact K)
    (hU : IsOpen U) (hKU : K ⊆ U) (h0 : (0 : E) ∈ K)
    (hpos : ∀ n, ∀ t ∈ U, 0 ≤ F n t)
    (hcomp : ∀ n, ∀ t ∈ U, ∀ y ∈ U, F n y ≤ F n t + M n t (y - t))
    (hlim : ∀ t ∈ K, Tendsto (fun n ↦ F n t) atTop (𝓝 (L t)))
    (D : E →L[ℝ] ℝ) (hbound : ∀ t ∈ K, L t ≤ L 0 + D t)
    {η : ℝ} (hη : 0 < η) :
    ∀ᶠ n in atTop, ∀ x ∈ K, F n x - D x < F n 0 + η := by
  suffices ∀ᶠ p : ℕ × E in atTop ×ˢ 𝓝ˢ K, F p.1 p.2 - D p.2 < F p.1 0 + η from
    this.curry.mono fun _ h ↦ h.self_of_nhdsSet
  rw [hK.prod_nhdsSet_eq_biSup]
  simp only [eventually_iSup]
  intro a ha
  have hδ₀ : ∀ᶠ δ : ℝ in 𝓝[>] 0, (1 + δ) * L a - D a < L 0 + η := by
    have hc : Continuous (fun s : ℝ ↦ (1 + s) * L a - D a) := by fun_prop
    exact ((hc.tendsto 0).eventually_lt_const (by simp; linarith [hbound a ha])).filter_mono
      nhdsWithin_le_nhds
  obtain ⟨δ, hδa, hδ⟩ := (hδ₀.and eventually_mem_nhdsWithin).exists
  have hu : ∀ᶠ x in 𝓝 a, a - δ⁻¹ • (x - a) ∈ U := by
    have hc : Continuous (fun x : E ↦ a - δ⁻¹ • (x - a)) := by fun_prop
    exact (hc.tendsto a).eventually (hU.eventually_mem (by simpa using hKU ha))
  have h₁ : Tendsto (fun p : ℕ × E ↦ (1 + δ) * F p.1 a - D p.2) (atTop ×ˢ 𝓝 a)
      (𝓝 ((1 + δ) * L a - D a)) :=
    (tendsto_const_nhds.mul ((hlim a ha).comp tendsto_fst)).sub
      ((D.continuous.tendsto a).comp tendsto_snd)
  have h₂ : Tendsto (fun p : ℕ × E ↦ F p.1 0 + η) (atTop ×ˢ 𝓝 a)
      (𝓝 (L 0 + η)) := ((hlim 0 h0).comp tendsto_fst).add tendsto_const_nhds
  filter_upwards [h₁.eventually_lt h₂ hδa, tendsto_snd.eventually hu,
    tendsto_snd.eventually (hU.eventually_mem (hKU ha))] with p hp hb hx
  have h := affine_competitor_bound hδ (hcomp p.1 a (hKU ha) p.2 hx)
    ((hpos p.1 _ hb).trans (hcomp p.1 a (hKU ha) _ hb))
  exact lt_of_le_of_lt (sub_le_sub h le_rfl) hp

/-- At a local maximum, use the minimizing curve from `t + s • v` at `t`.
The resulting one-sided inequalities for `v` and `-v` control every
moment at once. The norm penalty need not be differentiable. -/
theorem moments_at_affine_maximum {t : E} {f : E → ℝ} {m : E → E →L[ℝ] ℝ}
    (D : E →L[ℝ] ℝ) {ε : ℝ} (hε : 0 ≤ ε)
    (hcomp : ∀ᶠ y in 𝓝 t, f t ≤ f y + m y (t - y))
    (hm : ∀ v, ContinuousAt (fun y ↦ m y v) t)
    (hmax : ∀ᶠ y in 𝓝 t, f y - D y - ε * ‖y‖ ≤ f t - D t - ε * ‖t‖) :
    ‖m t - D‖ ≤ ε := by
  have hdir (v : E) : m t v - D v ≤ ε * ‖v‖ := by
    have hpath : Tendsto (fun s : ℝ ↦ t + s • v) (𝓝[>] 0) (𝓝 t) := by
      have hc : Continuous (fun s : ℝ ↦ t + s • v) := by fun_prop
      simpa using (hc.tendsto 0).mono_left
        (nhdsWithin_le_nhds : 𝓝[>] (0 : ℝ) ≤ 𝓝 0)
    apply le_of_tendsto (((hm v).tendsto.comp hpath).sub tendsto_const_nhds)
    filter_upwards [hpath.eventually hcomp, hpath.eventually hmax, eventually_mem_nhdsWithin]
      with s hc hx hs
    change 0 < s at hs
    change m (t + s • v) v - D v ≤ ε * ‖v‖
    rw [sub_add_eq_sub_sub, sub_self, zero_sub, map_neg, map_smul, smul_eq_mul] at hc
    rw [map_add, map_smul, smul_eq_mul] at hx
    have hn := norm_add_le t (s • v)
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hs] at hn
    apply le_of_mul_le_mul_left _ hs
    linarith only [hc, hx, mul_le_mul_of_nonneg_left hn hε]
  apply ContinuousLinearMap.opNorm_le_bound _ hε
  intro v
  change ‖m t v - D v‖ ≤ ε * ‖v‖
  rw [Real.norm_eq_abs, abs_le]
  refine ⟨?_, hdir v⟩
  have h := hdir (-v)
  rw [map_neg, map_neg, norm_neg] at h
  linarith

/-- Finite simultaneous selection. With `D v = ∫ ∑ i, v i * f i dA_g`,
the operator norm estimate includes all coordinate tests. Both the
parameter radius and the moment error can be prescribed independently. -/
theorem eventually_select_affine_moments [ProperSpace E]
    {r ε : ℝ} (hr : 0 < r) (hε : 0 < ε)
    (hU : IsOpen U) (hKU : closedBall (0 : E) r ⊆ U)
    (hpos : ∀ n, ∀ t ∈ U, 0 ≤ F n t)
    (hcomp : ∀ n, ∀ t ∈ U, ∀ y ∈ U, F n y ≤ F n t + M n t (y - t))
    (hm : ∀ n v, ContinuousOn (fun t ↦ M n t v) U)
    (hlim : ∀ t ∈ closedBall (0 : E) r, Tendsto (fun n ↦ F n t) atTop (𝓝 (L t)))
    (D : E →L[ℝ] ℝ) (hbound : ∀ t ∈ closedBall (0 : E) r, L t ≤ L 0 + D t) :
    ∀ᶠ n in atTop, ∃ t : E, ‖t‖ < r ∧ ‖M n t - D‖ ≤ ε := by
  have hK := isCompact_closedBall (0 : E) r
  have h0 := mem_closedBall_self (x := (0 : E)) hr.le
  filter_upwards [eventually_affine_upper_bound hK hU hKU h0 hpos hcomp hlim D hbound
    (mul_pos hε hr)] with n hn
  let Q := fun x ↦ F n x - D x - ε * ‖x‖
  have hQ : UpperSemicontinuousOn Q (closedBall (0 : E) r) := by
    intro t ht b hb
    have hc : Continuous (fun y ↦ F n t + M n t (y - t) - D y - ε * ‖y‖) := by fun_prop
    have hb' := (hc.tendsto t).eventually_lt_const (u := b) (by simpa [Q] using hb)
    filter_upwards [hb'.filter_mono nhdsWithin_le_nhds, eventually_mem_nhdsWithin] with y hy hyt
    exact lt_of_le_of_lt (sub_le_sub (sub_le_sub (hcomp n t (hKU ht) y (hKU hyt))
      le_rfl) le_rfl) hy
  obtain ⟨t, ht, hmax⟩ := hQ.exists_isMaxOn ⟨0, h0⟩ hK
  have ht' : ‖t‖ < r := by
    have h := isMaxOn_iff.mp hmax 0 h0
    simp only [Q, map_zero, sub_zero, norm_zero, mul_zero] at h
    apply lt_of_mul_lt_mul_left _ hε.le
    linarith only [h, hn t ht]
  refine ⟨t, ht', moments_at_affine_maximum (f := F n) D hε.le ?_ ?_ ?_⟩
  · filter_upwards [hU.mem_nhds (hKU ht)] with y hy using hcomp n y hy t (hKU ht)
  · exact fun v ↦ (hm n v t (hKU ht)).continuousAt (hU.mem_nhds (hKU ht))
  · have hball : t ∈ ball (0 : E) r := by simpa [mem_ball] using ht'
    filter_upwards [isOpen_ball.mem_nhds hball] with y hy using
      isMaxOn_iff.mp hmax y (ball_subset_closedBall hy)

section Integrals

open MeasureTheory

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [OpensMeasurableSpace X] (P : C(X, E →L[ℝ] ℝ))
  (μ A : Measure X) [IsFiniteMeasure μ] [IsFiniteMeasure A]

private theorem continuous_integrable {Y : Type*} [NormedAddCommGroup Y]
    {f : X → Y} (hf : Continuous f) :
    Integrable f μ :=
  hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace f)

/-- The dependence on the parameter is affine for a fixed curve. -/
theorem integral_affine_length (t : E) :
    (∫ x, 1 + P x t ∂μ) = μ.real univ + (∫ x, P x ∂μ) t := by
  have hi : Integrable (fun x ↦ P x t) μ := continuous_integrable μ (by fun_prop)
  rw [integral_add (integrable_const 1) hi, integral_const, smul_eq_mul, mul_one,
    ContinuousLinearMap.integral_apply (continuous_integrable μ P.continuous)]

/-- Returning to the varied arclength multiplies the original measure
by `1 + P x t`. The constant test bounds the mass in the resulting error. -/
theorem varied_arclength_error {u t : E} (hu : ∀ x, P x u = 1)
    {δ : ℝ} (ht : ‖t‖ ≤ δ)
    (hm : ‖(∫ x, P x ∂μ) - (∫ x, P x ∂A)‖ ≤ δ) :
    ‖(∫ x, (1 + P x t) • P x ∂μ) - (∫ x, P x ∂A)‖ ≤
      ‖P‖ * δ * ‖P‖ * (A.real univ + δ * ‖u‖) + δ := by
  have hmass : μ.real univ ≤ A.real univ + δ * ‖u‖ := by
    have h := ((∫ x, P x ∂μ) - (∫ x, P x ∂A)).le_of_opNorm_le hm u
    change ‖(∫ x, P x ∂μ) u - (∫ x, P x ∂A) u‖ ≤ δ * ‖u‖ at h
    rw [ContinuousLinearMap.integral_apply (continuous_integrable μ P.continuous),
      ContinuousLinearMap.integral_apply (continuous_integrable A P.continuous)] at h
    simp only [hu, integral_const, smul_eq_mul, mul_one, Real.norm_eq_abs] at h
    linarith [(abs_le.mp h).2]
  refine (norm_sub_le_norm_sub_add_norm_sub _ (∫ x, P x ∂μ) _).trans (add_le_add ?_ hm)
  have hi : Integrable (fun x ↦ (1 + P x t) • P x) μ := continuous_integrable μ (by fun_prop)
  rw [← integral_sub hi (continuous_integrable μ P.continuous)]
  refine le_trans (norm_integral_le_of_norm_le_const (C := ‖P‖ * δ * ‖P‖) ?_)
    (mul_le_mul_of_nonneg_left hmass (by have := (norm_nonneg _).trans ht; positivity))
  filter_upwards with x
  rw [add_smul, one_smul, add_sub_cancel_left, norm_smul]
  have hx := P.norm_coe_le_norm x
  exact mul_le_mul (((P x).le_opNorm t).trans
    (mul_le_mul hx ht (norm_nonneg t) (norm_nonneg P))) hx (norm_nonneg _)
    (mul_nonneg (norm_nonneg P) ((norm_nonneg t).trans ht))

/-- Selection with actual integrals. Here `μ n t` is the weighted
*original* arclength on a curve minimizing the length with factor
`1 + P x t` in class `n`. The conclusion uses its weighted *new*
arclength. Taking `P x t = ∑ i, t i * f i x` and letting `u` denote
the constant test gives the simultaneous base integrals. -/
theorem eventually_select_varied_integrals [ProperSpace E] {u : E} (hu : ∀ x, P x u = 1)
    (ν : ℕ → E → Measure X) [∀ n t, IsFiniteMeasure (ν n t)]
    (hU : IsOpen U) (h0 : (0 : E) ∈ U)
    (hpos : ∀ t ∈ U, ∀ x, 0 < 1 + P x t)
    (hmin : ∀ n, ∀ t ∈ U, ∀ y ∈ U,
      (∫ x, 1 + P x y ∂ν n y) ≤ ∫ x, 1 + P x y ∂ν n t)
    (hm : ∀ n v, ContinuousOn (fun t ↦ ∫ x, P x v ∂ν n t) U)
    (hlim : ∀ t ∈ U, Tendsto (fun n ↦ ∫ x, 1 + P x t ∂ν n t) atTop (𝓝 (L t)))
    (heq : L 0 = A.real univ) (hbound : ∀ t ∈ U, L t ≤ ∫ x, 1 + P x t ∂A)
    {r ε : ℝ} (hr : 0 < r) (hε : 0 < ε) :
    ∀ᶠ n in atTop, ∃ t ∈ U, ‖t‖ < r ∧ ∀ v : E,
      |(∫ x, (1 + P x t) * P x v ∂ν n t) - (∫ x, P x v ∂A)| ≤ ε * ‖v‖ := by
  obtain ⟨R, hR, hRU⟩ := nhds_basis_closedBall.mem_iff.mp (hU.mem_nhds h0)
  let err := fun δ : ℝ ↦ ‖P‖ * δ * ‖P‖ * (A.real univ + δ * ‖u‖) + δ
  have hc : Continuous err := by unfold err; fun_prop
  have hs : ∀ᶠ δ in 𝓝[>] (0 : ℝ), err δ < ε ∧ δ < R ∧ δ < r := by
    exact ((hc.tendsto 0).eventually_lt_const (by simpa [err] using hε) |>.and
      ((eventually_lt_nhds hR).and (eventually_lt_nhds hr))).filter_mono nhdsWithin_le_nhds
  obtain ⟨δ, ⟨herr, hδR, hδr⟩, hδ⟩ := (hs.and eventually_mem_nhdsWithin).exists
  have hδU := (closedBall_subset_closedBall hδR.le).trans hRU
  let F := fun n t ↦ ∫ x, 1 + P x t ∂ν n t
  let M := fun n t ↦ ∫ x, P x ∂ν n t
  let D := ∫ x, P x ∂A
  have hcomp (n : ℕ) (t : E) (ht : t ∈ U) (y : E) (hy : y ∈ U) :
      F n y ≤ F n t + M n t (y - t) := by
    refine (hmin n t ht y hy).trans_eq ?_
    unfold F M
    rw [integral_affine_length, integral_affine_length, map_sub]
    abel
  have hm' (n : ℕ) (v : E) : ContinuousOn (fun t ↦ M n t v) U := by
    refine (hm n v).congr fun t _ ↦ ?_
    exact ContinuousLinearMap.integral_apply (continuous_integrable (ν n t) P.continuous) v
  have hb (t : E) (ht : t ∈ closedBall (0 : E) δ) : L t ≤ L 0 + D t := by
    rw [heq, ← show (∫ x, 1 + P x t ∂A) = A.real univ + D t from integral_affine_length P A t]
    exact hbound t (hδU ht)
  filter_upwards [eventually_select_affine_moments hδ hδ hU hδU
    (fun n t ht ↦ integral_nonneg (fun x ↦ (hpos t ht x).le))
    hcomp hm' (fun t ht ↦ hlim t (hδU ht)) D hb] with n hn
  obtain ⟨t, ht, hmt⟩ := hn
  have htU : t ∈ U := hδU (by simpa [mem_closedBall] using ht.le)
  refine ⟨t, htU, ht.trans hδr, fun v ↦ ?_⟩
  have hnorm := (varied_arclength_error P (ν n t) A hu ht.le hmt).trans herr.le
  have hi : Integrable (fun x ↦ (1 + P x t) • P x) (ν n t) :=
    continuous_integrable (ν n t) (by fun_prop)
  have hv := ContinuousLinearMap.le_of_opNorm_le _ hnorm v
  change ‖(∫ x, (1 + P x t) • P x ∂ν n t) v - (∫ x, P x ∂A) v‖ ≤ ε * ‖v‖ at hv
  rw [Real.norm_eq_abs, ContinuousLinearMap.integral_apply hi,
    ContinuousLinearMap.integral_apply (continuous_integrable A P.continuous)] at hv
  exact hv

end Integrals

end Grassmannian
