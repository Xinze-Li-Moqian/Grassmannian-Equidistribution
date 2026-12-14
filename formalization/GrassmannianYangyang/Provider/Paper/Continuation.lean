module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.AngularChart
import GrassmannianYangyang.Frozen.Paper.PositiveModes
import GrassmannianYangyang.Frozen.Paper.ExternalUniqueContinuation
import GrassmannianYangyang.Provider.Paper.StrictPositive.FlowInvariance
import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.SingularSupport
import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.Subtraction
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent.Connected
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.SmoothDensity
import TauCeti.MeasureTheory.Integral.Bind

/-!
# Global continuation and recovery of the measure (`GE-S3-continue`)

For a real-analytic closed oriented surface `(M, g)` and an admissible
probability `μ` whose positive angular part `u` equals a constant `a` on a
nonempty open set `V` and satisfies the one-sided analytic wavefront bound
`⟪ξ, L (0, 1)⟫ > 0`:
1. We equip `UnitSphere g` with its connected real-analytic angular-frame
   atlas and linearly extend `w = u - a · pairing (liouville g)` off smooth
   tests.
2. We build the chart distribution `v - a • v_L` via `StrictPositive.chartDist`
   and prove `v_L` has a positive real-analytic coordinate density in every
   `AngularFrame o ω`.
3. By `HasAnalyticRepresentative.isAnalyticDirection` and
   `IsAnalyticDirection.sub`, subtracting `a • v_L` adds no analytic wavefront
   directions, so the wavefront of `v - a • v_L` contains no opposite pair.
4. `GE-T2.10` (`externalUniqueContinuation`) propagates `w = 0` to all smooth
   tests; evaluating at `1` gives `a = 0` and `u = 0` on smooth tests.
5. `GE-L2.6` (`positiveModes`) plus smooth uniform approximation
   (`Mathlib.Geometry.Manifold.SmoothApprox`) recovers `μ = liouville g`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real TauCeti
open GrassmannianEquidistribution.Surface GrassmannianEquidistribution.Microlocal
open GrassmannianYangyang.Provider.StrictPositive
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric Distributions
open scoped RealInnerProductSpace ComplexConjugate

namespace GrassmannianYangyang.Provider

section ManifoldAndLiouville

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
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Step 1 helper: `ContMDiff` in the analytic angular-frame atlas coincides with `SmoothTest o`. -/
private theorem contMDiff_iff_smoothTest {f : S → ℂ} :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    letI := AngularFrame.chartedSpace o L
    ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ f ↔ SmoothTest o f := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : RA := ha.bundle
  let _ := AngularFrame.chartedSpace o L
  have _ := AngularFrame.isManifold o L
  constructor
  · intro hf z
    let c := AngularFrame.atPoint o z
    have hz : z ∈ (chartAt E z).source := mem_chart_source E z
    apply SmoothAtDirection.of_chart (c := toSmoothFrame c) (AngularFrame.mem_atPoint o z)
    have hfz : ContMDiffAt 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ f ((chartAt E z).symm (chartAt E z z)) := by
      rw [(chartAt E z).left_inv hz]
      exact hf z
    exact (hfz.comp _ (contMDiffOn_chart_symm.contMDiffAt
      ((chartAt E z).open_target.mem_nhds ((chartAt E z).map_source hz)))).contDiffAt
  · intro hf z
    have hz : z ∈ (chartAt E z).source := mem_chart_source E z
    have hd : ContDiffAt ℝ ∞ (f ∘ (chartAt E z).symm) (chartAt E z z) :=
      hf z (toSmoothFrame (AngularFrame.atPoint o z)) (AngularFrame.mem_atPoint o z)
    refine (hd.contMDiffAt.comp z (contMDiffOn_chart.contMDiffAt
      ((chartAt E z).open_source.mem_nhds hz))).congr_of_eventuallyEq ?_
    filter_upwards [(chartAt E z).open_source.mem_nhds hz] with y hy
    exact congrArg f ((chartAt E z).left_inv hy).symm

