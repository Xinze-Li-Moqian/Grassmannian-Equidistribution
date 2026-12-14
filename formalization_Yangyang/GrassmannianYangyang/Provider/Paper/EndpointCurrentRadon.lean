module

public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.JointEndpointContinuity
import GrassmannianYangyang.Frozen.Paper.TransverseDisintegration
import GrassmannianYangyang.Frozen.Paper.UniformHyperbolicTracking
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Order.IntermediateValue

/-! # Radon property of the endpoint push -/

public noncomputable section

open Bundle Filter MeasureTheory Metric Module Set TauCeti
open scoped ContDiff ENNReal Manifold Topology TauCeti.MetricCInfty
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

local notation "Disk" => Metric.ball (0 : ℂ) 1
local notation "ClosedDisk" => Metric.closedBall (0 : ℂ) 1
local notation "Circle" => Metric.sphere (0 : ℂ) 1
local notation "EndPairs" => {q : ℂ × ℂ // ∃ a b : ℂ,
  ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
local notation "Paths" => C(ℝ, Disk)
local instance radonPathsMeasurable : MeasurableSpace Paths := borel Paths
local instance radonPathsBorel : BorelSpace Paths := ⟨rfl⟩

private def HasEnds (c : Paths) (x : EndPairs) : Prop :=
  ∃ a b : ℂ, Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
    Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val

private theorem circle_norm (a : Circle) : ‖a.val‖ = 1 := by
  simpa only [mem_sphere, dist_zero_right] using a.property

private def endPair (a b : Circle) (hne : a ≠ b) : EndPairs :=
  ⟨(a.val + b.val, a.val * b.val), a.val, b.val, circle_norm a, circle_norm b,
    fun he => hne (Subtype.ext he), rfl⟩

private theorem hasEnds_unique {c : Paths} {x y : EndPairs}
    (hx : HasEnds c x) (hy : HasEnds c y) : x = y := by
  obtain ⟨a, b, ha, hb, hx⟩ := hx
  obtain ⟨a', b', ha', hb', hy⟩ := hy
  have he₁ := tendsto_nhds_unique ha ha'
  have he₂ := tendsto_nhds_unique hb hb'
  exact Subtype.ext (hx.symm.trans (he₁ ▸ he₂ ▸ hy))

private theorem endpoint_coefficients_unit {a b : ℂ} {q : EndPairs}
    (hq : (a + b, a * b) = q.val) : ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b := by
  obtain ⟨c, d, hc, hd, hne, hcd⟩ := q.property
  have hs : a + b = c + d := congrArg Prod.fst (hq.trans hcd.symm)
  have hp : a * b = c * d := congrArg Prod.snd (hq.trans hcd.symm)
  have hr : (a - c) * (a - d) = 0 := by
    linear_combination a * hs - hp
  rcases mul_eq_zero.mp hr with h | h
  · have hac := sub_eq_zero.mp h
    have hbd : b = d := by linear_combination hs - hac
    exact ⟨hac.symm ▸ hc, hbd.symm ▸ hd, fun he => hne (hac.symm.trans (he.trans hbd))⟩
  · have had := sub_eq_zero.mp h
    have hbc : b = c := by linear_combination hs - had
    exact ⟨had.symm ▸ hd, hbc.symm ▸ hc, fun he => hne (hbc.symm.trans (he.symm.trans had))⟩

private theorem ends_locallyCompact : LocallyCompactSpace EndPairs := by
  let coeff (p : Circle × Circle) := (p.1.val + p.2.val, p.1.val * p.2.val)
  let C : Set (ℂ × ℂ) := range coeff
  have hc : Continuous coeff := by fun_prop
  let _ : CompactSpace C := isCompact_iff_compactSpace.mp (isCompact_range hc)
  let U : Set C := {x | x.val.1 ^ 2 ≠ 4 * x.val.2}
  have hU : IsOpen U := isOpen_ne_fun ((continuous_fst.comp continuous_subtypeVal).pow 2)
    (continuous_const.mul (continuous_snd.comp continuous_subtypeVal))
  let _ : LocallyCompactSpace U := hU.locallyCompactSpace
  have hC (q : EndPairs) : q.val ∈ C := by
    obtain ⟨a, b, ha, hb, _, hq⟩ := q.property
    exact ⟨(⟨a, by simpa only [mem_sphere, dist_zero_right] using ha⟩,
      ⟨b, by simpa only [mem_sphere, dist_zero_right] using hb⟩), hq⟩
  have hdist (q : EndPairs) : (⟨q.val, hC q⟩ : C) ∈ U := by
    obtain ⟨a, b, _, _, hab, hq⟩ := q.property
    intro h
    change q.val.1 ^ 2 = 4 * q.val.2 at h
    rw [← hq] at h
    have hz : (a - b) ^ 2 = 0 := by linear_combination h
    exact hab (sub_eq_zero.mp (sq_eq_zero_iff.mp hz))
  have hEnds (x : U) :
      ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = x.val.val := by
    obtain ⟨⟨a,b⟩, h⟩ := x.val.property
    change (a.val + b.val, a.val * b.val) = x.val.val at h
    refine ⟨a.val, b.val, circle_norm a, circle_norm b, ?_, h⟩
    intro heq
    have hp := Prod.mk.inj h
    apply x.property
    rw [← hp.1, ← hp.2, heq]
    ring
  let homeo : EndPairs ≃ₜ U :=
    { toFun := fun q ↦ ⟨⟨q.val, hC q⟩, hdist q⟩
      invFun := fun x ↦ ⟨x.val.val, hEnds x⟩
      left_inv := fun _ ↦ Subtype.ext rfl
      right_inv := fun _ ↦ Subtype.ext (Subtype.ext rfl)
      continuous_toFun := (continuous_subtypeVal.subtype_mk hC).subtype_mk hdist
      continuous_invFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk hEnds }
  exact homeo.isClosedEmbedding.locallyCompactSpace

private theorem compact_disk_norm {R : ℝ} (hR : R < 1) :
    IsCompact {z : Disk | ‖z.val‖ ≤ R} := by
  have hsub : Metric.closedBall (0 : ℂ) R ⊆ range (Subtype.val : Disk → ℂ) := by
    rw [Subtype.range_coe]
    exact closedBall_subset_ball hR
  have heq : {z : Disk | ‖z.val‖ ≤ R} = Subtype.val ⁻¹' Metric.closedBall (0 : ℂ) R := by
    ext z
    simp [mem_closedBall, dist_zero_right]
  rw [heq]
  exact Topology.IsInducing.subtypeVal.isCompact_preimage' (isCompact_closedBall 0 R) hsub

section Surface

universe u v

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]

