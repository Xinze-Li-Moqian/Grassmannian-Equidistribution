import TauCeti.Analysis.Calculus.ImplicitFunction.Basic
import TauCeti.Analysis.Calculus.BumpFunction.FiniteDimension
import TauCeti.Analysis.Calculus.Sard.Oscillation
import TauCeti.MeasureTheory.Measure.LocallyNull
import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Slopes at critical realizations of a scalar function

Suppose a scalar value w(t) has a representation f(t,x) with vanishing
spatial derivative. At almost every parameter of differentiability of
w, the partial time derivative agrees with w' at **every** such point.
The proof does not differentiate a family of realizing points.

The argument follows the dimension reduction in the proof of Sard's theorem.
On the zero set of a smooth field, a nonzero spatial derivative gives a
lower-dimensional graph that preserves time. After removing the corresponding
null images, iteration of the mean value inequality gives any prescribed
degree of spatial flatness. A mismatch of slopes then controls the oscillation
of the time coordinate by a high power of the distance. TauCeti's Hausdorff
measure estimate finishes the argument.
-/

noncomputable section
open Filter Function MeasureTheory Set Metric Module
open scoped ContDiff Topology

namespace Grassmannian.Analysis.CriticalSelector

universe u

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

private def spaceD (G : ℝ × E → F) (x : ℝ × E) : E →L[ℝ] F :=
  (fderiv ℝ G x).comp (ContinuousLinearMap.inr ℝ ℝ E)

omit [FiniteDimensional ℝ E] in
private theorem smooth_spaceD {G : ℝ × E → F} (hg : ContDiff ℝ ∞ G) :
    ContDiff ℝ ∞ (spaceD G) :=
  (hg.fderiv_right (m := ∞) (by simp)).clm_comp contDiff_const

/-- Solve one scalar component of a vanishing field for one spatial
coordinate. The graph preserves the first coordinate on the whole domain. -/
private theorem exists_local_graph {G : ℝ × E → F} (hg : ContDiff ℝ ∞ G)
    {x : ℝ × E} (hx : G x = 0) (hd : spaceD G x ≠ 0) :
    ∃ (K : Submodule ℝ E) (φ : ℝ × K → E), finrank ℝ K < finrank ℝ E ∧
      ContDiff ℝ ∞ φ ∧ ∀ᶠ y in 𝓝 x, G y = 0 → ∃ z : K, y.2 = φ (y.1, z) := by
  obtain ⟨v, hv⟩ : ∃ v, spaceD G x v ≠ 0 := by
    by_contra! h
    exact hd (ContinuousLinearMap.ext h)
  obtain ⟨l, -, hl⟩ := exists_dual_vector ℝ _ (norm_ne_zero_iff.mpr hv)
  let L : F →L[ℝ] ℝ := ‖spaceD G x v‖⁻¹ • (l : F →L[ℝ] ℝ)
  have hL : L (spaceD G x v) = 1 := by
    simp [L, hl, norm_ne_zero_iff.mpr hv]
  let a := L.comp (spaceD G x)
  let K : Submodule ℝ E := LinearMap.ker a.toLinearMap
  have hk : finrank ℝ K < finrank ℝ E := by
    apply Submodule.finrank_lt
    intro hh
    have h : a v = 0 := show v ∈ K from by rw [hh]; trivial
    exact one_ne_zero (hL.symm.trans h)
  let p : E →L[ℝ] K :=
    (ContinuousLinearMap.id ℝ E - a.smulRight v).codRestrict K (by
      intro z
      change a (z - (a z) • v) = 0
      rw [map_sub, map_smul, show a v = 1 from hL, smul_eq_mul, mul_one, sub_self])
  let A : ℝ × E → ℝ × ℝ × K := fun y ↦ (a y.2, y.1, p y.2)
  let B : ℝ × ℝ × K →L[ℝ] ℝ × E :=
    let P := ContinuousLinearMap.snd ℝ ℝ (ℝ × K)
    ((ContinuousLinearMap.fst ℝ ℝ K).comp P).prod
      (((ContinuousLinearMap.fst ℝ ℝ (ℝ × K)).smulRight v) +
        K.subtypeL.comp ((ContinuousLinearMap.snd ℝ ℝ K).comp P))
  have hB (y) : B (A y) = y := by
    change (y.1, a y.2 • v + (y.2 - a y.2 • v)) = y
    rw [add_sub_cancel, Prod.mk.eta]
  have h0 : B (1,0) = (0,v) := by
    change ((0 : ℝ × K).1, (1:ℝ) • v + ((0 : ℝ × K).2 : E)) = (0,v)
    simp
  have hA : Continuous A :=
    (a.continuous.comp continuous_snd).prodMk (continuous_fst.prodMk (p.continuous.comp continuous_snd))
  let _ : CompleteSpace (ℝ × K) := FiniteDimensional.completeSpace ℝ _
  have hdB := ((hg.differentiable (by simp)) (B (A x))).hasFDerivAt.comp (A x) B.hasFDerivAt
  obtain ⟨θ,V,hV,hxV,hθ,-,-,-,hu⟩ :=
    (hg.comp B.contDiff).contDiffOn.exists_isOpen_contDiffOn_implicitParameter
      isOpen_univ (mem_univ (A x)) (by simp) hdB (by simpa only [comp_apply,hB] using hx)
        L (by rw [ContinuousLinearMap.comp_apply,hB,h0]; exact hL)
  obtain ⟨q,hq,-,hqe⟩ := hθ.exists_contDiff_eventuallyEq_of_finiteDimensional (hV.mem_nhds hxV)
  refine ⟨K,fun z ↦ q z • v + (z.2 : E),hk,
    (hq.smul contDiff_const).add (K.subtypeL.contDiff.comp contDiff_snd),?_⟩
  filter_upwards [(hA.tendsto x).eventually hu,
    ((continuous_snd.comp hA).tendsto x).eventually hqe] with y hy hqy hy0
  specialize hy (by simp only [comp_apply,hB,hy0,map_zero])
  refine ⟨p y.2,?_⟩
  change y.2 = q (A y).2 • v + ((p y.2) : E)
  simp only [comp_apply] at hqy
  rw [hqy, ← hy]
  exact (congrArg Prod.snd (hB y)).symm

