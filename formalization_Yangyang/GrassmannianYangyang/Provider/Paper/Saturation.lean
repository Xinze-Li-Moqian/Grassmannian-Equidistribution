module

public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.AngularChart
import GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible
import GrassmannianYangyang.Provider.Paper.Saturation.FlowTest
import Mathlib.Analysis.Calculus.BumpFunction.Basic

/-!
# Native provider for GE-S3-saturate (`GrassmannianYangyang.saturation`)

Propagates a local analytic representative `f` of a weak first integral `u` on an open set `V`
containing a periodic orbit `Γ` to the entire flow saturation `W = ⋃ t, Φ t '' V`, proves that
the glued representative `F` is flow-invariant and analytic on `W`, and concludes that `z ∈ W`
and `F z = f a.point` on both weak manifolds via `Approaches.value`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Metric
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Distributions RealInnerProductSpace
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open Bundle Real
open GrassmannianEquidistribution GrassmannianEquidistribution.Surface
open GrassmannianEquidistribution.Microlocal Saturation

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable [IsManifold 𝓘(ℝ, B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) (ha : g.IsAnalytic)

local notation "S" => UnitSphere g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "RA" => IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "D" => (S → ℂ) → ℂ
local notation "Φ" => geodesicFlow g

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
include ha in
/-- Construct a smooth nonnegative real bump on `S` equal to `1` at `z` and supported inside an
open neighborhood `U` of `z`. -/
private theorem exists_smooth_bump_supported_in {U : Set S} (hU : IsOpen U) {z : S} (hz : z ∈ U) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∃ χ : S → ℝ, (∀ y, 0 ≤ χ y) ∧ χ z = 1 ∧ Continuous χ ∧
      SmoothTest o (fun y ↦ (χ y : ℂ)) ∧ tsupport χ ⊆ U ∧
      tsupport (fun y ↦ (χ y : ℂ)) ⊆ U := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let c : AngularFrame o ω := AngularFrame.atPoint o z
  have hzc : z ∈ c.source := AngularFrame.mem_atPoint o z
  let x₀ : E := c.chart L z
  have hx₀ : x₀ ∈ (c.chart L).target ∩ (c.chart L).symm ⁻¹' (U ∩ c.source) := by
    refine ⟨c.read_mem L hzc, ?_⟩
    change (c.chart L).symm (c.chart L z) ∈ U ∩ c.source
    rw [(c.chart L).left_inv hzc]
    exact ⟨hz, hzc⟩
  have hopen_E : IsOpen ((c.chart L).target ∩ (c.chart L).symm ⁻¹' (U ∩ c.source)) :=
    (c.chart L).symm.continuousOn.isOpen_inter_preimage (c.open_target L) (hU.inter c.open_source)
  obtain ⟨r₀, hr₀, hball⟩ := Metric.mem_nhds_iff.mp (hopen_E.mem_nhds hx₀)
  let r := r₀ / 2
  have hr : 0 < r := half_pos hr₀
  have hcb_sub : closedBall x₀ r ⊆ (c.chart L).target ∩ (c.chart L).symm ⁻¹' (U ∩ c.source) :=
    (closedBall_subset_ball (half_lt_self hr₀)).trans hball
  let b : ContDiffBump x₀ := ⟨r / 2, r, half_pos hr, half_lt_self hr⟩
  let χ : S → ℝ := c.source.indicator (b ∘ c.chart L)
  let K : Set S := (c.chart L).symm '' closedBall x₀ r
  have hK_cpt : IsCompact K :=
    (isCompact_closedBall x₀ r).image_of_continuousOn
      ((c.chart L).symm.continuousOn.mono (fun w hw ↦ (hcb_sub hw).1))
  have hK_sub : K ⊆ U ∩ c.source := by
    rintro _ ⟨w, hw, rfl⟩
    exact (hcb_sub hw).2
  have hsupp_sub : Function.support χ ⊆ K := by
    intro y hy
    rw [Function.mem_support] at hy
    by_cases hyc : y ∈ c.source
    · dsimp only [χ] at hy
      rw [indicator_of_mem hyc, Function.comp_apply] at hy
      have hw : c.chart L y ∈ closedBall x₀ r := by
        rw [← b.tsupport_eq]
        exact subset_tsupport b hy
      exact ⟨c.chart L y, hw, (c.chart L).left_inv hyc⟩
    · exfalso
      dsimp only [χ] at hy
      rw [indicator_of_notMem hyc] at hy
      exact hy rfl
  have hsm : SmoothTest o (fun y ↦ (χ y : ℂ)) := by
    intro y
    by_cases hyc : y ∈ c.source
    · apply SmoothAtDirection.of_chart (c := toSmoothFrame c) hyc
      have hev : (fun y ↦ (χ y : ℂ)) ∘ ((toSmoothFrame c).chart L).symm =ᶠ[𝓝 (c.chart L y)]
          fun w ↦ (b w : ℂ) := by
        filter_upwards [(c.open_target L).mem_nhds (c.read_mem L hyc)] with w hw
        have hmem : (c.chart L).symm w ∈ c.source := (c.chart L).map_target hw
        simp only [Function.comp_apply, toSmoothFrame_chart, χ, indicator_of_mem hmem,
          (c.chart L).right_inv hw]
      exact (Complex.ofRealCLM.contDiff.comp b.contDiff).contDiffAt.congr_of_eventuallyEq hev
    · have hyK : y ∉ K := fun h ↦ hyc (hK_sub h).2
      have hev : (fun y ↦ (χ y : ℂ)) =ᶠ[𝓝 y] fun _ ↦ (0 : ℂ) := by
        filter_upwards [hK_cpt.isClosed.isOpen_compl.mem_nhds hyK] with w hw
        have h0 : χ w = 0 := Function.notMem_support.mp fun hs ↦ hw (hsupp_sub hs)
        simp only [h0, Complex.ofReal_zero]
      exact (smoothTest_const 0 y).congr hev
  have hcont : Continuous χ := by
    have heq : χ = Complex.re ∘ (fun y ↦ (χ y : ℂ)) := funext fun _ ↦ rfl
    rw [heq]
    exact Complex.continuous_re.comp hsm.continuous
  have htsupp : tsupport χ ⊆ U :=
    (closure_minimal hsupp_sub hK_cpt.isClosed).trans (hK_sub.trans inter_subset_left)
  have htsuppC : tsupport (fun y ↦ (χ y : ℂ)) ⊆ U := by
    refine (closure_minimal (fun y hy ↦ ?_) hK_cpt.isClosed).trans (hK_sub.trans inter_subset_left)
    apply hsupp_sub
    simpa only [Function.mem_support, ne_eq, Complex.ofReal_eq_zero] using hy
  refine ⟨χ, fun y ↦ indicator_nonneg (fun _ _ ↦ b.nonneg) y, ?_, hcont, hsm, htsupp, htsuppC⟩
  simp only [χ, indicator_of_mem hzc, Function.comp_apply]
  exact b.one_of_mem_closedBall (mem_closedBall_self (half_pos hr).le)

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [IsManifold 𝓘(ℝ, B) ω M] in
/-- A product `h * ψ` is globally continuous on `S` when `h` is continuous on an open set `U`
containing `tsupport ψ` and `ψ` is continuous. -/
private theorem continuous_mul_of_tsupport_subset {U : Set S} {h ψ : S → ℂ}
    (hh : ∀ z ∈ U, ContinuousAt h z) (hψ : Continuous ψ) (hsupp : tsupport ψ ⊆ U) :
    Continuous (fun z ↦ h z * ψ z) := by
  rw [continuous_iff_continuousAt]
  intro z
  by_cases hz : z ∈ U
  · exact (hh z hz).mul hψ.continuousAt
  · have hz_not : z ∉ tsupport ψ := fun hmem ↦ hz (hsupp hmem)
    have hev : (fun y ↦ h y * ψ y) =ᶠ[𝓝 z] fun _ ↦ (0 : ℂ) := by
      filter_upwards [(isClosed_tsupport ψ).isOpen_compl.mem_nhds hz_not] with y hy
      rw [image_eq_zero_of_notMem_tsupport hy, mul_zero]
    exact continuousAt_const.congr hev.symm

/-- Step 2: Translating an analytic representative `f` on `V` by time `t` yields an analytic
representative `f_t = f ∘ Φ (-t)` on `Φ t '' V`. -/
private theorem regularOn_translate {u : D} {V : Set S} {f : S → ℂ}
    (hdist : letI : R := ⟨g.toRiemannianMetric⟩; IsDistribution o u)
    (hWFI : letI : R := ⟨g.toRiemannianMetric⟩; WeakFirstIntegral o u)
    (hrep : letI : R := ⟨g.toRiemannianMetric⟩; RepresentsOn o (liouville g) u f V)
    (han : letI : R := ⟨g.toRiemannianMetric⟩; letI : RA := ha.bundle;
      ∀ c : AngularFrame o ω, ∀ z : S, z ∈ V ∩ c.source →
        AnalyticAt ℝ (f ∘ (c.chart L).symm) (c.chart L z))
    (t : ℝ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    RepresentsOn o (liouville g) u (fun z ↦ f (Φ (-t) z)) (Φ t '' V) ∧
    ∀ c : AngularFrame o ω, ∀ z : S, z ∈ (Φ t '' V) ∩ c.source →
      AnalyticAt ℝ ((fun y ↦ f (Φ (-t) y)) ∘ (c.chart L).symm) (c.chart L z) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  have hΦ_eq : Φ = UnitTangent.flow 𝓘(ℝ, B) M := rfl
  have han_t : ∀ c : AngularFrame o ω, ∀ z : S, z ∈ (Φ t '' V) ∩ c.source →
      AnalyticAt ℝ ((fun y ↦ f (Φ (-t) y)) ∘ (c.chart L).symm) (c.chart L z) := by
    rintro c z ⟨⟨x, hxV, rfl⟩, hzc⟩
    have hneg : UnitTangent.flow 𝓘(ℝ, B) M (-t) (Φ t x) = x := by
      rw [← hΦ_eq, ← (Φ).map_add, neg_add_cancel, Flow.map_zero_apply]
    let d : AngularFrame o ω := AngularFrame.atPoint o x
    have hxd : x ∈ d.source := AngularFrame.mem_atPoint o x
    have hneg_d : UnitTangent.flow 𝓘(ℝ, B) M (-t) (Φ t x) ∈ d.source := by
      rw [hneg]; exact hxd
    have htm_an : AnalyticAt ℝ (c.timeMap L d (-t)) (c.chart L (Φ t x)) :=
      analytic_timeMap o c d hzc hneg_d
    have htm_val : c.timeMap L d (-t) (c.chart L (Φ t x)) = d.chart L x := by
      rw [AngularFrame.timeMap_apply, (c.chart L).left_inv hzc, hneg]
    have hf_an : AnalyticAt ℝ (f ∘ (d.chart L).symm) (d.chart L x) := han d x ⟨hxV, hxd⟩
    have hcomp : AnalyticAt ℝ ((f ∘ (d.chart L).symm) ∘ c.timeMap L d (-t)) (c.chart L (Φ t x)) :=
      hf_an.comp_of_eq htm_an htm_val
    refine hcomp.congr ?_
    have hcont : ContinuousAt (fun w : E ↦ Φ (-t) ((c.chart L).symm w)) (c.chart L (Φ t x)) :=
      ((Φ).continuous_toFun (-t)).continuousAt.comp
        ((c.chart L).symm.continuousAt (c.read_mem L hzc))
    have hmem_src : Φ (-t) ((c.chart L).symm (c.chart L (Φ t x))) ∈ d.source := by
      rw [(c.chart L).left_inv hzc, hΦ_eq]; exact hneg_d
    filter_upwards [hcont.preimage_mem_nhds (d.open_source.mem_nhds hmem_src)] with w hw
    have hw' : UnitTangent.flow 𝓘(ℝ, B) M (-t) ((c.chart L).symm w) ∈ d.source := hw
    simp only [Function.comp_apply, AngularFrame.timeMap_apply, (d.chart L).left_inv hw']
    rfl
  refine ⟨⟨?_, ?_⟩, han_t⟩
  · intro z hz
    let c : AngularFrame o ω := AngularFrame.atPoint o z
    have hzc : z ∈ c.source := AngularFrame.mem_atPoint o z
    exact SmoothAtDirection.of_chart (c := toSmoothFrame c) hzc
      ((han_t c z ⟨hz, hzc⟩).contDiffAt.of_le le_top)
  · intro ψ hψ hsupp
    let ψt : S → ℂ := fun z ↦ ψ (Φ t z)
    have hψt_sm : SmoothTest o ψt := smoothTest_comp_flow o hψ t
    have hψt_supp : tsupport ψt ⊆ V := by
      have heq : tsupport ψt = (Φ t) ⁻¹' tsupport ψ :=
        tsupport_comp_eq_preimage ψ ((Φ).toHomeomorph t)
      rw [heq]
      intro z hz
      obtain ⟨x, hxV, hxt⟩ := hsupp hz
      have hzx : z = x := ((Φ).toHomeomorph t).injective hxt.symm
      exact hzx ▸ hxV
    have hinv_u : u ψ = u ψt := (global_flow_invariance o u hdist hWFI hψ t).symm
    rw [hinv_u, hrep.2 ψt hψt_sm hψt_supp]
    unfold functionPairing
    have hinv_pm : (liouville g).map (Φ (-t)) = liouville g :=
      (GrassmannianYangyang.liouvilleMemAdmissible g).flowInvariant (-t)
    have hinv_m : Measure.map (Φ (-t)) (liouville g : Measure S) = (liouville g : Measure S) := by
      have h := congrArg ProbabilityMeasure.toMeasure hinv_pm
      rwa [ProbabilityMeasure.toMeasure_map] at h
    have hcont_int : Continuous (fun z ↦ f z * ψt z) :=
      continuous_mul_of_tsupport_subset g (fun z hz ↦ (hrep.1 z hz).continuousAt)
        hψt_sm.continuous hψt_supp
    conv_lhs => rw [← hinv_m]
    rw [integral_map ((Φ).continuous_toFun (-t)).measurable.aemeasurable
      hcont_int.aestronglyMeasurable]
    refine integral_congr_ae (Eventually.of_forall fun z ↦ ?_)
    simp only [ψt, ← (Φ).map_add, add_neg_cancel, Flow.map_zero_apply]

include ha in
/-- Step 3a (overlap agreement): two representatives of the same functional `u` on an open set `U`
agree pointwise on `U`, by testing against a nonnegative bump and using `g.liouville_open_pos`. -/
private theorem eq_on_overlap {u : D} {U : Set S} (hU : IsOpen U) {h₁ h₂ : S → ℂ}
    (hr₁ : letI : R := ⟨g.toRiemannianMetric⟩; RepresentsOn o (liouville g) u h₁ U)
    (hr₂ : letI : R := ⟨g.toRiemannianMetric⟩; RepresentsOn o (liouville g) u h₂ U)
    {z : S} (hz : z ∈ U) : h₁ z = h₂ z := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  by_contra hne
  let α : ℂ := star (h₁ z - h₂ z)
  have hα_pos : 0 < (α * (h₁ z - h₂ z)).re := by
    have hmul : α * (h₁ z - h₂ z) = ((‖h₁ z - h₂ z‖ ^ 2 : ℝ) : ℂ) := by
      simp only [α, Complex.star_def, Complex.conj_mul', Complex.ofReal_pow]
    rw [hmul, Complex.ofReal_re]
    exact sq_pos_of_pos (norm_pos_iff.mpr (sub_ne_zero.mpr hne))
  have hcont_at : ContinuousAt (fun y ↦ (α * (h₁ y - h₂ y)).re) z :=
    Complex.continuous_re.continuousAt.comp
      (continuousAt_const.mul ((hr₁.1 z hz).continuousAt.sub (hr₂.1 z hz).continuousAt))
  obtain ⟨U₀, hU₀_sub, hU₀_open, hzU₀⟩ :=
    _root_.mem_nhds_iff.mp (inter_mem (hU.mem_nhds hz) (hcont_at.eventually (Ioi_mem_nhds hα_pos)))
  obtain ⟨χ, hχ_nn, hχz, _, hχ_sm, hχ_supp, hχC_supp⟩ :=
    exists_smooth_bump_supported_in g o ha hU₀_open hzU₀
  have hU₀_U : U₀ ⊆ U := fun _ hy ↦ (hU₀_sub hy).1
  have heq_int : ∫ y, h₁ y * (χ y : ℂ) ∂(liouville g : Measure S) =
      ∫ y, h₂ y * (χ y : ℂ) ∂(liouville g : Measure S) :=
    (hr₁.2 _ hχ_sm (hχC_supp.trans hU₀_U)).symm.trans (hr₂.2 _ hχ_sm (hχC_supp.trans hU₀_U))
  have : CompactSpace S := UnitTangent.compactSpace 𝓘(ℝ, B) M
  have hint₁ : Integrable (fun y ↦ h₁ y * (χ y : ℂ)) (liouville g : Measure S) :=
    (continuous_mul_of_tsupport_subset g (fun y hy ↦ (hr₁.1 y hy).continuousAt)
      hχ_sm.continuous (hχC_supp.trans hU₀_U)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have hint₂ : Integrable (fun y ↦ h₂ y * (χ y : ℂ)) (liouville g : Measure S) :=
    (continuous_mul_of_tsupport_subset g (fun y hy ↦ (hr₂.1 y hy).continuousAt)
      hχ_sm.continuous (hχC_supp.trans hU₀_U)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  let φ : S → ℝ := fun y ↦ (α * (h₁ y - h₂ y)).re * χ y
  have hφ_int_zero : ∫ y, φ y ∂(liouville g : Measure S) = 0 := by
    have h0 : ∫ y, α * (h₁ y * (χ y : ℂ) - h₂ y * (χ y : ℂ)) ∂(liouville g : Measure S) = 0 := by
      rw [integral_const_mul, integral_sub hint₁ hint₂, heq_int, sub_self, mul_zero]
    have hre := congrArg Complex.re h0
    rw [Complex.zero_re] at hre
    have hre_comm := Complex.reCLM.integral_comp_comm ((hint₁.sub hint₂).const_mul α)
    change ∫ y, (α * (h₁ y * (χ y : ℂ) - h₂ y * (χ y : ℂ))).re ∂(liouville g : Measure S) =
      (∫ y, α * (h₁ y * (χ y : ℂ) - h₂ y * (χ y : ℂ)) ∂(liouville g : Measure S)).re at hre_comm
    rw [← hre_comm] at hre
    refine (integral_congr_ae (Eventually.of_forall fun y ↦ ?_)).trans hre
    have hmul_eq : α * (h₁ y * (χ y : ℂ) - h₂ y * (χ y : ℂ)) =
        (α * (h₁ y - h₂ y)) * (χ y : ℂ) := by ring
    rw [hmul_eq, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero]
  have hφ_cont : Continuous φ := by
    have heq : φ = Complex.re ∘ (fun y ↦ α * (h₁ y - h₂ y) * (χ y : ℂ)) := by
      funext y
      simp only [φ, Function.comp_apply, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
        mul_zero, sub_zero]
    rw [heq]
    refine Complex.continuous_re.comp (continuous_mul_of_tsupport_subset g
      (fun y hy ↦ continuousAt_const.mul
        ((hr₁.1 y (hU₀_U hy)).continuousAt.sub (hr₂.1 y (hU₀_U hy)).continuousAt))
      hχ_sm.continuous hχC_supp)
  have hφ_nn : ∀ y, 0 ≤ φ y := by
    intro y
    by_cases hy : y ∈ U₀
    · exact mul_nonneg (hU₀_sub hy).2.le (hχ_nn y)
    · have h0 : χ y = 0 := image_eq_zero_of_notMem_tsupport fun hmem ↦ hy (hχ_supp hmem)
      simp only [φ, h0, mul_zero, le_refl]
  have hφz : 0 < φ z := by simp only [φ, hχz, mul_one]; exact hα_pos
  let O : Set S := {y | φ z / 2 < φ y}
  have hO_open : IsOpen O := isOpen_lt continuous_const hφ_cont
  have hzO : z ∈ O := half_lt_self hφz
  have : Measure.IsOpenPosMeasure (liouville g : Measure S) := g.liouville_open_pos
  have hmO_pos : 0 < ((liouville g : Measure S) O).toReal :=
    ENNReal.toReal_pos (hO_open.measure_ne_zero (liouville g : Measure S) ⟨z, hzO⟩)
      (measure_ne_top _ O)
  have hφ_int : Integrable φ (liouville g : Measure S) :=
    hφ_cont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hlow : (φ z / 2) * ((liouville g : Measure S) O).toReal ≤
      ∫ y, φ y ∂(liouville g : Measure S) := by
    calc
      (φ z / 2) * ((liouville g : Measure S) O).toReal
        = ∫ _ in O, (φ z / 2) ∂(liouville g : Measure S) := by
          rw [setIntegral_const, smul_eq_mul, mul_comm, Measure.real]
      _ ≤ ∫ y in O, φ y ∂(liouville g : Measure S) :=
          setIntegral_mono_on (integrableOn_const (measure_ne_top _ O)) hφ_int.integrableOn
            hO_open.measurableSet (fun _ hy ↦ hy.le)
      _ ≤ ∫ y, φ y ∂(liouville g : Measure S) :=
          setIntegral_le_integral hφ_int (Eventually.of_forall hφ_nn)
  linarith [mul_pos (half_pos hφz) hmO_pos]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M] in
/-- Finite sums of `SmoothTest o` functions are `SmoothTest o`. -/
private theorem smoothTest_finset_sum {ι : Type*} (s : Finset ι) (ψ : ι → S → ℂ)
    (hψ : letI : R := ⟨g.toRiemannianMetric⟩; ∀ i ∈ s, SmoothTest o (ψ i)) :
    letI : R := ⟨g.toRiemannianMetric⟩
    SmoothTest o (fun z ↦ ∑ i ∈ s, ψ i z) := by
  let : R := ⟨g.toRiemannianMetric⟩
  classical
  induction s using Finset.induction_on with
  | empty => simpa only [Finset.sum_empty] using smoothTest_const 0
  | @insert a s ha_not ih =>
    have hstep : (fun z ↦ ∑ i ∈ insert a s, ψ i z) = fun z ↦ ψ a z + ∑ i ∈ s, ψ i z :=
      funext fun z ↦ Finset.sum_insert ha_not
    rw [hstep]
    exact (hψ a (Finset.mem_insert_self a s)).add
      (ih (fun i hi ↦ hψ i (Finset.mem_insert_of_mem hi)))

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M] in
/-- Linearity of an `IsDistribution o` functional over finite sums of `SmoothTest o` functions. -/
private theorem isDistribution_sum {u : D}
    (hdist : letI : R := ⟨g.toRiemannianMetric⟩; IsDistribution o u)
    {ι : Type*} (s : Finset ι) (ψ : ι → S → ℂ)
    (hψ : letI : R := ⟨g.toRiemannianMetric⟩; ∀ i ∈ s, SmoothTest o (ψ i)) :
    u (fun z ↦ ∑ i ∈ s, ψ i z) = ∑ i ∈ s, u (ψ i) := by
  let : R := ⟨g.toRiemannianMetric⟩
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty]
    have h0 := hdist.2.1 0 (fun _ ↦ 0) (smoothTest_const 0)
    simpa only [zero_mul] using h0
  | @insert a s ha_not ih =>
    have hsub : ∀ i ∈ s, SmoothTest o (ψ i) := fun i hi ↦ hψ i (Finset.mem_insert_of_mem hi)
    have hstep : (fun z ↦ ∑ i ∈ insert a s, ψ i z) = fun z ↦ ψ a z + ∑ i ∈ s, ψ i z :=
      funext fun z ↦ Finset.sum_insert ha_not
    rw [hstep, hdist.1 _ _ (hψ a (Finset.mem_insert_self a s))
      (smoothTest_finset_sum g o s ψ hsub), Finset.sum_insert ha_not, ih hsub]

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [IsManifold 𝓘(ℝ, B) ω M] in
/-- Finite sums of integrable complex functions are integrable. -/
private theorem integrable_sum_complex {ι : Type*} (s : Finset ι) (f : ι → S → ℂ) (μ : Measure S)
    (hf : ∀ i ∈ s, Integrable (f i) μ) :
    Integrable (fun y ↦ ∑ i ∈ s, f i y) μ := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty]
    exact integrable_zero S ℂ μ
  | @insert a s ha_not ih =>
    have hstep : (fun y ↦ ∑ i ∈ insert a s, f i y) = fun y ↦ f a y + ∑ i ∈ s, f i y :=
      funext fun y ↦ Finset.sum_insert ha_not
    rw [hstep]
    exact (hf a (Finset.mem_insert_self a s)).add
      (ih (fun i hi ↦ hf i (Finset.mem_insert_of_mem hi)))

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [IsManifold 𝓘(ℝ, B) ω M] in
/-- Linearity of the Bochner integral over finite sums of integrable complex functions. -/
private theorem integral_sum_complex {ι : Type*} (s : Finset ι) (f : ι → S → ℂ) (μ : Measure S)
    (hf : ∀ i ∈ s, Integrable (f i) μ) :
    ∫ y, ∑ i ∈ s, f i y ∂μ = ∑ i ∈ s, ∫ y, f i y ∂μ := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [Finset.sum_empty, integral_zero]
  | @insert a s ha_not ih =>
    have hsub : ∀ i ∈ s, Integrable (f i) μ := fun i hi ↦ hf i (Finset.mem_insert_of_mem hi)
    have hstep : (fun y ↦ ∑ i ∈ insert a s, f i y) = fun y ↦ f a y + ∑ i ∈ s, f i y :=
      funext fun y ↦ Finset.sum_insert ha_not
    rw [hstep, integral_add (hf a (Finset.mem_insert_self a s))
      (integrable_sum_complex g s f μ hsub), Finset.sum_insert ha_not, ih hsub]

include ha in
/-- Step 3b (partition of unity on `W`): decompose a smooth test supported in `W = ⋃ t, Φ t '' V`
into a finite sum of smooth tests each supported in a single translate `Φ t '' V`. -/
private theorem representsOn_union_translates {u : D} {V : Set S} {F : S → ℂ}
    (hdist : letI : R := ⟨g.toRiemannianMetric⟩; IsDistribution o u) (hV : IsOpen V)
    (hF_sm : letI : R := ⟨g.toRiemannianMetric⟩;
      ∀ z ∈ ⋃ t : ℝ, Φ t '' V, SmoothAtDirection o F z)
    (hF_rep : letI : R := ⟨g.toRiemannianMetric⟩;
      ∀ t : ℝ, RepresentsOn o (liouville g) u F (Φ t '' V)) :
    letI : R := ⟨g.toRiemannianMetric⟩
    RepresentsOn o (liouville g) u F (⋃ t : ℝ, Φ t '' V) := by
  let : R := ⟨g.toRiemannianMetric⟩; let : RA := ha.bundle; classical
  refine ⟨hF_sm, fun ψ hψ hsupp ↦ ?_⟩
  have : CompactSpace S := UnitTangent.compactSpace 𝓘(ℝ, B) M
  have hloc : ∀ z : tsupport ψ, ∃ (t : ℝ) (χ : S → ℝ),
      (∀ y, 0 ≤ χ y) ∧ χ z = 1 ∧ Continuous χ ∧ SmoothTest o (fun y ↦ (χ y : ℂ)) ∧
      tsupport χ ⊆ Φ t '' V := by
    rintro ⟨z, hz⟩; obtain ⟨t, hzt⟩ := mem_iUnion.mp (hsupp hz)
    obtain ⟨χ, hnn, h1, hcont, hsm, hts, _⟩ :=
      exists_smooth_bump_supported_in g o ha (((Φ).toHomeomorph t).isOpenMap V hV) hzt
    exact ⟨t, χ, hnn, h1, hcont, hsm, hts⟩
  choose tf χf hχ_nn hχ_one hχ_cont hχ_sm hχ_supp using hloc
  obtain ⟨s, hs_cov⟩ := (isClosed_tsupport ψ).isCompact.elim_finite_subcover
    (fun z : tsupport ψ ↦ {y : S | 0 < χf z y})
    (fun z ↦ isOpen_lt continuous_const (hχ_cont z))
    (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩,
      by simp only [Set.mem_ofPred_eq, hχ_one ⟨z, hz⟩, zero_lt_one]⟩)
  let U_cov : Set S := ⋃ z ∈ s, {y : S | 0 < χf z y}
  have hU_open : IsOpen U_cov := isOpen_biUnion fun z _ ↦ isOpen_lt continuous_const (hχ_cont z)
  let G : S → ℝ := fun y ↦ ∑ z ∈ s, χf z y
  have hG_sm : SmoothTest o (fun y ↦ (G y : ℂ)) := by
    intro y c hy
    have heq : (fun w ↦ (G w : ℂ)) ∘ (c.chart L).symm =
        fun x ↦ ∑ z ∈ s, ((fun w ↦ (χf z w : ℂ)) ∘ (c.chart L).symm) x :=
      funext fun x ↦ by simp only [Function.comp_apply, G, Complex.ofReal_sum]
    rw [heq]; exact ContDiffAt.sum fun z _ ↦ hχ_sm z y c hy
  have hG_pos : ∀ y ∈ U_cov, 0 < G y := fun y hy ↦ by
    obtain ⟨z, hzs, hzy⟩ := mem_iUnion₂.mp hy
    exact lt_of_lt_of_le hzy (Finset.single_le_sum (fun w _ ↦ hχ_nn w y) hzs)
  let ψf : tsupport ψ → S → ℂ :=
    fun z y ↦ if y ∈ U_cov then ((χf z y / G y : ℝ) : ℂ) * ψ y else 0
  have hψf_sm : ∀ z ∈ s, SmoothTest o (ψf z) := by
    intro z _ y
    by_cases hy : y ∈ U_cov
    · intro c hyc
      have h1 : ContDiffAt ℝ ∞ (χf z ∘ (c.chart L).symm) (c.chart L y) :=
        Complex.reCLM.contDiff.contDiffAt.comp _ (hχ_sm z y c hyc)
      have h2 : ContDiffAt ℝ ∞ (G ∘ (c.chart L).symm) (c.chart L y) :=
        Complex.reCLM.contDiff.contDiffAt.comp _ (hG_sm y c hyc)
      have hG_ne : (G ∘ (c.chart L).symm) (c.chart L y) ≠ 0 := by
        simpa only [Function.comp_apply, (c.chart L).left_inv hyc] using (hG_pos y hy).ne'
      have hquot : ContDiffAt ℝ ∞
          ((fun w ↦ ((χf z w / G w : ℝ) : ℂ) * ψ w) ∘ (c.chart L).symm) (c.chart L y) :=
        (Complex.ofRealCLM.contDiff.contDiffAt.comp _ (h1.div h2 hG_ne)).mul (hψ y c hyc)
      refine hquot.congr_of_eventuallyEq ?_
      have hmem_y : (c.chart L).symm (c.chart L y) ∈ U_cov := by rwa [(c.chart L).left_inv hyc]
      filter_upwards [((c.chart L).symm.continuousAt (c.read_mem L hyc)).preimage_mem_nhds
        (hU_open.mem_nhds hmem_y)] with w hw
      have hw' : (c.chart L).symm w ∈ U_cov := hw
      simp only [Function.comp_apply, ψf, hw', ↓reduceIte]
    · have hy_not : y ∉ tsupport ψ := fun hmem ↦ hy (hs_cov hmem)
      refine (smoothTest_const 0 y).congr ?_
      filter_upwards [(isClosed_tsupport ψ).isOpen_compl.mem_nhds hy_not] with w hw
      have hψ0 : ψ w = 0 := image_eq_zero_of_notMem_tsupport hw
      simp only [ψf, hψ0, mul_zero, ite_self]
  have hψf_supp : ∀ z ∈ s, tsupport (ψf z) ⊆ Φ (tf z) '' V := fun z _ ↦
    (closure_minimal (by
      intro y hy
      exact subset_tsupport (χf z) fun h0 ↦
        hy (by simp only [ψf, h0, zero_div, Complex.ofReal_zero, zero_mul, ite_self]))
      (isClosed_tsupport (χf z))).trans (hχ_supp z)
  have hψ_eq : ψ = fun y ↦ ∑ z ∈ s, ψf z y := by
    funext y
    by_cases hy : y ∈ U_cov
    · simp only [ψf, hy, ↓reduceIte, ← Finset.sum_mul, ← Complex.ofReal_sum, ← Finset.sum_div]
      change ψ y = ((G y / G y : ℝ) : ℂ) * ψ y
      rw [div_self (hG_pos y hy).ne', Complex.ofReal_one, one_mul]
    · have hψ0 : ψ y = 0 := image_eq_zero_of_notMem_tsupport fun hmem ↦ hy (hs_cov hmem)
      simp only [ψf, hy, ↓reduceIte, Finset.sum_const_zero, hψ0]
  have hint_z : ∀ z ∈ s, Integrable (fun y ↦ F y * ψf z y) (liouville g : Measure S) := fun z hzs ↦
    (continuous_mul_of_tsupport_subset g
      (fun y hy ↦ (hF_sm y (mem_iUnion.mpr ⟨tf z, hy⟩)).continuousAt)
      (hψf_sm z hzs).continuous (hψf_supp z hzs)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  rw [hψ_eq, isDistribution_sum g o hdist s ψf hψf_sm]
  calc
    ∑ z ∈ s, u (ψf z)
      = ∑ z ∈ s, ∫ y, F y * ψf z y ∂(liouville g : Measure S) :=
        Finset.sum_congr rfl fun z hzs ↦ (hF_rep (tf z)).2 (ψf z) (hψf_sm z hzs) (hψf_supp z hzs)
    _ = ∫ y, ∑ z ∈ s, F y * ψf z y ∂(liouville g : Measure S) :=
        (integral_sum_complex g s (fun z y ↦ F y * ψf z y) (liouville g : Measure S) hint_z).symm
    _ = ∫ y, F y * ∑ z ∈ s, ψf z y ∂(liouville g : Measure S) :=
        integral_congr_ae (Eventually.of_forall fun y ↦ (Finset.mul_sum s _ _).symm)

/-- Native provider proof of `GE-S3-saturate` (`GrassmannianYangyang.saturation`). -/
theorem saturation (u : D) (a : MarkedOrbit g) (V : Set S) (f : S → ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    let RegularOn := fun (u : D) (V : Set S) (f : S → ℂ) ↦
      RepresentsOn o (liouville g) u f V ∧ ∀ c : AngularFrame o ω, ∀ z : S, z ∈ V ∩ c.source →
        AnalyticAt ℝ (f ∘ (c.chart L).symm) (c.chart L z)
    (verticalModes g o u).1 → WeakFirstIntegral o u → IsOpen V →
    (geodesicFlow g).orbit a.point ⊆ V → RegularOn u V f →
    let W := ⋃ t : ℝ, geodesicFlow g t '' V
    ∃ F : S → ℂ, RegularOn u W F ∧ ∀ z : S,
      GrassmannianEquidistribution.Approaches (geodesicFlow g) a.point z atTop ∨
      GrassmannianEquidistribution.Approaches (geodesicFlow g) a.point z atBot →
      z ∈ W ∧ F z = f a.point := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  classical
  intro RegularOn hdist hWFI hV horb hreg W
  have htr : ∀ t : ℝ,
      RepresentsOn o (liouville g) u (fun z ↦ f (Φ (-t) z)) (Φ t '' V) ∧
      ∀ c : AngularFrame o ω, ∀ z : S, z ∈ (Φ t '' V) ∩ c.source →
        AnalyticAt ℝ ((fun y ↦ f (Φ (-t) y)) ∘ (c.chart L).symm) (c.chart L z) :=
    fun t ↦ regularOn_translate g o ha hdist hWFI hreg.1 hreg.2 t
  let F : S → ℂ := fun y ↦
    if hy : y ∈ W then f (Φ (-(mem_iUnion.mp hy).choose) y) else 0
  have hF_eq : ∀ (t : ℝ) {y : S}, y ∈ Φ t '' V → F y = f (Φ (-t) y) := by
    intro t y hy
    have hyW : y ∈ W := mem_iUnion.mpr ⟨t, hy⟩
    simp only [F, hyW, ↓reduceDIte]
    let t₀ := (mem_iUnion.mp hyW).choose
    have hy₀ : y ∈ Φ t₀ '' V := (mem_iUnion.mp hyW).choose_spec
    have hU : IsOpen ((Φ t₀ '' V) ∩ (Φ t '' V)) :=
      (((Φ).toHomeomorph t₀).isOpenMap V hV).inter (((Φ).toHomeomorph t).isOpenMap V hV)
    have hr₀ : RepresentsOn o (liouville g) u (fun z ↦ f (Φ (-t₀) z))
        ((Φ t₀ '' V) ∩ (Φ t '' V)) :=
      ⟨fun z hz ↦ (htr t₀).1.1 z hz.1,
        fun ψ hψ hsupp ↦ (htr t₀).1.2 ψ hψ (hsupp.trans inter_subset_left)⟩
    have hr₁ : RepresentsOn o (liouville g) u (fun z ↦ f (Φ (-t) z))
        ((Φ t₀ '' V) ∩ (Φ t '' V)) :=
      ⟨fun z hz ↦ (htr t).1.1 z hz.2,
        fun ψ hψ hsupp ↦ (htr t).1.2 ψ hψ (hsupp.trans inter_subset_right)⟩
    exact eq_on_overlap g o ha hU hr₀ hr₁ ⟨hy₀, hy⟩
  have hF_an : ∀ c : AngularFrame o ω, ∀ z : S, z ∈ W ∩ c.source →
      AnalyticAt ℝ (F ∘ (c.chart L).symm) (c.chart L z) := by
    rintro c z ⟨hzW, hzc⟩
    obtain ⟨t, hzt⟩ := mem_iUnion.mp hzW
    have hVt_open : IsOpen (Φ t '' V) := ((Φ).toHomeomorph t).isOpenMap V hV
    refine ((htr t).2 c z ⟨hzt, hzc⟩).congr ?_
    have hcont : ContinuousAt (c.chart L).symm (c.chart L z) :=
      (c.chart L).symm.continuousAt (c.read_mem L hzc)
    have hmem : (c.chart L).symm (c.chart L z) ∈ Φ t '' V := by rwa [(c.chart L).left_inv hzc]
    filter_upwards [hcont.preimage_mem_nhds (hVt_open.mem_nhds hmem)] with w hw
    exact (hF_eq t hw).symm
  have hF_sm : ∀ z ∈ W, SmoothAtDirection o F z := fun z hz ↦
    let c := AngularFrame.atPoint o z
    SmoothAtDirection.of_chart (c := toSmoothFrame c) (AngularFrame.mem_atPoint o z)
      ((hF_an c z ⟨hz, AngularFrame.mem_atPoint o z⟩).contDiffAt.of_le le_top)
  have hF_rep_t : ∀ t : ℝ, RepresentsOn o (liouville g) u F (Φ t '' V) := by
    intro t
    refine ⟨fun z hz ↦ hF_sm z (mem_iUnion.mpr ⟨t, hz⟩), fun ψ hψ hsupp ↦ ?_⟩
    rw [(htr t).1.2 ψ hψ hsupp]
    refine integral_congr_ae (Eventually.of_forall fun z ↦ ?_)
    dsimp only
    by_cases hz : z ∈ Φ t '' V
    · rw [hF_eq t hz]
    · have h0 : ψ z = 0 := image_eq_zero_of_notMem_tsupport fun hmem ↦ hz (hsupp hmem)
      simp only [h0, mul_zero]
  have hF_rep : RepresentsOn o (liouville g) u F W :=
    representsOn_union_translates g o ha hdist hV hF_sm hF_rep_t
  have hW_open : IsOpen W := isOpen_iUnion fun t ↦ ((Φ).toHomeomorph t).isOpenMap V hV
  have hW_inv : ∀ z t, Φ t z ∈ W ↔ z ∈ W := by
    intro z t
    constructor
    · intro h
      obtain ⟨s, x, hxV, hxs⟩ := mem_iUnion.mp h
      refine mem_iUnion.mpr ⟨s - t, x, hxV, ?_⟩
      have : Φ (-t) (Φ s x) = Φ (-t) (Φ t z) := congrArg (Φ (-t)) hxs
      simpa only [← (Φ).map_add, neg_add_cancel, Flow.map_zero_apply, neg_add_eq_sub] using this
    · intro h
      obtain ⟨s, x, hxV, hxs⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨t + s, x, hxV, by rw [(Φ).map_add, hxs]⟩
  have hF_inv : ∀ z ∈ W, ∀ t : ℝ, F (Φ t z) = F z := by
    intro z hz t
    obtain ⟨s, x, hxV, rfl⟩ := mem_iUnion.mp hz
    have h1 : Φ t (Φ s x) ∈ Φ (t + s) '' V := ⟨x, hxV, (Φ).map_add t s x⟩
    have h2 : Φ s x ∈ Φ s '' V := ⟨x, hxV, rfl⟩
    rw [hF_eq (t + s) h1, hF_eq s h2, ← (Φ).map_add, ← (Φ).map_add, ← (Φ).map_add]
    congr 2
    ring
  have ha_V : a.point ∈ V := horb (Flow.mem_orbit_self (Φ) a.point)
  have ha_0 : a.point ∈ Φ 0 '' V := ⟨a.point, ha_V, Flow.map_zero_apply _ _⟩
  have ha_W : a.point ∈ W := mem_iUnion.mpr ⟨0, ha_0⟩
  have hFa : F a.point = f a.point := by
    rw [hF_eq 0 ha_0, neg_zero, Flow.map_zero_apply]
  refine ⟨F, ⟨hF_rep, hF_an⟩, fun z hz ↦ ?_⟩
  rcases hz with htop | hbot
  · simpa only [hFa] using
      htop.value ha_W hW_inv hW_open (fun y hy ↦ (hF_sm y hy).continuousAt) hF_inv
  · simpa only [hFa] using
      hbot.value ha_W hW_inv hW_open (fun y hy ↦ (hF_sm y hy).continuousAt) hF_inv

end GrassmannianYangyang.Provider