omit [Fact (finrank ℝ B = 2)] [T2Space M] [ConnectedSpace M] in
/-- Step 2 helper: the Riemannian area measure has a positive real-analytic coordinate density
in every base chart `chartAt B x`. -/
private theorem analytic_area_density [MeasurableSpace B] [BorelSpace B]
    (ha : g.IsAnalytic) (x : M) :
    ∃ ρ : B → ℝ, AnalyticOnNhd ℝ ρ (chartAt B x).target ∧
      (∀ y ∈ (chartAt B x).target, 0 < ρ y) ∧
      ∀ F : M → ℂ, Continuous F → HasCompactSupport F →
        tsupport F ⊆ (chartAt B x).source →
        (∫ y, F y ∂(g.area : Measure M)) =
          ∫ y in (chartAt B x).target, ρ y • F ((chartAt B x).symm y) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : RA := ha.bundle
  let e := chartAt B x
  have he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, B) ω M := IsManifold.chart_mem_maximalAtlas x
  have hd := contMDiffOn_symm_of_mem_maximalAtlas he
  have hinj (y : B) (hy : y ∈ e.target) :
      Function.Injective (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) e.symm y) := by
    obtain ⟨A, hA⟩ :=
      (e.isLocalDiffeomorphAt_symm_of_mem_maximalAtlas he hy).isInvertible_mfderiv (by simp)
    rw [← hA]
    exact A.injective
  let b := Module.finBasis ℝ B
  let d := b.addHaar.addHaarScalarFactor volume
  let ρ : B → ℝ := fun y ↦ d * riemannianJacobian (I := 𝓘(ℝ, B)) b e.symm y
  have hr : ContDiffOn ℝ ω ρ e.target :=
    contDiffOn_const.mul (contDiffOn_riemannianJacobian b hd (by simp) e.open_target hinj)
  refine ⟨ρ, fun y hy ↦ (hr.contDiffAt (e.open_target.mem_nhds hy)).analyticAt,
    fun y hy ↦ mul_pos
      (NNReal.coe_pos.2 (Measure.addHaarScalarFactor_pos_of_isAddHaarMeasure _ _))
      (riemannianJacobian_pos b (hinj y hy)), ?_⟩
  intro F _ _ hs
  have _ := g.continuous_metric
  change (∫ y, F y ∂riemannianVolume 𝓘(ℝ, B) M) = _
  rw [← setIntegral_eq_integral_of_forall_compl_eq_zero
      (fun y hy ↦ image_eq_zero_of_notMem_tsupport (fun h ↦ hy (hs h))),
    ← e.symm_image_target_eq_source,
    b.setIntegral_riemannianVolume_image_of_injOn rfl e.open_target.measurableSet e.symm.injOn
      (fun y hy ↦ (hd.contMDiffAt (e.open_target.mem_nhds hy)).mdifferentiableAt (by simp)),
    Measure.isAddLeftInvariant_eq_smul b.addHaar volume]
  simp [integral_smul_nnreal_measure, NNReal.smul_def, Complex.real_smul, ← integral_const_mul,
    mul_assoc, ρ, e, d]

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Step 2 helper: fiberwise angular integral of a continuous function supported
inside `c.source`. -/
private theorem angular_branch_integral :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ (c : AngularFrame o ω) {x : B} (_ : x ∈ c.baseDomain) {F : S → ℂ},
      Continuous F → tsupport F ⊆ c.source →
      (∫ z, F z ∂(g.angular ((chartAt B c.center).symm x) : Measure S)) =
        (2 * π)⁻¹ • ∫ t in Ioo (c.δ - π / 2) (c.δ + π / 2), F ((c.chart L).symm (L (x, t))) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : RA := ha.bundle
  let _ : MeasurableSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have _ : BorelSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  intro c x hx F hF hsupp
  have hcenter : L (x, c.δ) ∈ c.target L := by
    refine ⟨hx.1, hx.2, ?_, ?_⟩ <;>
      simp only [angleCoord_apply] <;> linarith [Real.pi_pos]
  let zc : S := (c.chart L).symm (L (x, c.δ))
  let z₀ : S := turn o ((-c.δ : ℝ) : Θ) zc
  have hval (t : ℝ) : (turn o (t : Θ) z₀).val = c.decode L (L (x, t)) := by
    have hrot : turn o (t : Θ) z₀ = rotate o (t - c.δ) zc := by
      dsimp only [z₀]
      rw [← turn_add, ← AddCircle.coe_add, ← sub_eq_add_neg, turn_coe]
    have hzc_eq : zc = ⟨c.decode L (L (x, c.δ)), c.decode_unit L hcenter⟩ :=
      Subtype.ext (c.chart_symm_val L hcenter)
    rw [hrot, hzc_eq, ← c.decode_rotate L hcenter (t - c.δ)]
    congr 1
    apply (L).symm.injective
    rw [map_add, map_smul, (L).symm_apply_apply, (L).symm_apply_apply]
    ext <;> simp
  have hproj : z₀.val.proj = (chartAt B c.center).symm x := by
    have h0 := hval 0
    rw [AddCircle.coe_zero, turn_zero] at h0
    change z₀.val.proj = _
    rw [h0]
    change (chartAt B c.center).symm (baseCoord L (L (x, 0))) = _
    rw [baseCoord_apply]
  have hturn_cont : Continuous (fun t : Θ ↦ turn o t z₀) :=
    (continuous_turn o).comp (continuous_id.prodMk continuous_const)
  rw [← hproj]
  change (∫ z, F z ∂(GrassmannianEquidistribution.UnitTangent.angularLaw
    (I := 𝓘(ℝ, B)) z₀.val.proj : Measure S)) = _
  have : Fact (0 < 2 * π) := ⟨Real.two_pi_pos⟩
  rw [← map_turn_haar o z₀, integral_map hturn_cont.measurable.aemeasurable
    hF.aestronglyMeasurable, AddCircle.integral_haarAddCircle,
    ← AddCircle.integral_preimage (2 * π) (c.δ - π / 2)]
  congr 1
  have hsub : Ioo (c.δ - π / 2) (c.δ + π / 2) ⊆ Ioc (c.δ - π / 2) (c.δ - π / 2 + 2 * π) :=
    fun t ht ↦ ⟨ht.1, by linarith [ht.2, Real.pi_pos]⟩
  rw [setIntegral_eq_of_subset_of_forall_sdiff_eq_zero measurableSet_Ioc hsub]
  · apply setIntegral_congr_fun measurableSet_Ioo
    intro t ht
    have hwt : L (x, t) ∈ c.target L :=
      ⟨hx.1, hx.2, by simp only [angleCoord_apply]; linarith [ht.1],
        by simp only [angleCoord_apply]; linarith [ht.2]⟩
    have hpt : turn o (t : Θ) z₀ = (c.chart L).symm (L (x, t)) :=
      Subtype.ext ((hval t).trans (c.chart_symm_val L hwt).symm)
    exact congrArg F hpt
  · rintro t ⟨ht_ioc, ht_not⟩
    apply image_eq_zero_of_notMem_tsupport
    intro hmem
    have hsrc : turn o (t : Θ) z₀ ∈ c.source := hsupp hmem
    have hinner : 0 < inner ℝ (direction c.s ((chartAt B c.center).symm x) c.δ)
        (direction c.s ((chartAt B c.center).symm x) t) := by
      have h2 := hsrc.2
      rw [hval t] at h2
      dsimp only [AngularFrame.decode] at h2
      rw [baseCoord_apply, angleCoord_apply] at h2
      exact h2
    rw [(inner_direction (c.ortho _ hx.2) c.δ t).1] at hinner
    have hge : c.δ + π / 2 ≤ t := le_of_not_gt fun hlt ↦ ht_not ⟨ht_ioc.1, hlt⟩
    have hle : t - c.δ ≤ 3 * π / 2 := by linarith [ht_ioc.2]
    have hcos_nonpos : Real.cos (t - c.δ) ≤ 0 := by
      have h1 : π / 2 ≤ t - c.δ := by linarith
      have h2 : t - c.δ ≤ 3 * π / 2 := hle
      have hrew : Real.cos (t - c.δ) = -Real.sin (t - c.δ - π / 2) := by
        have := Real.sin_add_pi_div_two (t - c.δ - π / 2)
        have harg : t - c.δ - π / 2 + π / 2 = t - c.δ := by ring
        rw [harg] at this
        have hsin := Real.cos_add_pi_div_two (t - c.δ - π / 2)
        rw [harg] at hsin
        exact hsin
      rw [hrew]
      have hsin_nn : 0 ≤ Real.sin (t - c.δ - π / 2) :=
        Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
      linarith
    linarith

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Step 2 helper: a chart-supported real test extends by zero to a continuous function
with `tsupport` inside `c.source`. -/
private theorem chart_indicator_cont_supp :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ (c : AngularFrame o ω) (φ : 𝓓(c.domain L, ℝ)),
      let F : S → ℂ := c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ))
      Continuous F ∧ tsupport F ⊆ c.source := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : RA := ha.bundle
  intro c φ F
  have hF_smooth : SmoothTest o F := by
    convert smoothTest_indicator_chart o c
      (TestFunction.postcompCLM (𝕜 := ℝ) Complex.ofRealCLM φ) using 1
    ext z; by_cases hz : z ∈ c.source <;> simp [F, hz]
  refine ⟨hF_smooth.continuous, ?_⟩
  have hK_cpt : IsCompact ((c.chart L).symm '' tsupport φ) :=
    φ.hasCompactSupport.isCompact.image_of_continuousOn
      ((c.chart L).continuousOn_symm.mono φ.tsupport_subset)
  have hsub : Function.support F ⊆ (c.chart L).symm '' tsupport φ := by
    intro z hz
    have hzs : z ∈ c.source := by by_contra hns; exact hz (by simp [F, hns])
    have hφz : φ (c.chart L z) ≠ 0 := fun h0 ↦ hz (by simp [F, hzs, h0])
    exact ⟨c.chart L z, subset_tsupport _ hφz, (c.chart L).left_inv hzs⟩
  exact (closure_minimal hsub hK_cpt.isClosed).trans
    (image_subset_iff.mpr fun w hw ↦ (c.chart L).map_target (φ.tsupport_subset hw))