private def wrong (w : ℝ → ℝ) (f : ℝ × E → ℝ) (x : ℝ × E) : Prop :=
  f x = w x.1 ∧ DifferentiableAt ℝ w x.1 ∧
    ∃ a : ℝ, HasFDerivAt f (a • ContinuousLinearMap.fst ℝ ℝ E) x ∧ deriv w x.1 ≠ a

private def lower (E : Type u) [NormedAddCommGroup E] [NormedSpace ℝ E]
    (w : ℝ → ℝ) :=
  ∀ K : Submodule ℝ E, finrank ℝ K < finrank ℝ E →
    ∀ f : ℝ × K → ℝ, ContDiff ℝ ∞ f → volume (Prod.fst '' {x | wrong w f x}) = 0

private theorem drop_dimension {w : ℝ → ℝ} {f : ℝ × E → ℝ} (hf : ContDiff ℝ ∞ f)
    (ih : lower E w) {A : Set (ℝ × E)} (ha : ∀ x ∈ A, wrong w f x)
    {G : ℝ × E → F} (hg : ContDiff ℝ ∞ G) (hz : ∀ x ∈ A, G x = 0) :
    volume (Prod.fst '' {x ∈ A | spaceD G x ≠ 0}) = 0 := by
  apply TauCeti.measure_image_null_of_locally_null (HereditarilyLindelofSpace.isLindelof _)
  intro x hx
  obtain ⟨K,φ,hK,hφ,hU⟩ := exists_local_graph hg (hz x hx.1) hx.2
  let j : ℝ × K → ℝ × E := fun y ↦ (y.1, φ y)
  have hj : ContDiff ℝ ∞ j := contDiff_fst.prodMk hφ
  refine ⟨A ∩ {y : ℝ × E | G y = 0 → ∃ z : K, y.2 = φ (y.1, z)}, ?_,?_⟩
  · exact inter_mem (mem_of_superset self_mem_nhdsWithin fun _ h ↦ h.1)
      (mem_nhdsWithin_of_mem_nhds hU)
  apply measure_mono_null _ (ih K hK (f ∘ j) (hf.comp hj))
  rintro _ ⟨y,hy,rfl⟩
  obtain ⟨z, hzφ⟩ := hy.2 (hz y hy.1)
  let p : ℝ × K := (y.1,z)
  have hp : j p = y := Prod.ext rfl hzφ.symm
  obtain ⟨he,hwd,a,hfd,hne⟩ := ha y hy.1
  refine ⟨p,⟨by rw [comp_apply,hp]; exact he,hwd,a,?_,hne⟩,rfl⟩
  have hfd' : HasFDerivAt f (a • ContinuousLinearMap.fst ℝ ℝ E) (j p) := hp.symm ▸ hfd
  have hd := (hasFDerivAt_fst (𝕜 := ℝ) (p := p)).prodMk
    ((hφ.differentiable (by simp)) p).hasFDerivAt
  convert hfd'.comp p hd using 1
  ext <;> rfl

