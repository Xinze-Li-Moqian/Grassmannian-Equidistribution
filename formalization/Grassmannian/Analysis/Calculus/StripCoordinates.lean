module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
public import Mathlib.Analysis.Calculus.Deriv.Prod
public import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import TauCeti.Analysis.Calculus.IntervalIntegral.ParametricPrimitive

@[expose] public noncomputable section

open Set Filter MeasureTheory
open scoped Topology ContDiff

namespace Grassmannian.NoWidth

local notation "P" => ℝ × ℝ

theorem square_nhds {z : P} {p : P → Prop} (h : ∀ᶠ w in 𝓝 z, p w) :
    ∃ δ > 0, ∀ x y : ℝ, |x-z.1| < δ → |y-z.2| < δ → p (x,y) := by
  obtain ⟨δ, hδ, hb⟩ := Metric.eventually_nhds_iff_ball.mp h
  refine ⟨δ, hδ, fun x y hx hy => hb _ ?_⟩
  simpa [Metric.mem_ball, Prod.dist_eq, Real.dist_eq] using And.intro hx hy

theorem square_zero {p : P → Prop} (h : ∀ᶠ w in 𝓝 (0:P), p w) :
    ∃ δ > 0, ∀ x y : ℝ, |x| < δ → |y| < δ → p (x,y) := by
  simpa using square_nhds h

theorem line_zero {p : ℝ → Prop} (h : ∀ᶠ x in 𝓝 (0:ℝ), p x) :
    ∃ δ > 0, ∀ x : ℝ, |x| < δ → p x := by
  simpa [Metric.mem_ball, Real.dist_eq] using Metric.eventually_nhds_iff_ball.mp h

section Inverse

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

structure LocalInverse (f b : V → V) : Prop where
  zero : f 0 = 0
  symm_zero : b 0 = 0
  smooth : ∀ᶠ x in 𝓝 0, ContDiffAt ℝ ∞ f x
  symm_smooth : ∀ᶠ y in 𝓝 0, ContDiffAt ℝ ∞ b y
  left : ∀ᶠ x in 𝓝 0, b (f x) = x
  right : ∀ᶠ y in 𝓝 0, f (b y) = y

variable {f b : V → V}

theorem LocalInverse.symm (h : LocalInverse f b) : LocalInverse b f :=
  ⟨h.symm_zero, h.zero, h.symm_smooth, h.smooth, h.right, h.left⟩

theorem LocalInverse.limit (h : LocalInverse f b) : Tendsto f (𝓝 0) (𝓝 0) := by
  simpa only [h.zero] using h.smooth.self_of_nhds.continuousAt.tendsto