omit [ConnectedSpace M] in
/-- Step 2 helper: continuity, support, and branch formula for the fiberwise angular average
of a chart-supported test `φ : 𝓓(c.domain L, ℝ)`. -/
private theorem angular_avg_test_props :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ (c : AngularFrame o ω) (φ : 𝓓(c.domain L, ℝ)),
      let F : S → ℂ := c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ))
      let H : M → ℂ := fun x ↦ ∫ z, F z ∂(g.angular x : Measure S)
      Continuous F ∧ Continuous H ∧ tsupport H ⊆ c.U ∧
      ∀ x ∈ c.U, H x = (2 * π)⁻¹ • ∫ t in Ioo (c.δ - π / 2) (c.δ + π / 2),
        (φ (L (chartAt B c.center x, t)) : ℂ) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : RA := ha.bundle
  let _ : MeasurableSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have _ : BorelSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  intro c φ F H
  obtain ⟨hF_cont, hF_supp⟩ := chart_indicator_cont_supp g o ha c φ
  have hH_zero_out {x : M} (hx : x ∉ c.U) : H x = 0 := by
    have hbase : (g.angular x : Measure S) (g.base ⁻¹' {x}ᶜ) = 0 := by
      rw [← Measure.map_apply g.base.continuous.measurable (measurableSet_singleton x).compl]
      have hmap := congrArg (fun ν : Measure M ↦ ν {x}ᶜ)
        (GrassmannianEquidistribution.UnitTangent.angularLaw_projection (I := 𝓘(ℝ, B)) x)
      change (Measure.map (GrassmannianEquidistribution.UnitTangent.footpoint 𝓘(ℝ, B) M)
        (GrassmannianEquidistribution.UnitTangent.angularLaw (I := 𝓘(ℝ, B)) x).toMeasure) {x}ᶜ = 0
      simpa [Measure.dirac_apply] using hmap
    have hbase' : (g.angular x : Measure S) (g.base ⁻¹' {x})ᶜ = 0 := by
      rwa [← Set.preimage_compl]
    have hae : ∀ᵐ z ∂(g.angular x : Measure S), F z = 0 := by
      filter_upwards [compl_mem_ae_iff.mpr hbase'] with z hz
      have hz_proj : z.val.proj = x := by
        have hmem : g.base z ∈ ({x} : Set M) := by simpa only [compl_compl, mem_preimage] using hz
        exact mem_singleton_iff.mp hmem
      have hns : z ∉ c.source := fun hs ↦ hx (hz_proj ▸ hs.1)
      simp [F, hns]
    simpa only [H] using integral_eq_zero_of_ae hae
  have hH_on {x : M} (hx : x ∈ c.U) :
      H x = (2 * π)⁻¹ • ∫ t in Ioo (c.δ - π / 2) (c.δ + π / 2),
        (φ (L (chartAt B c.center x, t)) : ℂ) := by
    have hbx : chartAt B c.center x ∈ c.baseDomain :=
      ⟨(chartAt B c.center).map_source (c.sub hx),
        by rwa [mem_preimage, (chartAt B c.center).left_inv (c.sub hx)]⟩
    have hbr := angular_branch_integral g o ha c hbx hF_cont hF_supp
    rw [(chartAt B c.center).left_inv (c.sub hx)] at hbr
    rw [show H x = _ from hbr]
    congr 1
    apply setIntegral_congr_fun measurableSet_Ioo
    intro t ht
    have hwt : L (chartAt B c.center x, t) ∈ c.target L :=
      ⟨hbx.1, hbx.2, by simp only [angleCoord_apply]; linarith [ht.1],
        by simp only [angleCoord_apply]; linarith [ht.2]⟩
    have hsrc : (c.chart L).symm (L (chartAt B c.center x, t)) ∈ c.source :=
      (c.chart L).map_target hwt
    simp only [indicator_of_mem hsrc, (c.chart L).right_inv hwt]
  have hH_supp : tsupport H ⊆ c.U := by
    let K_M : Set M := (chartAt B c.center).symm '' (baseCoord L '' tsupport φ)
    have hKM_sub : K_M ⊆ c.U := by
      rintro _ ⟨y, ⟨w, hw, rfl⟩, rfl⟩; exact (φ.tsupport_subset hw).2.1
    have hKM_cpt : IsCompact K_M :=
      (φ.hasCompactSupport.isCompact.image (baseCoord L).continuous).image_of_continuousOn
        ((chartAt B c.center).continuousOn_symm.mono (by
          rintro _ ⟨w, hw, rfl⟩; exact (φ.tsupport_subset hw).1))
    refine (closure_minimal ?_ hKM_cpt.isClosed).trans hKM_sub
    intro x hx_supp
    by_contra hx_not
    by_cases hxU : x ∈ c.U
    · apply hx_supp
      rw [hH_on hxU]
      have hzero : ∀ t ∈ Ioo (c.δ - π / 2) (c.δ + π / 2),
          (φ (L (chartAt B c.center x, t)) : ℂ) = 0 := by
        intro t _
        have hnot_mem : L (chartAt B c.center x, t) ∉ tsupport φ := fun hmem ↦ hx_not
          ⟨chartAt B c.center x, ⟨L (chartAt B c.center x, t), hmem, baseCoord_apply (L) _ _⟩,
            (chartAt B c.center).left_inv (c.sub hxU)⟩
        rw [image_eq_zero_of_notMem_tsupport hnot_mem, Complex.ofReal_zero]
      rw [setIntegral_eq_zero_of_forall_eq_zero hzero, smul_zero]
    · exact hx_supp (hH_zero_out hxU)
  have hH_cont : Continuous H := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hxU : x ∈ c.U
    · obtain ⟨C, hC⟩ := φ.hasCompactSupport.exists_bound_of_continuous φ.continuous
      let G : M → ℝ → ℂ := fun y t ↦ (φ (L (chartAt B c.center y, t)) : ℂ)
      have hG_lim : ContinuousAt (fun y ↦ ∫ t in Ioo (c.δ - π / 2) (c.δ + π / 2), G y t) x := by
        refine continuousAt_of_dominated (bound := fun _ ↦ C) ?_ ?_ ?_ ?_
        · exact Eventually.of_forall fun y ↦
            (Complex.continuous_ofReal.comp (φ.continuous.comp
              ((L).continuous.comp (continuous_const.prodMk continuous_id)))).aestronglyMeasurable
        · exact Eventually.of_forall fun y ↦ ae_of_all _ fun t ↦ by
            simpa only [G, Complex.norm_real] using hC (L (chartAt B c.center y, t))
        · exact integrableOn_const (by rw [Real.volume_Ioo]; exact ENNReal.ofReal_lt_top.ne)
        · exact ae_of_all _ fun t ↦
            (Complex.continuous_ofReal.comp (φ.continuous.comp (L).continuous)).continuousAt.comp
              (((chartAt B c.center).continuousAt (c.sub hxU)).prodMk continuousAt_const)
      refine ((continuousAt_const (y := ((2 * π)⁻¹ : ℝ))).smul hG_lim).congr ?_
      filter_upwards [c.isOpen.mem_nhds hxU] with y hy
      exact (hH_on hy).symm
    · have hnot_mem : x ∉ tsupport H := fun h ↦ hxU (hH_supp h)
      exact continuousAt_const.congr (notMem_tsupport_iff_eventuallyEq.mp hnot_mem).symm
  exact ⟨hF_cont, hH_cont, hH_supp, fun x hx ↦ hH_on hx⟩

/-- Step 2 helper: for any real test `φ : 𝓓(c.domain L, ℝ)`, the Liouville integral of its
zero extension equals the Lebesgue integral against a positive real-analytic coordinate density. -/
private theorem liouville_chart_density_integral [MeasurableSpace B] [BorelSpace B] :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ c : AngularFrame o ω, ∃ density : E → ℝ, AnalyticOnNhd ℝ density (c.target L) ∧
      ∀ φ : 𝓓(c.domain L, ℝ),
        pairing (liouville g).toMeasure
          (c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ))) =
          ∫ w, φ w • (density w : ℂ) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : RA := ha.bundle
  let _ : MeasurableSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have _ : BorelSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  let _ : CompactSpace S := g.sphere_compact
  intro c
  obtain ⟨ρ, hρ_an, _, hρ_int⟩ := analytic_area_density g ha c.center
  let A : ℝ := (g.area : Measure M).real univ
  let density : E → ℝ := fun w ↦ A⁻¹ * (ρ (baseCoord L w) * (2 * π)⁻¹)
  have hD_an : AnalyticOnNhd ℝ density (c.target L) := fun w hw ↦
    analyticAt_const.mul (((hρ_an _ hw.1).comp ((baseCoord L).analyticAt w)).mul analyticAt_const)
  refine ⟨density, hD_an, fun φ ↦ ?_⟩
  let F : S → ℂ := c.source.indicator (fun z ↦ (φ (c.chart L z) : ℂ))
  let H : M → ℂ := fun x ↦ ∫ z, F z ∂(g.angular x : Measure S)
  obtain ⟨hF_cont, hH_cont, hH_supp, hH_on⟩ := angular_avg_test_props g o ha c φ
  have hliou : pairing (liouville g).toMeasure F = A⁻¹ • ∫ x, H x ∂(g.area : Measure M) := by
    have hF_int : Integrable F (liouville g).toMeasure :=
      hF_cont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    change ∫ z, F z ∂((g.areaProbability : Measure M).bind
      (fun x ↦ (g.angular x : Measure S))) = _
    rw [Measure.integral_bind
      (GrassmannianEquidistribution.measurable_conditional_law g.angular).aemeasurable hF_int]
    change ∫ x, H x ∂(g.areaProbability : Measure M) = _
    rw [GrassmannianEquidistribution.SmoothMetric.areaProbability,
      FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero,
      integral_smul_nnreal_measure]
    rfl
  rw [hliou, hρ_int H hH_cont (HasCompactSupport.of_compactSpace _) (hH_supp.trans c.sub)]
  rw [setIntegral_eq_of_subset_of_forall_sdiff_eq_zero
    (chartAt B c.center).open_target.measurableSet
    (show c.baseDomain ⊆ (chartAt B c.center).target from inter_subset_left)]
  · have htarget_pre : L ⁻¹' c.target L = c.baseDomain ×ˢ Ioo (c.δ - π / 2) (c.δ + π / 2) := by
      ext ⟨y, t⟩
      simp only [mem_preimage, AngularFrame.target, mem_ofPred_eq, baseCoord_apply,
        angleCoord_apply, AngularFrame.baseDomain, mem_prod, mem_Ioo, mem_inter_iff]
      exact ⟨fun ⟨h1, h2, h3, h4⟩ ↦ ⟨⟨h1, h2⟩, by linarith, by linarith⟩,
        fun ⟨⟨h1, h2⟩, h3, h4⟩ ↦ ⟨h1, h2, by linarith, by linarith⟩⟩
    have hhe : MeasurePreserving L volume volume := WithLp.volume_preserving_toLp _ _
    have hG_int : IntegrableOn (fun w : E ↦ φ w • (density w : ℂ)) (c.target L) volume := by
      have hc_on : ContinuousOn (fun w : E ↦ φ w • (density w : ℂ)) (c.target L) :=
        φ.continuous.continuousOn.smul
          (Complex.continuous_ofReal.comp_continuousOn fun w hw ↦
            (hD_an w hw).continuousAt.continuousWithinAt)
      refine IntegrableOn.of_inter_support (c.open_target L).measurableSet ?_
      exact ((hc_on.mono φ.tsupport_subset).integrableOn_compact
        φ.hasCompactSupport.isCompact).mono_set fun w ⟨_, hne⟩ ↦
        subset_tsupport _ (left_ne_zero_of_smul hne)
    have hprod_int : IntegrableOn (fun p : B × ℝ ↦ φ (L p) • (density (L p) : ℂ))
        (c.baseDomain ×ˢ Ioo (c.δ - π / 2) (c.δ + π / 2)) volume := by
      rw [← htarget_pre]
      exact (hhe.integrableOn_comp_preimage (L).toHomeomorph.measurableEmbedding).mpr hG_int
    have hrhs_set : (∫ w, φ w • (density w : ℂ)) =
        ∫ w in c.target L, φ w • (density w : ℂ) := by
      symm
      exact setIntegral_eq_integral_of_forall_compl_eq_zero fun w hw ↦ by
        simp [image_eq_zero_of_notMem_tsupport (fun h ↦ hw (φ.tsupport_subset h))]
    rw [hrhs_set, ← hhe.setIntegral_preimage_emb (L).toHomeomorph.measurableEmbedding,
      htarget_pre, Measure.volume_eq_prod, setIntegral_prod _ hprod_int, ← integral_smul]
    apply setIntegral_congr_fun c.isOpen_baseDomain.measurableSet
    intro y hy
    dsimp only
    rw [show H ((chartAt B c.center).symm y) = _ from hH_on _ hy.2,
      (chartAt B c.center).right_inv hy.1, ← integral_smul, ← integral_smul, ← integral_smul]
    apply setIntegral_congr_fun measurableSet_Ioo
    intro t _
    simp only [density, baseCoord_apply, Complex.real_smul, Complex.ofReal_mul]
    ring
  · rintro y ⟨hy, hnot⟩
    have hnot_supp : (chartAt B c.center).symm y ∉ tsupport H :=
      fun h ↦ hnot ⟨hy, hH_supp h⟩
    rw [show H ((chartAt B c.center).symm y) = 0 from image_eq_zero_of_notMem_tsupport hnot_supp,
      smul_zero]