private def smallOnFiber (G : ℝ × E → F) (x : ℝ × E) (k : ℕ) :=
  ∃ C : ℝ, 0 < C ∧ ∀ᶠ y in 𝓝 x.2, ‖G (x.1,y)‖ ≤ C * ‖y-x.2‖^k

omit [FiniteDimensional ℝ E] in
private theorem one_more {G : ℝ × E → F} (hg : ContDiff ℝ ∞ G)
    {x : ℝ × E} {k : ℕ} (h : smallOnFiber (spaceD G) x k) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ y in 𝓝 x.2, ‖G (x.1,y) - G x‖ ≤ C * ‖y-x.2‖^(k+1) := by
  obtain ⟨C,hC,hb⟩ := h
  obtain ⟨δ,hδ,hu⟩ := Metric.eventually_nhds_iff.mp hb
  refine ⟨C,hC,?_⟩
  filter_upwards [Metric.ball_mem_nhds x.2 hδ] with y hy
  let D := closedBall x.2 (dist y x.2)
  have hxD : x.2 ∈ D := mem_closedBall_self dist_nonneg
  have hyD : y ∈ D := mem_closedBall.mpr le_rfl
  have hd (z : E) : HasFDerivAt (fun z ↦ G (x.1,z)) (spaceD G (x.1,z)) z := by
    have hl := (hasFDerivAt_const x.1 z (𝕜 := ℝ)).prodMk (hasFDerivAt_id (𝕜 := ℝ) z)
    exact ((hg.differentiable (by simp)) (x.1,z)).hasFDerivAt.comp z hl
  have hb' (z : E) (hz : z ∈ D) : ‖spaceD G (x.1,z)‖ ≤ C * ‖y-x.2‖^k := by
    have hzy := mem_closedBall.mp hz
    refine (hu (lt_of_le_of_lt hzy (Metric.mem_ball.mp hy))).trans ?_
    simp only [dist_eq_norm] at hzy
    gcongr
  rw [pow_succ, ← mul_assoc]
  exact (convex_closedBall x.2 _).norm_image_sub_le_of_norm_hasFDerivWithin_le
    (fun z _ ↦ (hd z).hasFDerivWithinAt) hb' hxD hyD

/-- Off a set with null time projection, a smooth field vanishing on the
exceptional set vanishes to any prescribed order along spatial fibers. -/
private theorem flat_on_piece {w : ℝ → ℝ} {f : ℝ × E → ℝ} (hf : ContDiff ℝ ∞ f)
    (ih : lower E w) (k : ℕ) :
    ∀ (Z : Type u) [NormedAddCommGroup Z] [NormedSpace ℝ Z]
      (G : ℝ × E → Z), ContDiff ℝ ∞ G →
      ∀ A : Set (ℝ × E), (∀ x ∈ A, wrong w f x) → (∀ x ∈ A, G x = 0) →
        volume (Prod.fst '' {x ∈ A | ¬ smallOnFiber G x k}) = 0 := by
  induction k with
  | zero =>
    intro Z _ _ G hg A ha hz
    suffices h : ∀ x ∈ A, smallOnFiber G x 0 by
      simp [Set.eq_empty_of_forall_notMem
        (s := {x ∈ A | ¬ smallOnFiber G x 0}) (fun x hx ↦ hx.2 (h x hx.1))]
    intro x hx
    have hc : ContinuousAt (fun y ↦ ‖G (x.1,y)‖) x.2 :=
      (hg.continuous.comp (continuous_const.prodMk continuous_id)).norm.continuousAt
    refine ⟨1,one_pos,?_⟩
    filter_upwards [hc.eventually (gt_mem_nhds (a := 1) (by simp [hz x hx]))] with y hy
    simpa only [pow_zero,one_mul] using hy.le
  | succ k rec =>
    intro Z _ _ G hg A ha hz
    let A' := {x ∈ A | spaceD G x = 0}
    have hd := drop_dimension hf ih ha hg hz
    have hr := rec _ (spaceD G) (smooth_spaceD hg) A' (fun x hx ↦ ha x hx.1) (fun _ h ↦ h.2)
    apply measure_mono_null _ (measure_union_null hd hr)
    rintro _ ⟨x,⟨hx,hs⟩,rfl⟩
    by_cases h : spaceD G x = 0
    · right
      refine ⟨x, ⟨⟨hx,h⟩,fun hsmall ↦ hs ?_⟩, rfl⟩
      obtain ⟨C,hC,hb⟩ := one_more hg hsmall
      exact ⟨C,hC,by simpa [hz x hx] using hb⟩
    · left
      exact ⟨x,⟨hx,h⟩,rfl⟩