private theorem lift_finite_on_ball (g : SmoothMetric B M) (p : C(Disk, M))
    (hp : IsCoveringMap p) (ν : FiniteMeasure (UnitSphere g)) (μ : Measure (Disk × UnitSphere g))
    (hμ : (endpointCurrent g p hp).1 ν μ) (S : Set Disk) (hS : IsCompact S) :
    μ (S ×ˢ (univ : Set (UnitSphere g))) < ⊤ := by
  choose W hWopen hWmem hWinj using hp.isLocalHomeomorph.isLocallyInjective
  obtain ⟨I, hI⟩ := hS.elim_finite_subcover W hWopen
    (fun x _ => mem_iUnion.mpr ⟨x, hWmem x⟩)
  have hsub : S ×ˢ (univ : Set (UnitSphere g)) ⊆
      ⋃ x ∈ I, W x ×ˢ (univ : Set (UnitSphere g)) := by
    intro q hq
    obtain ⟨x, hx, hqx⟩ := mem_iUnion₂.mp (hI hq.1)
    exact mem_iUnion₂.mpr ⟨x, hx, hqx, trivial⟩
  calc
    μ (S ×ˢ univ) ≤ μ (⋃ x ∈ I, W x ×ˢ univ) := measure_mono hsub
    _ ≤ ∑ x ∈ I, μ (W x ×ˢ univ) := measure_biUnion_finset_le _ _
    _ < ⊤ := by
      refine ENNReal.sum_lt_top.mpr fun x _ => ?_
      have heq : μ (W x ×ˢ univ) = ((μ.restrict (W x ×ˢ univ)).map Prod.snd) univ := by
        rw [Measure.map_apply measurable_snd MeasurableSet.univ, preimage_univ,
          Measure.restrict_apply_univ]
      rw [heq, hμ.2 (W x) (hWopen x) (hWinj x)]
      exact (Measure.restrict_apply_le _ _).trans_lt
        (measure_lt_top (ν : Measure (UnitSphere g)) univ)