theorem local_inverse_exists [FiniteDimensional ℝ V] (hz : f 0 = 0) (hs : ∀ᶠ x in 𝓝 0, ContDiffAt ℝ ∞ f x)
    (hd : ∀ x, fderiv ℝ f 0 x = 0 → x = 0) :
    ∃ b : V → V, LocalInverse f b := by
  let _ : CompleteSpace V := FiniteDimensional.completeSpace ℝ V
  have hi : Function.Injective (fderiv ℝ f 0) := by
    intro x y h
    exact sub_eq_zero.mp (hd (x-y) (by rw [map_sub, h, sub_self]))
  have hi' : Function.Injective (fderiv ℝ f 0).toLinearMap := hi
  have hv : (fderiv ℝ f 0).IsInvertible :=
    ⟨ContinuousLinearEquiv.ofBijective _ (LinearMap.ker_eq_bot.mpr hi')
      (LinearMap.range_eq_top.mpr (LinearMap.injective_iff_surjective.mp hi')), rfl⟩
  have hev : ∀ᶠ x in 𝓝 0, (fderiv ℝ f x).IsInvertible :=
    (hs.self_of_nhds.continuousAt_fderiv (by simp)).eventually hv.eventually_nhds
  obtain ⟨e, he⟩ := hv
  have h₀ := hs.self_of_nhds
  have he' : HasFDerivAt f (e : V →L[ℝ] V) 0 := by
    rw [he]
    exact (h₀.differentiableAt (by simp)).hasFDerivAt
  let d := h₀.toOpenPartialHomeomorph f he' (by simp)
  have hd₀ : (0:V) ∈ d.source := h₀.mem_toOpenPartialHomeomorph_source he' (by simp)
  have hd₁ : (0:V) ∈ d.target := by
    simpa only [show d 0 = 0 from hz] using d.map_source hd₀
  have hb₀ : d.symm 0 = 0 := by
    calc d.symm 0 = d.symm (d 0) := by rw [show d 0 = 0 from hz]
         _ = 0 := d.left_inv hd₀
  have ht : Tendsto d.symm (𝓝 0) (𝓝 0) := by
    simpa only [hb₀] using (d.symm.continuousAt hd₁).tendsto
  refine ⟨d.symm, hz, hb₀, hs, ?_,
    (d.open_source.eventually_mem hd₀).mono fun _ hx => d.left_inv hx,
    (d.open_target.eventually_mem hd₁).mono fun _ hx => d.right_inv hx⟩
  filter_upwards [d.open_target.eventually_mem hd₁, ht.eventually hs, ht.eventually hev]
    with x hx hfx hvx
  obtain ⟨L, hL⟩ := hvx
  have hL' : HasFDerivAt f (L : V →L[ℝ] V) (d.symm x) := by
    rw [hL]
    exact (hfx.differentiableAt (by simp)).hasFDerivAt
  exact d.contDiffAt_symm hx hL' hfx

end Inverse

/-- Use either linear coordinate complementary to the regular function. -/
theorem level_coordinates {h : P → ℝ} (h0 : h 0 = 0)
    (hs : ∀ᶠ z in 𝓝 (0:P), ContDiffAt ℝ ∞ h z) (hr : fderiv ℝ h 0 ≠ 0) :
    ∃ f b : P → P, LocalInverse f b ∧ ∀ᶠ z in 𝓝 (0:P), h (b z) = z.2 := by
  let d := fderiv ℝ h 0
  have hd : HasFDerivAt h d 0 := (hs.self_of_nhds.differentiableAt (by simp)).hasFDerivAt
  have hlin (x y : ℝ) : d (x,y) = x*d (1,0) + y*d (0,1) := by
    rw [show (x,y) = x • ((1,0):P) + y • ((0,1):P) by ext <;> simp,
      map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
  by_cases h2 : d (0,1) = 0
  · have h1 : d (1,0) ≠ 0 := by
      intro he
      apply hr
      apply ContinuousLinearMap.ext
      rintro ⟨x,y⟩
      exact (hlin x y).trans (by simp [he,h2])
    let f := fun z : P => (z.2, h z)
    have hi : ∀ z, fderiv ℝ f 0 z = 0 → z = 0 := by
      rintro ⟨x,y⟩ hxy
      rw [show fderiv ℝ f 0 = _ from (hasFDerivAt_snd.prodMk hd).fderiv] at hxy
      have hye : y = 0 := congrArg Prod.fst hxy
      have hxe : d (x,y) = 0 := congrArg Prod.snd hxy
      rw [hlin, hye, zero_mul, add_zero] at hxe
      rw [hye, (mul_eq_zero.mp hxe).resolve_right h1]
      rfl
    have hfs : ∀ᶠ z in 𝓝 (0:P), ContDiffAt ℝ ∞ f z :=
      hs.mono fun _ h => contDiffAt_snd.prodMk h
    obtain ⟨b,hb⟩ := local_inverse_exists (by simp [f,h0]) hfs hi
    exact ⟨f,b,hb,hb.right.mono fun _ hx => congrArg Prod.snd hx⟩
  · let f := fun z : P => (z.1, h z)
    have hi : ∀ z, fderiv ℝ f 0 z = 0 → z = 0 := by
      rintro ⟨x,y⟩ hxy
      rw [show fderiv ℝ f 0 = _ from (hasFDerivAt_fst.prodMk hd).fderiv] at hxy
      have hxe : x = 0 := congrArg Prod.fst hxy
      have hye : d (x,y) = 0 := congrArg Prod.snd hxy
      rw [hlin, hxe, zero_mul, zero_add] at hye
      rw [hxe, (mul_eq_zero.mp hye).resolve_right h2]
      rfl
    have hfs : ∀ᶠ z in 𝓝 (0:P), ContDiffAt ℝ ∞ f z :=
      hs.mono fun _ h => contDiffAt_fst.prodMk h
    obtain ⟨b,hb⟩ := local_inverse_exists (by simp [f,h0]) hfs hi
    exact ⟨f,b,hb,hb.right.mono fun _ hx => congrArg Prod.snd hx⟩

theorem partial_left {f : P → ℝ} {x y : ℝ} (hf : DifferentiableAt ℝ f (x,y)) :
    deriv (fun t => f (t,y)) x = fderiv ℝ f (x,y) (1,0) :=
  (hf.hasFDerivAt.comp_hasDerivAt x
    ((hasDerivAt_id x).prodMk (hasDerivAt_const x y))).deriv

theorem partial_right {f : P → ℝ} {x y : ℝ} (hf : DifferentiableAt ℝ f (x,y)) :
    deriv (fun t => f (x,t)) y = fderiv ℝ f (x,y) (0,1) :=
  (hf.hasFDerivAt.comp_hasDerivAt y
    ((hasDerivAt_const y x).prodMk (hasDerivAt_id y))).deriv

/-- The second coordinate is already fixed. A nonzero first derivative along
the first coordinate lets one normalize the other coefficient as well. -/
theorem momentum_coordinates {h : P → ℝ} (h0 : h 0 = 0)
    (hs : ∀ᶠ z in 𝓝 (0:P), ContDiffAt ℝ ∞ h z)
    (hr : deriv (fun t => h (t,0)) 0 ≠ 0) :
    ∃ b : P → P, LocalInverse (fun z => (h z,z.2)) b := by
  have hd := (hs.self_of_nhds.differentiableAt (by simp)).hasFDerivAt
  rw [partial_left (f := h) hd.differentiableAt] at hr
  let f := fun z : P => (h z,z.2)
  have hi : ∀ z, fderiv ℝ f 0 z = 0 → z = 0 := by
    rintro ⟨x,y⟩ hxy
    rw [show fderiv ℝ f 0 = _ from (hd.prodMk hasFDerivAt_snd).fderiv] at hxy
    have hye : y = 0 := congrArg Prod.snd hxy
    have hxe : fderiv ℝ h 0 (x,y) = 0 := congrArg Prod.fst hxy
    rw [hye, show (x,(0:ℝ)) = x • ((1,0):P) by ext <;> simp,
      map_smul, smul_eq_mul] at hxe
    rw [hye, (mul_eq_zero.mp hxe).resolve_right hr]
    rfl
  have hfs : ∀ᶠ z in 𝓝 (0:P), ContDiffAt ℝ ∞ f z :=
    hs.mono fun _ h => h.prodMk contDiffAt_snd
  exact local_inverse_exists (by simp [h0]) hfs hi

/-- Rectify a contact primitive along the first coordinate while controlling its
second derivative at the origin. Only a local rectangle is used. -/
theorem gauge_exists {A : P → ℝ} (hA : ∀ᶠ z in 𝓝 (0:P), ContDiffAt ℝ ∞ A z) (b : ℝ) :
    ∃ K : P → ℝ, K 0 = 0 ∧ (∀ᶠ z in 𝓝 (0:P), ContDiffAt ℝ ∞ K z) ∧
      (∀ᶠ z in 𝓝 (0:P), fderiv ℝ K z (1,0) = A z) ∧ fderiv ℝ K 0 (0,1) = b := by
  obtain ⟨r, hr, hs⟩ := square_zero hA
  let U := Ioo (-r) r
  have hu : IsOpen U := isOpen_Ioo
  have hc : Convex ℝ U := convex_Ioo _ _
  have hz : (0:ℝ) ∈ U := ⟨neg_neg_of_pos hr, hr⟩
  let K := fun z : P => (∫ t in (0:ℝ)..z.1, A (t,z.2)) + z.2*b
  have hi : ContDiffOn ℝ ∞ (fun z : P => A (z.2,z.1)) (U ×ˢ U) := by
    intro z h
    exact ((hs _ _ (abs_lt.mpr h.2) (abs_lt.mpr h.1)).comp z
      (contDiffAt_snd.prodMk contDiffAt_fst)).contDiffWithinAt
  have hk : ContDiffOn ℝ ∞ (fun z : P => ∫ t in (0:ℝ)..z.2, A (t,z.1)) (U ×ˢ U) :=
    hc.contDiffOn_parametric_primitive (n := ⊤) hc hu.uniqueDiffOn hz hi
  have hks (z : P) (h : z ∈ U ×ˢ U) : ContDiffAt ℝ ∞ K z := by
    have hc' := hk.contDiffAt ((hu.prod hu).mem_nhds
      (show (z.2,z.1) ∈ U ×ˢ U from ⟨h.2,h.1⟩))
    exact (hc'.comp z (contDiffAt_snd.prodMk contDiffAt_fst)).add
      (contDiffAt_snd.mul contDiffAt_const)
  have hU : ∀ᶠ z in 𝓝 (0:P), z ∈ U ×ˢ U := (hu.prod hu).eventually_mem ⟨hz,hz⟩
  refine ⟨K, by simp [K], hU.mono hks, ?_, ?_⟩
  · filter_upwards [hU] with z h
    have hline : ContinuousOn (fun t => A (t,z.2)) U := by
      intro x hx
      exact ((hs x _ (abs_lt.mpr hx) (abs_lt.mpr h.2)).continuousAt.comp (f := fun t : ℝ => (t,z.2))
        (continuousAt_id.prodMk_nhds continuousAt_const)).continuousWithinAt
    have hseg : Set.uIcc 0 z.1 ⊆ U := Set.ordConnected_Ioo.uIcc_subset hz h.1
    have hd := intervalIntegral.integral_hasDerivAt_right
      (hline.mono hseg |>.intervalIntegrable)
      (hline.stronglyMeasurableAtFilter hu _ h.1) (hline.continuousAt (hu.mem_nhds h.1))
    rw [← partial_left (x := z.1) (y := z.2) (f := K)
      ((hks z h).differentiableAt (by simp))]
    exact (hd.add_const (z.2*b)).deriv
  · change fderiv ℝ K (0,0) (0,1) = b
    rw [← partial_right (x := 0) (y := 0) (f := K)
      ((hks 0 ⟨hz,hz⟩).differentiableAt (by simp))]
    simp [K]

end Grassmannian.NoWidth