private theorem gap_estimate {a b t u v q C r : ℝ} (hab : a ≠ b)
    (hu : |u - t*a| ≤ |a-b|/3 * |t|)
    (hv : |v - b*t| ≤ |a-b|/3 * |t|)
    (hq : |q| ≤ C * r) (he : u = v + q) :
    |t| ≤ (3*C/|a-b|) * r := by
  have hpos := abs_pos.mpr (sub_ne_zero.mpr hab)
  have h : |(a-b)*t| ≤ |u - t*a| + |v - b*t| + |q| := by
    rw [show (a-b)*t = -(u - t*a) + (v-b*t) + q by rw [he]; ring]
    exact (abs_add_le _ _).trans (add_le_add_left (by
      have := abs_add_le (-(u-t*a)) (v-b*t)
      rwa [abs_neg] at this) _)
  rw [abs_mul] at h
  rw [div_mul_eq_mul_div, le_div_iff₀ hpos]
  linarith

omit [FiniteDimensional ℝ E] in
/-- Compare a space-time increment to the spatial increment followed by
the time increment. Strict differentiability bounds the second remainder. -/
private theorem time_estimate {w : ℝ → ℝ} {f : ℝ × E → ℝ} (hf : ContDiff ℝ ∞ f)
    {x : ℝ × E} (hx : wrong w f x) (k : ℕ) (h : smallOnFiber (spaceD f) x k) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ y in 𝓝 x, wrong w f y →
      ‖y.1-x.1‖ ≤ C * ‖y-x‖^(k+1) := by
  obtain ⟨he,hwd,b,hfd,hne⟩ := hx
  obtain ⟨C,hC,hb⟩ := one_more hf h
  let a := deriv w x.1
  have hpos : 0 < |a-b| := abs_pos.mpr (sub_ne_zero.mpr hne)
  have h1 := (hasDerivAt_iff_isLittleO.mp hwd.hasDerivAt).bound (div_pos hpos (by norm_num : (0:ℝ)<3))
  have h2 := (hf.contDiffAt.hasStrictFDerivAt hfd (by simp)).isLittleO.bound
      (div_pos hpos (by norm_num : (0:ℝ)<3))
  have ht : Tendsto (fun y : ℝ × E ↦ (y, (x.1,y.2))) (𝓝 x) (𝓝 (x,x)) :=
    (continuous_id.prodMk (continuous_const.prodMk continuous_snd)).tendsto x
  refine ⟨3*C/|a-b|, by positivity, ?_⟩
  filter_upwards [(continuous_fst.tendsto x).eventually h1,
    ht.eventually h2, (continuous_snd.tendsto x).eventually hb] with y hy hy' hz hyw
  have hb' : |f y - f (x.1,y.2) - b*(y.1-x.1)| ≤ |a-b|/3 * |y.1-x.1| := by
    simpa [Prod.norm_def,Real.norm_eq_abs, max_eq_left (abs_nonneg (y.1-x.1))] using hy'
  rw [Real.norm_eq_abs]
  refine gap_estimate (u := w y.1 - w x.1) (v := f y - f (x.1,y.2))
    (q := f (x.1,y.2) - f x) hne ?_ hb' ?_ ?_
  · simpa [a,Real.norm_eq_abs,smul_eq_mul] using hy
  · rw [← Real.norm_eq_abs]
    refine hz.trans ?_
    have hl : ‖y.2-x.2‖ ≤ ‖y-x‖ := (norm_snd_le (y-x))
    gcongr
  · rw [hyw.1,he]; ring