end ManifoldAndLiouville

section ContinuationMain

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
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

omit [IsManifold 𝓘(ℝ, B) ω M] in
/-- Step 1 helper: linear extension of `f ↦ u f - a * pairing (liouville g) f` from smooth tests
to all functions `S → ℂ`. -/
private theorem exists_linear_extension (u : D)
    (hu : letI : R := ⟨g.toRiemannianMetric⟩; IsDistribution o u) (a : ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∃ w : (S → ℂ) →ₗ[ℂ] ℂ, ∀ f : S → ℂ, SmoothTest o f →
      w f = u f - a * pairing (liouville g).toMeasure f := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have _ : BorelSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  let P : Submodule ℂ (S → ℂ) :=
    { carrier := {f | SmoothTest o f}
      zero_mem' := smoothTest_const 0
      add_mem' := fun hf hg ↦ hf.add hg
      smul_mem' := fun c _ hf ↦ (smoothTest_const c).mul hf }
  have hm := pairing_distribution (o := o) (liouville g).toMeasure
  have hw_dist : IsDistribution o (fun f ↦ u f - a * pairing (liouville g).toMeasure f) :=
    hu.sub (hm.const_mul a)
  let w₀ : P →ₗ[ℂ] ℂ :=
    { toFun := fun f ↦ u f.1 - a * pairing (liouville g).toMeasure f.1
      map_add' := fun f g' ↦ hw_dist.1 f.1 g'.1 f.2 g'.2
      map_smul' := fun c f ↦ hw_dist.2.1 c f.1 f.2 }
  obtain ⟨proj, hproj⟩ := P.subtype.exists_leftInverse_of_injective P.ker_subtype
  refine ⟨w₀.comp proj, fun f hf ↦ ?_⟩
  have hpi : proj (P.subtype ⟨f, hf⟩) = ⟨f, hf⟩ := LinearMap.congr_fun hproj ⟨f, hf⟩
  change w₀ (proj (P.subtype ⟨f, hf⟩)) = _
  rw [hpi]
  rfl

/-- Step 5 helper: equality on smooth real functions on compact `S` implies equality of
probability measures `μ = liouville g`. -/
private theorem prob_eq_of_eq_on_smooth (μ : ProbabilityMeasure S)
    (heq : letI : R := ⟨g.toRiemannianMetric⟩; letI : RA := ha.bundle;
      letI := AngularFrame.chartedSpace o L;
      ∀ f : S → ℝ, ContMDiff 𝓘(ℝ, E) 𝓘(ℝ) ∞ f →
        (∫ z, f z ∂μ.toMeasure) = ∫ z, f z ∂(liouville g).toMeasure) :
    μ = liouville g := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : RA := ha.bundle
  let _ := AngularFrame.chartedSpace o L
  have _ := AngularFrame.isManifold o L
  let _ : MeasurableSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have _ : BorelSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  let _ : CompactSpace S := g.sphere_compact
  let _ : MetrizableSpace S := g.sphereMetrizable
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro ψ
  apply eq_of_forall_dist_le
  intro ε hε
  have hδ : 0 < ε / 2 := half_pos hε
  obtain ⟨u, hu_dist, _⟩ :=
    ψ.continuous.exists_contMDiff_approx 𝓘(ℝ, E) ⊤ continuous_const (fun _ ↦ hδ)
  have hu_sm : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ) ∞ (u : S → ℝ) := u.contMDiff.of_le (by simp)
  have hbound (ν : ProbabilityMeasure S) :
      dist (∫ z, ψ z ∂ν.toMeasure) (∫ z, u z ∂ν.toMeasure) ≤ ε / 2 := by
    have h1 : Integrable (fun z ↦ ψ z) ν.toMeasure :=
      ψ.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    have h2 : Integrable (fun z ↦ u z) ν.toMeasure :=
      hu_sm.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    rw [dist_eq_norm, ← integral_sub h1 h2]
    have hb : ∀ᵐ z ∂ν.toMeasure, ‖ψ z - u z‖ ≤ ε / 2 := Eventually.of_forall fun z ↦ by
      rw [← dist_eq_norm, dist_comm]; exact (hu_dist z).le
    simpa only [probReal_univ, mul_one] using norm_integral_le_of_norm_le_const hb
  have htri := dist_triangle_right
    (∫ z, ψ z ∂μ.toMeasure) (∫ z, ψ z ∂(liouville g).toMeasure) (∫ z, u z ∂μ.toMeasure)
  have hμ := hbound μ
  have hm := hbound (liouville g)
  rw [← heq u hu_sm] at hm
  linarith

/-- Step 2 + 3 helper: build the chart distribution `v - a • v_L` for `w` and verify its
analytic wavefront contains no opposite pair. -/
private theorem chartLaw_sub_constant [MeasurableSpace B] [BorelSpace B] (u : D) (a : ℂ)
    (hu_dist : letI : R := ⟨g.toRiemannianMetric⟩; IsDistribution o u)
    (w : (S → ℂ) →ₗ[ℂ] ℂ)
    (hw_eq : letI : R := ⟨g.toRiemannianMetric⟩;
      ∀ f : S → ℂ, SmoothTest o f → w f = u f - a * pairing (liouville g).toMeasure f)
    (hWF : letI : R := ⟨g.toRiemannianMetric⟩; letI : RA := ha.bundle;
      ∀ (c : AngularFrame o ω) (v : 𝓓'(⟨c.target L, c.open_target L⟩, ℂ)),
        (∀ φ : 𝓓(⟨c.target L, c.open_target L⟩, ℂ),
          v.complexPairing φ = u (c.source.indicator (φ ∘ c.chart L))) →
        ∀ (z : S) (ξ : E), z ∈ c.source → (c.chart L z, ξ) ∈ analyticWaveFront v →
          0 < ⟪ξ, L (0, 1)⟫) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    letI := AngularFrame.chartedSpace o L
    ∀ x : S,
      let e := chartAt E x
      let U : Opens E := ⟨e.target, e.open_target⟩
      ∃ v' : 𝓓'(U, ℂ), (∀ φ : 𝓓(U, ℂ), v'.complexPairing φ =
        w (e.source.indicator (fun y ↦ φ (e y)))) ∧
        ∀ p ξ : E, (p, ξ) ∈ analyticWaveFront v' → (p, -ξ) ∉ analyticWaveFront v' := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : RA := ha.bundle
  let _ := AngularFrame.chartedSpace o L
  let _ : MeasurableSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have _ : BorelSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  let _ : CompactSpace S := g.sphere_compact
  intro x
  let c := AngularFrame.atPoint o x
  let v : 𝓓'(c.domain L, ℂ) := chartDist o u hu_dist c
  let vL : 𝓓'(c.domain L, ℂ) :=
    chartDist o (pairing (liouville g).toMeasure) (pairing_distribution _) c
  let v' : 𝓓'(c.domain L, ℂ) := v - a • vL
  obtain ⟨density, hD_an, hD_int⟩ := liouville_chart_density_integral g o ha c
  refine ⟨v', ?_, ?_⟩
  · intro φ
    let φ' : 𝓓(c.domain L, ℂ) := φ
    have hsm : SmoothTest o (c.source.indicator (φ' ∘ c.chart L)) :=
      smoothTest_indicator_chart o c φ'
    have hpair_sub : (v - a • vL).complexPairing φ' =
        v.complexPairing φ' - a * vL.complexPairing φ' := by
      rw [Distribution.complexPairing_apply, Distribution.complexPairing_apply,
        Distribution.complexPairing_apply]
      change (v _ - a * vL _) + Complex.I * (v _ - a * vL _) = _
      ring
    change (v - a • vL).complexPairing φ' = w (c.source.indicator (φ' ∘ c.chart L))
    rw [hpair_sub, chartDist_lawOn o u hu_dist c φ',
      chartDist_lawOn o (pairing (liouville g).toMeasure) (pairing_distribution _) c φ',
      hw_eq _ hsm]
  · intro p ξ hpξ hpneg
    have hreg_aL (q : E) (hq : q ∈ c.domain L) : HasAnalyticRepresentative (a • vL) q := by
      refine ⟨c.target L, c.open_target L, hq, subset_rfl, fun y ↦ a * (density y : ℂ),
        fun y hy ↦ analyticAt_const.mul ((Complex.ofRealCLM.analyticAt _).comp (hD_an y hy)),
        fun ψ _ ↦ ?_⟩
      change a * pairing (liouville g).toMeasure
        (c.source.indicator (fun z ↦ (ψ (c.chart L z) : ℂ))) = _
      have hψ := hD_int ψ
      rw [hψ, ← integral_const_mul]
      apply integral_congr_ae
      filter_upwards with y
      simp only [Complex.real_smul]; ring
    have hwf_sub {η : E} (hη : (p, η) ∈ analyticWaveFront v') : (p, η) ∈ analyticWaveFront v :=
      ⟨hη.1, hη.2.1, fun hv_dir ↦
        hη.2.2 (hv_dir.sub ((hreg_aL p hη.1).isAnalyticDirection η) hη.1)⟩
    have hwf1 := hwf_sub hpξ
    have hwf2 := hwf_sub hpneg
    let z : S := (c.chart L).symm p
    have hz_src : z ∈ c.source := (c.chart L).map_target hpξ.1
    have hcz : c.chart L z = p := (c.chart L).right_inv hpξ.1
    have hpos1 : 0 < ⟪ξ, L (0, 1)⟫ := hWF c v (chartDist_lawOn o u hu_dist c) z ξ hz_src
      (hcz.symm ▸ hwf1)
    have hpos2 : 0 < ⟪-ξ, L (0, 1)⟫ := hWF c v (chartDist_lawOn o u hu_dist c) z (-ξ) hz_src
      (hcz.symm ▸ hwf2)
    rw [inner_neg_left] at hpos2
    linarith

/-- GE-S3-continue. Positive cone excludes opposite directions. -/
theorem continuation (μ : ProbabilityMeasure S) (h : μ ∈ admissible g)
    (u : D) (a : ℂ) (V : Set S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    let Part := fun (μ : ProbabilityMeasure S) (u : D) ↦
      (verticalModes g o u).1 ∧ ∀ f : S → ℂ, SmoothTest o f →
        Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n,
          ∫ z, dualMode o ((k:ℤ)+1) f z ∂μ.toMeasure) atTop (𝓝 (u f))
    let RegularOn := fun (u : D) (V : Set S) (f : S → ℂ) ↦
      RepresentsOn o (liouville g) u f V ∧ ∀ c : AngularFrame o ω, ∀ z : S, z ∈ V ∩ c.source →
        AnalyticAt ℝ (f ∘ (c.chart L).symm) (c.chart L z)
    let Ω := fun c : AngularFrame o ω ↦ (⟨c.target L, c.open_target L⟩ : Opens E)
    let lawOn := fun (c : AngularFrame o ω) (u : D) (v : 𝓓'(Ω c, ℂ)) ↦
      ∀ φ : 𝓓(Ω c, ℂ), v.complexPairing φ = u (c.source.indicator (φ ∘ c.chart L))
    Part μ u →
    (∀ (c : AngularFrame o ω) (v : 𝓓'(Ω c, ℂ)), lawOn c u v →
      ∀ (z : S) (ξ : E), z ∈ c.source → (c.chart L z, ξ) ∈ analyticWaveFront v →
        0 < ⟪ξ,L (0,1)⟫) →
    IsOpen V → V.Nonempty → RegularOn u V (fun _ ↦ a) →
    a = 0 ∧ μ = liouville g ∧ ∀ f : S → ℂ, SmoothTest o f → u f = 0 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : RA := ha.bundle
  let _ := AngularFrame.chartedSpace o L
  have _ := AngularFrame.isManifold o L
  let _ : MeasurableSpace B := borel B
  have _ : BorelSpace B := ⟨rfl⟩
  let _ : MeasurableSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have _ : BorelSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  let _ : CompactSpace S := g.sphere_compact
  let _ : SecondCountableTopology S := g.sphereSecondCountable
  have _ : ConnectedSpace S := GrassmannianEquidistribution.UnitTangent.connectedSpace 𝓘(ℝ, B) M
  intro Part RegularOn Ω lawOn hPart hWF hV_open hV_ne hReg
  obtain ⟨hu_dist, hu_part⟩ := hPart
  obtain ⟨w, hw_eq⟩ := exists_linear_extension g o u hu_dist a
  have hchartLaw := chartLaw_sub_constant g o ha u a hu_dist w hw_eq hWF
  have hzeroV : ∀ f : S → ℂ, ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ f → HasCompactSupport f →
      tsupport f ⊆ V → w f = 0 := by
    intro f hf _ hts
    have hf_sm : SmoothTest o f := (contMDiff_iff_smoothTest g o ha).mp hf
    rw [hw_eq f hf_sm, hReg.1.2 f hf_sm hts]
    simp only [functionPairing, pairing, integral_const_mul, sub_self]
  have hzero_univ := GrassmannianYangyang.externalUniqueContinuation.2
    (inferInstance : ConnectedSpace S) w hchartLaw V hV_open hV_ne hzeroV
  have hu_eq (f : S → ℂ) (hf : SmoothTest o f) : u f = a * pairing (liouville g).toMeasure f := by
    have h0 := hzero_univ f ((contMDiff_iff_smoothTest g o ha).mpr hf)
      (HasCompactSupport.of_compactSpace f) (subset_univ _)
    rw [hw_eq f hf] at h0
    exact sub_eq_zero.mp h0
  have hu_one : u (fun _ ↦ 1) = 0 := by
    have hsum_zero (n : ℕ) :
        (∑ k ∈ Finset.range n, ∫ z, dualMode o ((k : ℤ) + 1) (fun _ ↦ 1) z ∂μ.toMeasure) = 0 := by
      refine Finset.sum_eq_zero fun k _ ↦ ?_
      have hdm (z : S) : dualMode o ((k : ℤ) + 1) (fun _ ↦ 1) z = 0 := by
        have hne : -((k : ℤ) + 1) ≠ 0 := by omega
        have hm := GrassmannianEquidistribution.angularMoment_haar (-((k : ℤ) + 1)) hne
        simpa only [dualMode, mul_one, GrassmannianEquidistribution.angularMoment, neg_neg] using hm
      simp only [hdm, integral_zero]
    have ht := (hu_part (fun _ ↦ 1) (smoothTest_const 1)).congr (fun n ↦ hsum_zero n)
    exact tendsto_nhds_unique ht tendsto_const_nhds
  have ha_zero : a = 0 := by
    have h1 := hu_eq (fun _ ↦ 1) (smoothTest_const 1)
    rw [hu_one] at h1
    have hp1 : pairing (liouville g).toMeasure (fun _ ↦ 1) = 1 := by
      simp [pairing]
    rw [hp1, mul_one] at h1
    exact h1.symm
  have hu_zero : ∀ f : S → ℂ, SmoothTest o f → u f = 0 := fun f hf ↦ by
    rw [hu_eq f hf, ha_zero, zero_mul]
  refine ⟨ha_zero, ?_, hu_zero⟩
  obtain ⟨F, ⟨_, hF_series⟩, hF_real, _, _, _⟩ :=
    (GrassmannianYangyang.positiveModes g o).1 (pairing μ.toMeasure)
      ((GrassmannianYangyang.positiveModes g o).2 μ h)
  have hF_eq (f : S → ℂ) (hf : SmoothTest o f) : F f = pairing (liouville g).toMeasure f := by
    have ht1 := hF_series f hf
    have ht2 : Tendsto (fun n : ℕ ↦ pairing (liouville g).toMeasure f +
        2 * ∑ k ∈ Finset.range n, ∫ z, dualMode o ((k : ℤ) + 1) f z ∂μ.toMeasure)
        atTop (𝓝 (pairing (liouville g).toMeasure f + 2 * 0)) :=
      tendsto_const_nhds.add ((hu_zero f hf ▸ hu_part f hf).const_mul 2)
    rw [mul_zero, add_zero] at ht2
    exact tendsto_nhds_unique ht1 ht2
  refine prob_eq_of_eq_on_smooth g o ha μ fun f hf ↦ ?_
  have hf_c : SmoothTest o (fun z ↦ (f z : ℂ)) :=
    (contMDiff_iff_smoothTest g o ha).mp (Complex.ofRealCLM.contDiff.contMDiff.comp hf)
  have hreal := hF_real (fun z ↦ (f z : ℂ)) hf_c
  have hconj_eq : (fun z ↦ conj ((f z : ℂ))) = fun z ↦ (f z : ℂ) := by
    ext z; exact Complex.conj_ofReal (f z)
  rw [hconj_eq, hF_eq _ hf_c] at hreal
  have hreal_l : conj (pairing (liouville g).toMeasure (fun z ↦ (f z : ℂ))) =
      pairing (liouville g).toMeasure (fun z ↦ (f z : ℂ)) := by
    simp only [pairing, integral_complex_ofReal, Complex.conj_ofReal]
  rw [hreal_l] at hreal
  have heq_c : pairing (liouville g).toMeasure (fun z ↦ (f z : ℂ)) =
      pairing μ.toMeasure (fun z ↦ (f z : ℂ)) := by
    linear_combination hreal
  have hre := congrArg Complex.re heq_c
  simpa only [pairing, integral_complex_ofReal, Complex.ofReal_re] using hre.symm

end ContinuationMain

end GrassmannianYangyang.Provider