private theorem endpoint_push_finite_on_compact (g : SmoothMetric B M)
    (p : C(Disk, M)) (hp : IsCoveringMap p) (ν : FiniteMeasure (UnitSphere g))
    (τ : Measure Paths) (hτ : (endpointCurrent g p hp).2.1 ν τ)
    (ends : Paths → EndPairs) (hends : Measurable ends) (hae : ∀ᵐ c ∂τ, HasEnds c (ends c))
    {K : Set EndPairs} (hK : IsCompact K) (R : ℝ) (hR : R < 1)
    (d : ℝ) (hd : 0 < d)
    (hvisit : ∀ (c : Paths) (v : UnitSphere g) (x : EndPairs), x ∈ K → HasEnds c x →
      (∀ t, p (c t) = baseProjection g (geodesicFlow g t v)) →
      ∃ s, ∀ t, |t - s| ≤ d → ‖(c t).val‖ ≤ R) :
    (τ.map ends) K < ⊤ := by
  obtain ⟨hfin, initial, hinit, hline, hlift⟩ := hτ
  let _ : SigmaFinite τ := hfin
  let S : Set Disk := {z | ‖z.val‖ ≤ R}
  have hS : IsCompact S := compact_disk_norm hR
  let Φ (q : Paths × ℝ) : Disk × UnitSphere g :=
    (q.1 q.2, geodesicFlow g q.2 (initial q.1))
  have hΦ : Measurable Φ := (continuous_fst.eval continuous_snd).measurable.prodMk
    ((geodesicFlow g).cont'.measurable.comp (measurable_snd.prodMk (hinit.comp measurable_fst)))
  let T : Set (Paths × ℝ) := Φ ⁻¹' (S ×ˢ univ)
  have hT : MeasurableSet T := hΦ (hS.measurableSet.prod MeasurableSet.univ)
  have htotal : (τ.prod (volume : Measure ℝ)) T < ⊤ := by
    change (τ.prod (volume : Measure ℝ)) (Φ ⁻¹' (S ×ˢ univ)) < ⊤
    rw [← Measure.map_apply hΦ (hS.measurableSet.prod MeasurableSet.univ)]
    exact lift_finite_on_ball g p hp ν _ hlift S hS
  let U := ends ⁻¹' K
  have hU : MeasurableSet U := hends hK.measurableSet
  have hlower : ∀ᵐ c ∂τ, U.indicator (fun _ => ENNReal.ofReal (2 * d)) c ≤
      (volume : Measure ℝ) (Prod.mk c ⁻¹' T) := by
    filter_upwards [hline, hae] with c hc hce
    by_cases hu : c ∈ U
    · rw [indicator_of_mem hu]
      obtain ⟨s, hs⟩ := hvisit c (initial c) (ends c) hu hce fun t => (hc t).1
      have hsub : Icc (s - d) (s + d) ⊆ Prod.mk c ⁻¹' T := by
        intro t ht
        exact ⟨hs t (abs_le.mpr ⟨by linarith [ht.1], by linarith [ht.2]⟩), trivial⟩
      have hlen : (volume : Measure ℝ) (Icc (s - d) (s + d)) = ENNReal.ofReal (2 * d) := by
        rw [Real.volume_Icc]
        congr 1
        ring
      exact hlen ▸ measure_mono hsub
    · rw [indicator_of_notMem hu]
      exact bot_le
  rw [Measure.prod_apply hT] at htotal
  have h := (lintegral_mono_ae hlower).trans_lt htotal
  rw [lintegral_indicator hU, lintegral_const, Measure.restrict_apply_univ] at h
  rw [Measure.map_apply hends hK.measurableSet]
  by_contra! hn
  change ⊤ ≤ τ U at hn
  rw [top_unique hn, ENNReal.mul_top (ENNReal.ofReal_pos.mpr (by positivity)).ne'] at h
  exact (lt_irrefl ⊤) h

end Surface

private def diskGap (z : ℂ) : ℝ := 1 - ‖z‖ ^ 2

private def hyperbolicDist (x y : Disk) : ℝ :=
  2 * Real.arsinh (‖x.val - y.val‖ / Real.sqrt (diskGap x.val * diskGap y.val))

private def diskOrigin : Disk := ⟨0, mem_ball_self zero_lt_one⟩

private theorem disk_norm_lt (x : Disk) : ‖x.val‖ < 1 := by
  simpa only [mem_ball, dist_zero_right] using x.property

private theorem gap_pos (x : Disk) : 0 < diskGap x.val := by
  unfold diskGap
  nlinarith [disk_norm_lt x, norm_nonneg x.val]

private theorem hyperbolicDist_nonneg (x y : Disk) : 0 ≤ hyperbolicDist x y := by
  refine mul_nonneg (by norm_num) ?_
  exact (Real.arsinh_nonneg_iff).mpr (div_nonneg (norm_nonneg _) (Real.sqrt_nonneg _))

private def scaledExp (x y : ℂ) : ℝ :=
  ‖x - y‖ + Real.sqrt (‖x - y‖ ^ 2 + diskGap x * diskGap y)

private theorem scaledExp_eq (x y : Disk) :
    scaledExp x.val y.val =
      Real.exp (hyperbolicDist x y / 2) * Real.sqrt (diskGap x.val) *
        Real.sqrt (diskGap y.val) := by
  let a := ‖x.val - y.val‖
  let b := diskGap x.val * diskGap y.val
  have hb : 0 < b := mul_pos (gap_pos x) (gap_pos y)
  have hs := Real.sqrt_pos.2 hb
  have hsq := Real.sq_sqrt hb.le
  have hr : 1 + (a / Real.sqrt b) ^ 2 = (a ^ 2 + b) / (Real.sqrt b) ^ 2 := by
    field_simp [hs.ne']
    nlinarith
  have he : Real.exp (Real.arsinh (a / Real.sqrt b)) =
      (a + Real.sqrt (a ^ 2 + b)) / Real.sqrt b := by
    rw [Real.exp_arsinh, hr, Real.sqrt_div (by positivity), Real.sqrt_sq hs.le, add_div]
  unfold hyperbolicDist
  rw [mul_div_cancel_left₀ _ (by norm_num : (2 : ℝ) ≠ 0), mul_assoc, ← Real.sqrt_mul (gap_pos x).le]
  change a + Real.sqrt (a ^ 2 + b) = Real.exp (Real.arsinh (a / Real.sqrt b)) * Real.sqrt b
  rw [he, div_mul_cancel₀ _ hs.ne']

private theorem scaledExp_boundary_right (x : ℂ) {y : ℂ} (hy : ‖y‖ = 1) :
    scaledExp x y = 2 * ‖x - y‖ := by
  unfold scaledExp diskGap
  rw [hy]
  norm_num [Real.sqrt_sq (norm_nonneg (x - y))]
  ring

private theorem scaledExp_boundary_left {x : ℂ} (hx : ‖x‖ = 1) (y : ℂ) :
    scaledExp x y = 2 * ‖x - y‖ := by
  unfold scaledExp diskGap
  rw [hx]
  norm_num [Real.sqrt_sq (norm_nonneg (x - y))]
  ring

private theorem disk_radial_bound (L : ℝ) : ∃ r : ℝ, 0 < r ∧ r < 1 ∧
    ∀ x : Disk, hyperbolicDist diskOrigin x ≤ L → ‖x.val‖ ≤ r := by
  let X := Real.exp L
  have hX : 0 < X := Real.exp_pos _
  let r := max (1 / 2 : ℝ) ((X - 1) / (X + 1))
  have hp : 0 < r := (by norm_num : (0 : ℝ) < 1 / 2).trans_le (le_max_left _ _)
  have hlt : r < 1 := max_lt (by norm_num) ((div_lt_iff₀ (by positivity)).mpr (by linarith))
  refine ⟨r, hp, hlt, fun x hx => ?_⟩
  have he := scaledExp_eq diskOrigin x
  have h₀ : diskGap (diskOrigin : Disk).val = 1 := by simp [diskOrigin, diskGap]
  have hA : scaledExp (0 : ℂ) x.val = ‖x.val‖ + 1 := by
    unfold scaledExp diskGap
    rw [zero_sub, norm_neg, norm_zero]
    norm_num
  change scaledExp (0 : ℂ) x.val = _ at he
  rw [h₀, Real.sqrt_one, mul_one, hA] at he
  have heSq : (‖x.val‖ + 1)^2 = Real.exp (hyperbolicDist diskOrigin x) * (1 - ‖x.val‖^2) := by
    rw [he, mul_pow, Real.sq_sqrt (gap_pos x).le, ← Real.exp_natCast_mul]
    congr 2
    ring
  have hbound : (‖x.val‖ + 1)^2 ≤ X * (1 - ‖x.val‖ ^ 2) :=
    heSq.le.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr hx) (gap_pos x).le)
  have hfac : (‖x.val‖ + 1) * (‖x.val‖ + 1) ≤
      (‖x.val‖ + 1) * (X * (1 - ‖x.val‖)) := by
    convert hbound using 1 <;> ring
  have hb' := le_of_mul_le_mul_left hfac (by positivity : 0 < ‖x.val‖ + 1)
  exact ((le_div_iff₀ (by positivity : 0 < X + 1)).2 (by nlinarith)).trans (le_max_right _ _)

private theorem line_scaledExp_multiplicative (line : C(ℝ, Disk))
    (hline : ∀ s t, hyperbolicDist (line s) (line t) = |t - s|) (t : ℝ) :
    (fun s : ℝ => scaledExp (line (t - s)).val (line t).val *
      scaledExp (line t).val (line (t + s)).val)
    =ᶠ[atTop] fun s : ℝ => scaledExp (line (t - s)).val (line (t + s)).val *
      diskGap (line t).val := by
  filter_upwards [eventually_ge_atTop (0 : ℝ)] with s hs
  let x := line (t - s)
  let z := line t
  let y := line (t + s)
  change scaledExp x.val z.val * scaledExp z.val y.val =
    scaledExp x.val y.val * diskGap z.val
  rw [scaledExp_eq, scaledExp_eq, scaledExp_eq]
  have hxz : hyperbolicDist x z = s := by
    change hyperbolicDist (line (t - s)) (line t) = _
    rw [hline, show t - (t - s) = s by ring, abs_of_nonneg hs]
  have hzy : hyperbolicDist z y = s := by
    change hyperbolicDist (line t) (line (t + s)) = _
    rw [hline, show t + s - t = s by ring, abs_of_nonneg hs]
  have hxy : hyperbolicDist x y = s + s := by
    change hyperbolicDist (line (t - s)) (line (t + s)) = _
    rw [hline, show t + s - (t - s) = s + s by ring, abs_of_nonneg (add_nonneg hs hs)]
  have hsum : hyperbolicDist x z / 2 + hyperbolicDist z y / 2 =
      hyperbolicDist x y / 2 := by rw [hxz, hzy, hxy]; ring
  rw [← hsum, Real.exp_add]
  calc
    _ = Real.exp (hyperbolicDist x z / 2) * Real.exp (hyperbolicDist z y / 2) *
      Real.sqrt (diskGap x.val) * Real.sqrt (diskGap y.val) * (Real.sqrt (diskGap z.val)) ^ 2 := by
      ring
    _ = _ := by rw [Real.sq_sqrt (gap_pos z).le]

private theorem scaledExp_tendsto {A : Type*} {l : Filter A}
    {x y : A → ℂ} {a b : ℂ} (hx : Tendsto x l (𝓝 a)) (hy : Tendsto y l (𝓝 b)) :
    Tendsto (fun t => scaledExp (x t) (y t)) l (𝓝 (scaledExp a b)) := by
  have hdiff : Tendsto (fun t => ‖x t - y t‖) l (𝓝 ‖a - b‖) := (hx.sub hy).norm
  have hgap (z : A → ℂ) (c : ℂ) (hz : Tendsto z l (𝓝 c)) :
      Tendsto (fun t => diskGap (z t)) l (𝓝 (diskGap c)) := by
    unfold diskGap
    exact (tendsto_const_nhds (x := (1 : ℝ))).sub (hz.norm.pow 2)
  have H : Tendsto (fun t => ‖x t - y t‖ ^ 2 + diskGap (x t) * diskGap (y t)) l
      (𝓝 (‖a - b‖ ^ 2 + diskGap a * diskGap b)) :=
    (hdiff.pow 2).add ((hgap x a hx).mul (hgap y b hy))
  have hroot := (Real.continuous_sqrt.tendsto (‖a - b‖ ^ 2 + diskGap a * diskGap b)).comp H
  exact hdiff.add hroot

/-- The exponential distance relation on finite segments passes to the ideal ends. -/
private theorem line_boundary_identity (line : C(ℝ, Disk))
    (hline : ∀ s t, hyperbolicDist (line s) (line t) = |t - s|)
    {a b : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1)
    (hleft : Tendsto (fun t => (line t).val) atBot (𝓝 a))
    (hright : Tendsto (fun t => (line t).val) atTop (𝓝 b)) (t : ℝ) :
    2 * (‖(line t).val - a‖ * ‖(line t).val - b‖) = ‖a - b‖ * diskGap (line t).val := by
  have hL : Tendsto (fun s : ℝ => (line (t - s)).val) atTop (𝓝 a) := by
    have hshift : Tendsto (fun s : ℝ => t + -s) atTop atBot :=
      tendsto_atBot_add_const_left atTop t tendsto_neg_atTop_atBot
    have h := hleft.comp hshift
    exact h.congr (fun s => congrArg (fun w => (line w).val) (sub_eq_add_neg t s).symm)
  have hR : Tendsto (fun s : ℝ => (line (t + s)).val) atTop (𝓝 b) :=
    hright.comp (atTop.tendsto_atTop_add_const_left t tendsto_id)
  let z := line t
  have hz : Tendsto (fun _ : ℝ => z.val) atTop (𝓝 z.val) := tendsto_const_nhds
  have hw₁ := scaledExp_tendsto hL hz
  have hw₂ := scaledExp_tendsto hz hR
  have hw₃ := scaledExp_tendsto hL hR
  have he := line_scaledExp_multiplicative line hline t
  have h : scaledExp a z.val * scaledExp z.val b = scaledExp a b * diskGap z.val :=
    tendsto_nhds_unique_of_eventuallyEq (hw₁.mul hw₂) (hw₃.mul_const _) he
  rw [scaledExp_boundary_left ha, scaledExp_boundary_right _ hb,
    scaledExp_boundary_right _ hb, norm_sub_rev a z.val] at h
  nlinarith only [h]

private theorem normalized_line_visits (line : C(ℝ, Disk))
    (hline : ∀ s t, hyperbolicDist (line s) (line t) = |t - s|)
    {a b : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b)
    (hleft : Tendsto (fun t => (line t).val) atBot (𝓝 a))
    (hright : Tendsto (fun t => (line t).val) atTop (𝓝 b)) :
    ∃ t, ‖(line t).val‖ ^ 2 ≤ 1 - ‖a - b‖ ^ 2 / 4 := by
  let F : ℝ → ℝ := fun t => ‖(line t).val - a‖
  let G : ℝ → ℝ := fun t => ‖(line t).val - b‖
  have hcont : Continuous (fun t => (line t).val) := continuous_subtypeVal.comp line.continuous
  have hF : Continuous F := (hcont.sub continuous_const).norm
  have hG : Continuous G := (hcont.sub continuous_const).norm
  have hpos : 0 < ‖a - b‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hab)
  have hb₁ : Tendsto F atBot (𝓝 0) := by
    simpa only [F, sub_self, norm_zero] using (hleft.sub_const a).norm
  have hb₂ : Tendsto G atBot (𝓝 ‖a - b‖) := (hleft.sub_const b).norm
  have ht₁ : Tendsto F atTop (𝓝 ‖a - b‖) := by
    simpa only [norm_sub_rev b a] using (hright.sub_const a).norm
  have ht₂ : Tendsto G atTop (𝓝 0) := by
    simpa only [G, sub_self, norm_zero] using (hright.sub_const b).norm
  obtain ⟨t, ht⟩ := intermediate_value_univ₂_eventually₂ hF hG
    ((hb₁.eventually_lt hb₂ hpos).mono fun _ h => h.le)
    ((ht₂.eventually_lt ht₁ hpos).mono fun _ h => h.le)
  have hz := line_boundary_identity line hline ha hb hleft hright t
  change ‖(line t).val - a‖ = ‖(line t).val - b‖ at ht
  have hsum : ‖a - b‖ ≤ ‖(line t).val - a‖ + ‖(line t).val - b‖ := by
    simpa only [dist_eq_norm, norm_sub_rev a (line t).val] using
      dist_triangle a (line t).val b
  have hab2 : ‖a - b‖ ≤ 2 := by
    calc
      ‖a - b‖ ≤ ‖a‖ + ‖b‖ := norm_sub_le _ _
      _ = 2 := by rw [ha, hb]; norm_num
  rw [ht] at hz hsum
  have hgap := gap_pos (line t)
  have hsq : ‖a - b‖ ^ 2 ≤ (2 * ‖(line t).val - b‖) ^ 2 :=
    sq_le_sq' (by linarith [norm_nonneg (a - b), norm_nonneg ((line t).val - b)])
      (by linarith)
  have hcalc : (2 * ‖(line t).val - b‖) ^ 2 ≤ 4 * diskGap (line t).val := by
    have hp := mul_le_mul_of_nonneg_right hab2 hgap.le
    nlinarith only [hz, hp]
  have h := hsq.trans hcalc
  exact ⟨t, by unfold diskGap at h; linarith⟩

private def separation (x : EndPairs) : ℝ := Real.sqrt ‖x.val.1 ^ 2 - 4 * x.val.2‖

private theorem separation_eq {q : EndPairs} {a b : ℂ}
    (hq : (a + b, a * b) = q.val) : separation q = ‖a - b‖ := by
  unfold separation
  rw [← hq]
  change Real.sqrt ‖(a + b)^2 - 4 * (a * b)‖ = _
  rw [show (a + b)^2 - 4 * (a * b) = (a - b)^2 by ring, norm_pow]
  exact Real.sqrt_sq (norm_nonneg _)

private theorem compact_separation {K : Set EndPairs} (hK : IsCompact K) :
    ∃ η : ℝ, 0 < η ∧ ∀ x ∈ K, η ≤ separation x := by
  by_cases hne : K.Nonempty
  · have hc : Continuous separation := by unfold separation; fun_prop
    obtain ⟨x, _, hx⟩ := hK.exists_isMinOn hne hc.continuousOn
    have hpos : 0 < separation x := by
      obtain ⟨a, b, _, _, hab, h⟩ := x.property
      rw [separation_eq h]
      exact norm_pos_iff.mpr (sub_ne_zero.mpr hab)
    exact ⟨separation x, hpos, hx⟩
  · exact ⟨1, zero_lt_one, fun x hx => False.elim (hne ⟨x, hx⟩)⟩

private theorem continuous_hyperbolicDist_zero :
    Continuous (fun x : Disk => hyperbolicDist diskOrigin x) := by
  unfold hyperbolicDist diskGap
  have hz : Continuous fun x : Disk => ‖(diskOrigin : Disk).val - x.val‖ :=
    (continuous_const.sub continuous_subtypeVal).norm
  have hw : Continuous (fun x : Disk => Real.sqrt
      ((1 - ‖(diskOrigin : Disk).val‖ ^ 2) * (1 - ‖x.val‖ ^ 2))) := by fun_prop
  exact continuous_const.mul (Real.continuous_arsinh.comp (hz.div hw fun x =>
    (Real.sqrt_pos.2 (mul_pos (gap_pos diskOrigin) (gap_pos x))).ne'))

private theorem uniform_compact_visits {V : Type*} (lifted : Paths → V → Prop)
    (L D : ℝ) (hL : 0 ≤ L)
    (htri : ∀ x y z : Disk, hyperbolicDist x z ≤ hyperbolicDist x y + hyperbolicDist y z)
    (htrack : ∀ c v, lifted c v →
      (∀ s t, hyperbolicDist (c s) (c t) ≤ L * |t - s|) ∧
      ∃ (a b : Circle), a ≠ b ∧
        Tendsto (fun t => (c t).val) atBot (𝓝 a.val) ∧
        Tendsto (fun t => (c t).val) atTop (𝓝 b.val) ∧
        ∃ line : Paths, (∀ s t, hyperbolicDist (line s) (line t) = |t - s|) ∧
          Tendsto (fun t => (line t).val) atBot (𝓝 a.val) ∧
          Tendsto (fun t => (line t).val) atTop (𝓝 b.val) ∧
          ∀ t, ∃ s, hyperbolicDist (line t) (c s) ≤ D) :
    ∀ K : Set EndPairs, IsCompact K → ∃ r R : ℝ, 0 < r ∧ r < R ∧ R < 1 ∧
      ∀ (c : Paths) (v : V) (x : EndPairs), x ∈ K → HasEnds c x → lifted c v →
        ∃ t₀, ‖(c t₀).val‖ ≤ r ∧ ∀ t, |t - t₀| ≤ 1 → ‖(c t).val‖ ≤ R := by
  intro K hK
  obtain ⟨η, hη, hsep⟩ := compact_separation hK
  let r₀ := Real.sqrt (1 - η^2 / 4)
  have hr₀ : r₀ < 1 := (Real.sqrt_lt' zero_lt_one).2 (by nlinarith [sq_pos_of_pos hη])
  obtain ⟨A, hA⟩ := (compact_disk_norm hr₀).exists_bound_of_continuousOn
    continuous_hyperbolicDist_zero.continuousOn
  obtain ⟨r, hr, hr', hrball⟩ := disk_radial_bound (A + D)
  obtain ⟨R₀, _, hR₀, hRball⟩ := disk_radial_bound (A + D + L)
  let R := (max r R₀ + 1) / 2
  have hrr : r < R := by
    have hm := max_lt hr' hR₀
    have hle := le_max_left r R₀
    dsimp [R]
    linarith
  have hR : R < 1 := by dsimp [R]; linarith [max_lt hr' hR₀]
  refine ⟨r, R, hr, hrr, hR, ?_⟩
  intro c v x hx he hline
  obtain ⟨hspeed, a, b, hab, hca, hcb, line, hl, hla, hlb, hmatch⟩ := htrack c v hline
  have hend : HasEnds c (endPair a b hab) := ⟨a.val, b.val, hca, hcb, rfl⟩
  have hcoef := hasEnds_unique hend he
  have hsep' : η ≤ ‖a.val - b.val‖ :=
    (hsep x hx).trans_eq (separation_eq (congrArg Subtype.val hcoef))
  obtain ⟨t, ht⟩ := normalized_line_visits line hl (circle_norm a) (circle_norm b)
    (fun heq => hab (Subtype.ext heq)) hla hlb
  have hsquare : η ^ 2 ≤ ‖a.val - b.val‖ ^ 2 :=
    sq_le_sq' (by linarith [norm_nonneg (a.val - b.val)]) hsep'
  have hb : ‖(line t).val‖ ≤ r₀ :=
    Real.le_sqrt_of_sq_le (by linarith only [ht, hsquare])
  have hAb : hyperbolicDist diskOrigin (line t) ≤ A :=
    (le_abs_self _).trans (by simpa only [Real.norm_eq_abs] using hA (line t) hb)
  obtain ⟨s, hs⟩ := hmatch t
  have hds : hyperbolicDist diskOrigin (c s) ≤ A + D :=
    (htri _ (line t) _).trans (add_le_add hAb hs)
  refine ⟨s, hrball _ hds, fun w hw => ?_⟩
  have hdw : hyperbolicDist diskOrigin (c w) ≤ A + D + L :=
    (htri _ (c s) _).trans (add_le_add hds ((hspeed s w).trans
      (by simpa only [mul_one] using mul_le_mul_of_nonneg_left hw hL)))
  apply (hRball _ hdw).trans
  have hm := max_lt hr' hR₀
  have hle := le_max_right r R₀
  dsimp [R]
  linarith

private def diskIncl (z : Disk) : ClosedDisk := ⟨z.val, ball_subset_closedBall z.property⟩

private def circleIncl (z : Circle) : ClosedDisk :=
  ⟨z.val, sphere_subset_closedBall z.property⟩

private theorem hasEnds_deck_shift (D : ClosedDisk ≃ₜ ClosedDisk) (B : Circle ≃ₜ Circle)
    (A : EndPairs ≃ₜ EndPairs)
    (hB : ∀ z : Circle, (D (circleIncl z)).val = (B z).val)
    (hA : ∀ (a b : Circle) (q : EndPairs), q.val = (a.val + b.val, a.val * b.val) →
      (A q).val = ((B a).val + (B b).val, (B a).val * (B b).val))
    (c c' : Paths) (q : EndPairs) (hends : HasEnds c q)
    (s : ℝ) (htr : ∀ t, diskIncl (c' t) = D (diskIncl (c (t + s)))) :
    HasEnds c' (A q) := by
  obtain ⟨a, b, ha, hb, hcoef⟩ := hends
  obtain ⟨h₁, h₂, _⟩ := endpoint_coefficients_unit hcoef
  let a₀ : Circle := ⟨a, by rwa [mem_sphere, dist_zero_right]⟩
  let b₀ : Circle := ⟨b, by rwa [mem_sphere, dist_zero_right]⟩
  have ha' : Tendsto (fun t => diskIncl (c t)) atBot (𝓝 (circleIncl a₀)) :=
    tendsto_subtype_rng.mpr ha
  have hb' : Tendsto (fun t => diskIncl (c t)) atTop (𝓝 (circleIncl b₀)) :=
    tendsto_subtype_rng.mpr hb
  have hTr₁ := (D.continuous.continuousAt.tendsto.comp ha').comp
    (atBot.tendsto_atBot_add_const_right s tendsto_id)
  have hTr₂ := (D.continuous.continuousAt.tendsto.comp hb').comp
    (atTop.tendsto_atTop_add_const_right s tendsto_id)
  have hca : Tendsto (fun t => diskIncl (c' t)) atBot (𝓝 (D (circleIncl a₀))) :=
    hTr₁.congr (fun t => (htr t).symm)
  have hcb : Tendsto (fun t => diskIncl (c' t)) atTop (𝓝 (D (circleIncl b₀))) :=
    hTr₂.congr (fun t => (htr t).symm)
  refine ⟨(B a₀).val, (B b₀).val, ?_, ?_, (hA a₀ b₀ q hcoef.symm).symm⟩
  · rw [← hB]
    exact tendsto_subtype_rng.mp hca
  · rw [← hB]
    exact tendsto_subtype_rng.mp hcb

private theorem endpoint_push_invariant (D : ClosedDisk ≃ₜ ClosedDisk) (B : Circle ≃ₜ Circle)
    (A : EndPairs ≃ₜ EndPairs)
    (hB : ∀ z : Circle, (D (circleIncl z)).val = (B z).val)
    (hA : ∀ (a b : Circle) (q : EndPairs), q.val = (a.val + b.val, a.val * b.val) →
      (A q).val = ((B a).val + (B b).val, (B a).val * (B b).val))
    (τ : Measure Paths) (ends : Paths → EndPairs) (hends : Measurable ends)
    (hae : ∀ᵐ c ∂τ, HasEnds c (ends c)) (tr : Paths → Paths)
    (htr : Measurable tr) (hpres : τ.map tr = τ)
    (heq : ∀ᵐ c ∂τ, ∃ s, ∀ t, diskIncl (tr c t) = D (diskIncl (c (t + s)))) :
    (τ.map ends).map A = τ.map ends := by
  have hpres' : MeasurePreserving tr τ τ := ⟨htr, hpres⟩
  have hgood : (A ∘ ends) =ᵐ[τ] (ends ∘ tr) := by
    filter_upwards [hae, hpres'.quasiMeasurePreserving.ae hae, heq] with c hc htc h
    obtain ⟨s, hs⟩ := h
    exact hasEnds_unique (hasEnds_deck_shift D B A hB hA c (tr c) (ends c) hc s hs) htc
  rw [Measure.map_map A.continuous.measurable hends, Measure.map_congr hgood,
    ← Measure.map_map hends htr, hpres]

section Construction

universe u v

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]

private abbrev Incidence (g : SmoothMetric B M) (p : C(Disk, M)) :=
  {z : Disk × UnitSphere g // p z.1 = baseProjection g z.2}

private def defaultEnds : EndPairs :=
  endPair ⟨1, by simp⟩ ⟨-1, by simp⟩ (by
    intro ha
    have h := congrArg (fun c : Circle => c.val.re) ha
    norm_num at h)

private theorem measurable_endpoint_map (g : SmoothMetric B M) (p : C(Disk, M))
    (hp : IsCoveringMap p) (ν : FiniteMeasure (UnitSphere g))
    (τ : Measure Paths) (hτ : (endpointCurrent g p hp).2.1 ν τ)
    (F : C(Incidence g p, EndPairs))
    (hF : ∀ z (c : Paths), c 0 = z.val.1 →
      (∀ t, p (c t) = baseProjection g (geodesicFlow g t z.val.2)) →
      HasEnds c (F z)) :
    ∃ ends : Paths → EndPairs, Measurable ends ∧ ∀ᵐ c ∂τ, HasEnds c (ends c) := by
  classical
  obtain ⟨_, initial, hinit, hline, _⟩ := hτ
  let S : Set Paths := {c | p (c 0) = baseProjection g (initial c)}
  have hS : MeasurableSet S := measurableSet_eq_fun
    (p.continuous.measurable.comp (continuous_eval_const 0).measurable)
    ((baseProjection g).continuous.measurable.comp hinit)
  let Φ (c : S) : Incidence g p := ⟨(c.val 0, initial c.val), c.property⟩
  have hΦ : Measurable Φ :=
    ((((continuous_eval_const 0).measurable.comp measurable_subtypeVal).prodMk
      (hinit.comp measurable_subtypeVal))).subtype_mk
  let ends (c : Paths) := if h : c ∈ S then F (Φ ⟨c, h⟩) else defaultEnds
  have hm : Measurable ends := Measurable.dite (F.continuous.measurable.comp hΦ) measurable_const hS
  refine ⟨ends, hm, ?_⟩
  filter_upwards [hline] with c hc
  have hmem : c ∈ S := by
    have he := (hc 0).1
    rwa [(geodesicFlow g).map_zero_apply] at he
  have he : ends c = F (Φ ⟨c, hmem⟩) := dite_eq_left hmem
  rw [he]
  exact hF (Φ ⟨c, hmem⟩) c rfl (fun t => (hc t).1)

variable [Fact (finrank ℝ B = 2)] [ConnectedSpace M]

private theorem continuous_endpoints (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M)
    [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]
    (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (hproj : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
    (hdist :
      letI : RiemannianBundle (fun x : UniversalCover o => TangentSpace 𝓘(ℝ, B) x) :=
        ⟨(h.universalCover o).toRiemannianMetric⟩
      ∀ x y : UniversalCover o, Manifold.riemannianEDist 𝓘(ℝ, B) x y =
        ENNReal.ofReal (hyperbolicDist (e x) (e y))) :
    ∃ F : C(Incidence g p, EndPairs), ∀ z (c : Paths), c 0 = z.val.1 →
      (∀ t, p (c t) = baseProjection g (geodesicFlow g t z.val.2)) → HasEnds c (F z) := by
  let p₀ : Disk → M := fun z => UniversalCover.proj (e.symm z)
  have h₀ (z : Disk) : p₀ z = p z := by
    simpa only [p₀, e.apply_symm_apply] using (hproj (e.symm z)).symm
  obtain ⟨endpoint, hep⟩ := jointEndpointContinuity o h g e hdist
  let init (z : Incidence g p) :
      {x : SmoothMetric B M × (Disk × UnitSphere g) //
        NoConjugatePoints x.1 ∧ p₀ x.2.1 = baseProjection g x.2.2} :=
    ⟨(g, z.val), hg, (h₀ z.val.1).trans z.property⟩
  have hc : Continuous init := (continuous_const.prodMk continuous_subtypeVal).subtype_mk _
  let ord (z : Incidence g p) := endpoint (init z)
  have hord : Continuous ord := endpoint.continuous.comp hc
  let F : C(Incidence g p, EndPairs) :=
    ⟨fun z => endPair (ord z).val.1 (ord z).val.2 (ord z).property, by
      apply Continuous.subtype_mk
      have h₁ : Continuous fun z => ((ord z).val.1 : ℂ) :=
        continuous_subtypeVal.comp (continuous_fst.comp (continuous_subtypeVal.comp hord))
      have h₂ : Continuous fun z => ((ord z).val.2 : ℂ) :=
        continuous_subtypeVal.comp (continuous_snd.comp (continuous_subtypeVal.comp hord))
      exact (h₁.add h₂).prodMk (h₁.mul h₂)⟩
  refine ⟨F, ?_⟩
  intro z c hz hpath
  obtain ⟨c', hc'₀, hc', ha, hb⟩ := hep (init z)
  have hcomp : p ∘ c = p ∘ c' := by
    funext t
    change p (c t) = p (c' t)
    rw [hpath, ← h₀]
    have hrad : radial g g z.val.2 = z.val.2 :=
      GrassmannianEquidistribution.SmoothMetric.radial_self g z.val.2
    have he := hc' t
    change p₀ (c' t) = baseProjection g (geodesicFlow g t (radial g g z.val.2)) at he
    simpa only [hrad] using he.symm
  have he : c = c' := ContinuousMap.coe_injective
    (hp.eq_of_comp_eq c.continuous c'.continuous hcomp 0 (hz.trans hc'₀.symm))
  subst c
  exact ⟨(ord z).val.1.val, (ord z).val.2.val, ha, hb, rfl⟩

end Construction

section Assembly

universe u v

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]

private abbrev LiftedLine (g : SmoothMetric B M) (p : C(Disk, M))
    (c : Paths) (v : UnitSphere g) : Prop :=
  ∀ t, p (c t) = baseProjection g (geodesicFlow g t v)

private abbrev CompactVisits (g : SmoothMetric B M) (p : C(Disk, M)) : Prop :=
  ∀ K : Set EndPairs, IsCompact K → ∃ r R : ℝ, 0 < r ∧ r < R ∧ R < 1 ∧
    ∀ (c : Paths) (v : UnitSphere g) (x : EndPairs), x ∈ K → HasEnds c x → LiftedLine g p c v →
      ∃ t₀, ‖(c t₀).val‖ ≤ r ∧ ∀ t, |t - t₀| ≤ 1 → ‖(c t).val‖ ≤ R

private abbrev IsAuxiliaryDisk (h : SmoothMetric B M) (o : M)
    (e : UniversalCover o ≃ₜ Disk) : Prop :=
  letI : RiemannianBundle (fun x : UniversalCover o => TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  ∀ x y : UniversalCover o, Manifold.riemannianEDist 𝓘(ℝ, B) x y =
    ENNReal.ofReal (hyperbolicDist (e x) (e y))

private theorem surface_compact_visits (g h : SmoothMetric B M) (hg : NoConjugatePoints g)
    (o : M) (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M))
    (hproj : ∀ x : UniversalCover o, p (e x) = UniversalCover.proj x)
    (hdist : IsAuxiliaryDisk h o e) : CompactVisits g p := by
  let _ : RiemannianBundle (fun x : UniversalCover o => TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  have htri (x y z : Disk) : hyperbolicDist x z ≤ hyperbolicDist x y + hyperbolicDist y z := by
    have hle := Manifold.riemannianEDist_triangle (I := 𝓘(ℝ, B))
      (x := e.symm x) (y := e.symm y) (z := e.symm z)
    simp only [hdist, e.apply_symm_apply] at hle
    rw [← ENNReal.ofReal_add (hyperbolicDist_nonneg x y) (hyperbolicDist_nonneg y z)] at hle
    exact (ENNReal.ofReal_le_ofReal_iff
      (add_nonneg (hyperbolicDist_nonneg x y) (hyperbolicDist_nonneg y z))).mp hle
  have hSeq : Tendsto (fun _ : ℕ => g) atTop (𝓝 g) := tendsto_const_nhds
  obtain ⟨L, d, hL, _, _, htrack⟩ :=
    uniformHyperbolicTracking o h g (fun _ => g) hg (fun _ => hg) hSeq e hdist
  apply uniform_compact_visits (LiftedLine g p) L (92 * L ^ 2 * d)
    (zero_le_one.trans hL) htri
  intro c v hc
  have hc' (t : ℝ) : UniversalCover.proj (e.symm (c t)) =
      baseProjection g (geodesicFlow g t v) := by
    rw [← hproj, e.apply_symm_apply, hc]
  obtain ⟨hsp, a, b, hab, ha, hb, hline, _⟩ := htrack g (mem_insert g _) v c hc'
  obtain ⟨line, hl, hla, hlb, _, hmatch⟩ := hline
  exact ⟨fun s t => (hsp s t).2, a, b, hab, ha, hb, line, hl, hla, hlb, hmatch⟩

omit [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
private def restrictDeck (o : M) (e : UniversalCover o ≃ₜ Disk)
    (deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk))
    (hdeck : ∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
      (deck δ (diskIncl (e x))).val = (e (δ • x)).val) :
    {d : FundamentalGroup M o →* (Disk ≃ₜ Disk) //
      (∀ (δ : FundamentalGroup M o) (x : UniversalCover o), d δ (e x) = e (δ • x)) ∧
      ∀ (δ : FundamentalGroup M o) (z : Disk), diskIncl (d δ z) = deck δ (diskIncl z)} := by
  have hmem (δ : FundamentalGroup M o) (z : Disk) : (deck δ (diskIncl z)).val ∈ Disk := by
    have h := hdeck δ (e.symm z)
    rw [e.apply_symm_apply] at h
    rw [h]
    exact (e (δ • e.symm z)).property
  let f (δ : FundamentalGroup M o) : Disk ≃ₜ Disk :=
    { toFun := fun z => ⟨(deck δ (diskIncl z)).val, hmem δ z⟩
      invFun := fun z => ⟨(deck δ⁻¹ (diskIncl z)).val, hmem δ⁻¹ z⟩
      left_inv := fun z => Subtype.ext <| by
        change (deck δ⁻¹ (deck δ (diskIncl z))).val = z.val
        have he : deck δ⁻¹ (deck δ (diskIncl z)) = deck (δ⁻¹ * δ) (diskIncl z) := by
          rw [map_mul]; rfl
        rw [he, inv_mul_cancel, map_one]; rfl
      right_inv := fun z => Subtype.ext <| by
        change (deck δ (deck δ⁻¹ (diskIncl z))).val = z.val
        have he : deck δ (deck δ⁻¹ (diskIncl z)) = deck (δ * δ⁻¹) (diskIncl z) := by
          rw [map_mul]; rfl
        rw [he, mul_inv_cancel, map_one]; rfl
      continuous_toFun := ((continuous_subtypeVal.comp (deck δ).continuous).comp
        (continuous_subtypeVal.subtype_mk _)).subtype_mk _
      continuous_invFun := ((continuous_subtypeVal.comp (deck δ⁻¹).continuous).comp
        (continuous_subtypeVal.subtype_mk _)).subtype_mk _ }
  refine ⟨⟨⟨f, ?_⟩, ?_⟩, fun δ x => Subtype.ext (hdeck δ x), fun δ z => rfl⟩
  · ext z
    simp [f, diskIncl]
  · intro δ₁ δ₂
    ext z
    simp [f, diskIncl, map_mul]

omit [Fact (finrank ℝ B = 2)] [ConnectedSpace M]
  [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M] in
private theorem endpoint_push_regular (g : SmoothMetric B M) (p : C(Disk, M))
    (hp : IsCoveringMap p) (ν : FiniteMeasure (UnitSphere g))
    (τ : Measure Paths) (hτ : (endpointCurrent g p hp).2.1 ν τ)
    (ends : Paths → EndPairs) (hends : Measurable ends) (hae : ∀ᵐ c ∂τ, HasEnds c (ends c))
    (hvisits : CompactVisits g p) : (τ.map ends).Regular := by
  let _ : LocallyCompactSpace EndPairs := ends_locallyCompact
  let _ : IsFiniteMeasureOnCompacts (τ.map ends) := ⟨fun K hK => by
    obtain ⟨_, R, _, _, hR, h⟩ := hvisits K hK
    exact endpoint_push_finite_on_compact g p hp ν τ hτ ends hends hae hK R hR 1 zero_lt_one
      (fun c v x hx he hc => by
        obtain ⟨t, _, ht⟩ := h c v x hx he hc
        exact ⟨t, ht⟩)⟩
  infer_instance

end Assembly
/-- The endpoint-current assertions of §4, paper/sections/04-currents.tex:110–117
and 174–189. Lines with endpoints in a compact family meet a common ball and spend
uniformly positive time in a larger one. Endpoint push gives an invariant
Radon current for every admissible finite input. -/
theorem endpointCurrentRadon
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk))
        (boundary : FundamentalGroup M o →* (circle ≃ₜ circle))
        (action : FundamentalGroup M o →* (E ≃ₜ E)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : circle) (q : E),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        let hasEnds : C(ℝ, disk) → E → Prop := fun c x ↦ ∃ a b : ℂ,
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
        (∀ K : Set E, IsCompact K → ∃ r R δ : ℝ, 0 < r ∧ r < R ∧ R < 1 ∧ 0 < δ ∧
          ∀ (c : C(ℝ, disk)) (v : UnitSphere g) (x : E), x ∈ K → hasEnds c x →
            (∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)) →
            ∃ t₀ : ℝ, ‖(c t₀).val‖ ≤ r ∧ ∀ t : ℝ, |t - t₀| ≤ δ → ‖(c t).val‖ ≤ R) ∧
        (∀ ν : FiniteMeasure (UnitSphere g),
          (ν : Measure (UnitSphere g)).map (reversal g) = ν →
          (∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) = ν) →
          (∃ α : Measure E, (endpointCurrent g p hp).2.2 ν α) ∧
            ∀ α : Measure E, (endpointCurrent g p hp).2.2 ν α →
              α ∈ (geodesicCurrents action).1) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  dsimp only
  intro e p hp hproj hdist deck boundary action hdeck hboundary haction
  have hvisits := surface_compact_visits g h hg o e p hproj hdist
  refine ⟨?_, ?_⟩
  · intro K hK
    obtain ⟨r, R, hr, hrR, hR, hvis⟩ := hvisits K hK
    exact ⟨r, R, 1, hr, hrR, hR, zero_lt_one, hvis⟩
  · intro ν hrev hflow
    obtain ⟨deckOpen, hdeckOpen, hrestrict⟩ := restrictDeck o e deck hdeck
    obtain ⟨_, _, hLift⟩ := transverseDisintegration g hg o e p hp deckOpen hproj hdeckOpen
    obtain ⟨_, τ, hτ, hunique, htransport⟩ := hLift ν hrev hflow
    obtain ⟨F, hF⟩ := continuous_endpoints g h hg o e p hp hproj hdist
    obtain ⟨ends, hends, hEnds⟩ := measurable_endpoint_map g p hp ν τ hτ F hF
    refine ⟨⟨τ.map ends, hg, hrev, hflow, τ, ends, hτ, hends, hEnds, rfl⟩, ?_⟩
    intro α hα
    obtain ⟨_, _, _, σ, ends', hσ, hends', hEnds', rfl⟩ := hα
    have he := hunique σ hσ
    subst σ
    refine ⟨endpoint_push_regular g p hp ν τ hτ ends' hends' hEnds' hvisits, ?_⟩
    intro δ
    obtain ⟨tr, htr, hpres, htreq⟩ := htransport δ
    apply endpoint_push_invariant (deck δ) (boundary δ) (action δ) (hboundary δ)
      (haction δ) τ ends' hends' hEnds' tr htr hpres
    filter_upwards [htreq] with c hc
    obtain ⟨⟨s, hs⟩, _⟩ := hc
    exact ⟨s, fun t => (congrArg diskIncl (hs t)).trans (hrestrict δ (c (t + s)))⟩
end GrassmannianYangyang.Provider