/-- Countably many bounds suffice to make the pointwise oscillation
estimate uniform on each bounded piece. No measurability of A is needed. -/
private theorem null_of_high_order {A : Set (ℝ × E)} {k : ℕ} (hk : finrank ℝ (ℝ × E) ≤ k)
    (ha : ∀ x ∈ A, ∃ C : ℝ, 0 < C ∧ ∀ᶠ y in 𝓝 x, y ∈ A →
        ‖y.1-x.1‖ ≤ C * ‖y-x‖^(k+1)) :
    volume (Prod.fst '' A) = 0 := by
  let B (m n l : ℕ) := {x ∈ A | ‖x‖ ≤ m ∧ ∀ y ∈ A, ‖y-x‖ < 1 / ((l : ℝ) + 1) →
    ‖y.1-x.1‖ ≤ (n : ℝ) * ‖y-x‖^(k+1)}
  have hc : A ⊆ ⋃ m, ⋃ n, ⋃ l, B m n l := by
    intro x hx
    obtain ⟨C,-,hb⟩ := ha x hx
    obtain ⟨m,hm⟩ := exists_nat_gt ‖x‖
    obtain ⟨n,hn⟩ := exists_nat_gt C
    obtain ⟨δ,hδ,hu⟩ := Metric.eventually_nhds_iff.mp hb
    obtain ⟨l,hl⟩ := exists_nat_one_div_lt hδ
    refine mem_iUnion.mpr ⟨m,mem_iUnion.mpr ⟨n,mem_iUnion.mpr ⟨l,hx,hm.le,?_⟩⟩⟩
    intro y hy hyx
    refine (hu (y := y) ?_ hy).trans (mul_le_mul_of_nonneg_right hn.le (by positivity))
    rw [dist_eq_norm]
    exact hyx.trans hl
  apply measure_mono_null (image_mono hc)
  simp_rw [image_iUnion]
  refine measure_iUnion_null fun m ↦ measure_iUnion_null fun n ↦ measure_iUnion_null fun l ↦ ?_
  have hbd : Bornology.IsBounded (B m n l) :=
    (isBounded_closedBall (x := (0 : ℝ × E)) (r := (m : ℝ))).subset (fun x hx ↦ by
      simpa [mem_closedBall] using hx.2.1)
  refine TauCeti.addHaar_image_eq_zero_of_oscillation_pow volume hbd
    (r := k) (by simpa using hk) ?_
  intro ε hε
  refine ⟨min (1 / ((l:ℝ)+1)) (ε / ((n:ℝ)+1)), by positivity, ?_⟩
  intro x hx y hy hyx
  refine (hx.2.2 y hy.1 (lt_min_iff.mp hyx).1).trans ?_
  have hsmall := (lt_div_iff₀ (by positivity : (0:ℝ) < (n:ℝ)+1)).mp (lt_min_iff.mp hyx).2
  have hle : (n:ℝ) * ‖y-x‖ ≤ ε := by linarith [norm_nonneg (y-x)]
  rw [pow_succ',← mul_assoc]
  exact mul_le_mul_of_nonneg_right hle (by positivity)

private theorem bad_null (w : ℝ → ℝ) (n : ℕ) :
    ∀ (E : Type u) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E],
      finrank ℝ E = n → ∀ f : ℝ × E → ℝ, ContDiff ℝ ∞ f →
      volume (Prod.fst '' {x | wrong w f x}) = 0 := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro E _ _ _ hn f hf
    have hlow : lower E w := fun K hk ↦ ih _ (hk.trans_eq hn) K rfl
    let A := {x | wrong w f x}
    let k := finrank ℝ (ℝ × E)
    have hz (x : ℝ × E) (hx : x ∈ A) : spaceD f x = 0 := by
      obtain ⟨-, -, a, ha, -⟩ := hx
      apply ContinuousLinearMap.ext
      intro v
      simp [spaceD, ha.fderiv]
    have hp := flat_on_piece hf hlow k _ (spaceD f) (smooth_spaceD hf) A (fun _ h ↦ h) hz
    have hq : volume (Prod.fst '' {x ∈ A | smallOnFiber (spaceD f) x k}) = 0 := by
      apply null_of_high_order (k := k) le_rfl
      intro x hx
      obtain ⟨C,hC,hb⟩ := time_estimate hf hx.1 k hx.2
      refine ⟨C,hC,?_⟩
      filter_upwards [hb] with y hy h
      exact hy h.1
    apply measure_mono_null _ (measure_union_null hp hq)
    rintro _ ⟨x,hx,rfl⟩
    by_cases hs : smallOnFiber (spaceD f) x k
    · exact Or.inr ⟨x,⟨hx,hs⟩,rfl⟩
    · exact Or.inl ⟨x,⟨hx,hs⟩,rfl⟩

/-- At almost every parameter at which a scalar function is differentiable,
every critical realization has the same time derivative. The exceptional
parameter set is uniform over the entire critical locus. -/
theorem ae_deriv_eq_of_critical {f : ℝ × E → ℝ} {U : Set (ℝ × E)} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) (w : ℝ → ℝ) :
    ∀ᵐ t : ℝ, DifferentiableAt ℝ w t → ∀ x : E, (t,x) ∈ U → f (t,x) = w t →
      ∀ a : ℝ, HasFDerivAt f (a • ContinuousLinearMap.fst ℝ ℝ E) (t,x) → deriv w t = a := by
  have h : volume (Prod.fst '' {x ∈ U | wrong w f x}) = 0 := by
    apply TauCeti.measure_image_null_of_locally_null (HereditarilyLindelofSpace.isLindelof _)
    intro x hx
    obtain ⟨g,hg,-,he⟩ := hf.exists_contDiff_eventuallyEq_of_finiteDimensional (hU.mem_nhds hx.1)
    refine ⟨{y | wrong w g y},?_,bad_null w _ E rfl g hg⟩
    filter_upwards [mem_nhdsWithin_of_mem_nhds (eventually_eventually_nhds.mpr he),
      self_mem_nhdsWithin] with y hy hy'
    change g =ᶠ[𝓝 y] f at hy
    obtain ⟨-, hyw,hdw,a,hfd,hne⟩ := hy'
    exact ⟨hy.eq_of_nhds.trans hyw,hdw,a,hfd.congr_of_eventuallyEq hy,hne⟩
  rw [ae_iff]
  apply measure_mono_null _ h
  intro t ht
  contrapose! ht
  rintro ⟨hd,x,hx,he,a,ha,hn⟩
  exact ht ⟨(t,x), ⟨hx,he,hd,a,ha,hn⟩,rfl⟩

/-- The realization may lie in any of countably many charts. Neither the
domain nor the dimension of a chart has to be uniform over the family. -/
theorem ae_deriv_eq_of_countable_critical {ι : Type*} [Countable ι]
    {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℝ (E i)]
    [∀ i, FiniteDimensional ℝ (E i)]
    {U : ∀ i, Set (ℝ × E i)} {f : ∀ i, ℝ × E i → ℝ}
    (hU : ∀ i, IsOpen (U i)) (hf : ∀ i, ContDiffOn ℝ ∞ (f i) (U i)) (w : ℝ → ℝ) :
    ∀ᵐ t : ℝ, ∀ i, DifferentiableAt ℝ w t → ∀ x : E i, (t,x) ∈ U i → f i (t,x) = w t →
      ∀ a : ℝ, HasFDerivAt (f i) (a • ContinuousLinearMap.fst ℝ ℝ (E i)) (t,x) →
        deriv w t = a :=
  ae_all_iff.mpr fun i ↦ ae_deriv_eq_of_critical (hU i) (hf i) w

end Grassmannian.Analysis.CriticalSelector

#print axioms Grassmannian.Analysis.CriticalSelector.ae_deriv_eq_of_critical

#print axioms Grassmannian.Analysis.CriticalSelector.ae_deriv_eq_of_countable_critical

