module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.AngularChart

import GrassmannianYangyang.Frozen.Paper.StrictPositive
import GrassmannianYangyang.Frozen.Paper.JacobiCotangentTransport
import GrassmannianYangyang.Frozen.Paper.PositiveJacobiIndex
import GrassmannianYangyang.Frozen.Paper.AnalyticLocal
import GrassmannianYangyang.Provider.Paper.StrictPositive.FlowInvariance
import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.BranchDensity
import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.FiberAverage
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.SmoothDensity

/-!
# Analytic representatives at negative normal index

Transport a hypothetical wavefront covector to a positive Jacobi solution,
then change from the Euclidean representative to the normalized Liouville
density in the starting chart.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real TauCeti TestFunction Distribution
open GrassmannianEquidistribution.Surface GrassmannianEquidistribution.Microlocal
open scoped Distributions RealInnerProductSpace
variable [IsManifold 𝓘(ℝ,B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2)) (ha : g.IsAnalytic)
local notation "S" => UnitSphere g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "RA" => IsContMDiffRiemannianBundle 𝓘(ℝ,B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "D" => (S → ℂ) → ℂ

local notation "P" => B × ℝ
local notation "J" => ContinuousLinearEquiv.refl ℝ (B × ℝ)

open StrictPositive (chartDist chartDist_lawOn toSmoothFrame)

omit [Fact (finrank ℝ B = 2)] [T2Space M] [ConnectedSpace M] in
private theorem analytic_area_chart [MeasurableSpace B] [BorelSpace B] (ha : g.IsAnalytic) :
    ∀ x : M, ∃ ρ : B → ℝ, AnalyticOnNhd ℝ ρ (chartAt B x).target ∧
      (∀ y ∈ (chartAt B x).target, 0 < ρ y) ∧
      ∀ F : M → ℂ, Continuous F → HasCompactSupport F →
        tsupport F ⊆ (chartAt B x).source →
        (∫ y, F y ∂(area g).toMeasure) =
          ∫ y in (chartAt B x).target, ρ y • F ((chartAt B x).symm y) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  intro x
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
  -- The basis Haar measure and the fixed coordinate volume differ by this constant.
  let d := b.addHaar.addHaarScalarFactor volume
  let ρ : B → ℝ := fun y ↦ d * riemannianJacobian (I := 𝓘(ℝ, B)) b e.symm y
  have hr : ContDiffOn ℝ ω ρ e.target :=
    contDiffOn_const.mul (contDiffOn_riemannianJacobian b hd (by simp) e.open_target hinj)
  refine ⟨ρ, fun y hy ↦ (hr.contDiffAt (e.open_target.mem_nhds hy)).analyticAt,
    fun y hy ↦ mul_pos
      (NNReal.coe_pos.2 (Measure.addHaarScalarFactor_pos_of_isAddHaarMeasure _ _))
      (riemannianJacobian_pos b (hinj y hy)), ?_⟩
  intro F _ _ hs
  have := g.continuous_metric
  change (∫ y, F y ∂riemannianVolume 𝓘(ℝ, B) M) = _
  rw [← setIntegral_eq_integral_of_forall_compl_eq_zero
      (fun y hy ↦ image_eq_zero_of_notMem_tsupport (fun h ↦ hy (hs h))),
    ← e.symm_image_target_eq_source,
    b.setIntegral_riemannianVolume_image_of_injOn rfl e.open_target.measurableSet e.symm.injOn
      (fun y hy ↦ (hd.contMDiffAt (e.open_target.mem_nhds hy)).mdifferentiableAt (by simp)),
    Measure.isAddLeftInvariant_eq_smul b.addHaar volume]
  simp [integral_smul_nnreal_measure, NNReal.smul_def, Complex.real_smul, ← integral_const_mul,
    mul_assoc, ρ, e, d]

private theorem analytic_liouville_chart [MeasurableSpace B] [BorelSpace B] :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ c : AngularFrame o ω, ∃ density : E → ℝ, AnalyticOnNhd ℝ density (c.target L) ∧
      (∀ w ∈ c.target L, 0 < density w) ∧
      (((liouville g).toMeasure).restrict c.source).map (c.chart L) =
        (volume.restrict (c.target L)).withDensity (fun w ↦ ENNReal.ofReal (density w)) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let : MeasurableSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ,B) M) := g.sphereMeasurable
  let : BorelSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ,B) M) := g.sphereBorel
  intro c
  obtain ⟨ρ, hr, hp, hi⟩ := analytic_area_chart g ha c.center
  let A := (g.area : Measure M).real univ
  have hA : 0 < A := by
    let : Nonempty M := ⟨c.center⟩
    have := g.area_open_pos
    exact ENNReal.toReal_pos (isOpen_univ.measure_ne_zero _ univ_nonempty) (measure_ne_top _ _)
  let density (w : E) := A⁻¹ * (ρ (baseCoord L w) * (2 * π)⁻¹)
  have hD : AnalyticOnNhd ℝ density (c.target L) := fun w hw ↦
    analyticAt_const.mul (((hr _ hw.1).comp ((baseCoord L).analyticAt w)).mul analyticAt_const)
  have hpD (w : E) (hw : w ∈ c.target L) : 0 < density w := by
    have := hp _ hw.1
    unfold density
    positivity
  refine ⟨density, hD, hpD, ?_⟩
  apply TauCeti.map_restrict_source_eq_withDensity_of_forall_integral_eq
    (e := c.chart L) (fun w hw ↦ (hD w hw).continuousAt.continuousWithinAt)
    (fun w hw ↦ (hpD w hw).le)
  intro F hf hk hs
  let H (x : M) := ∫ z, F z ∂(g.angular x : Measure g.Sphere)
  have hH : tsupport H ⊆ c.U := by
    intro x hx
    obtain ⟨z, hz, rfl⟩ :=
      GrassmannianEquidistribution.SmoothMetric.tsupport_angular_integral g F hx
    exact (hs hz).1
  have hρ : ContinuousOn ρ (chartAt B c.center).target := fun w hw ↦
    (hr w hw).continuousAt.continuousWithinAt
  rw [GrassmannianEquidistribution.SmoothMetric.liouville_complex_integral g hf,
    hi H (GrassmannianEquidistribution.SmoothMetric.continuous_angular_integral g hf)
      (HasCompactSupport.of_compactSpace _) (hH.trans c.sub)]
  rw [setIntegral_eq_of_subset_of_forall_sdiff_eq_zero
    (chartAt B c.center).open_target.measurableSet (show c.baseDomain ⊆ _ from inter_subset_left)]
  · have he : MeasurePreserving L volume volume := WithLp.volume_preserving_toLp _ _
    have hb := c.branch_integral L he hf hk hs (hρ.mono inter_subset_left)
    erw [hb]
    rw [← integral_smul]
    apply setIntegral_congr_fun (c.open_target L).measurableSet
    intro w _
    simp only [density, A, Complex.ofReal_mul, Complex.real_smul, mul_assoc]
  · rintro x ⟨hx, hn⟩
    rw [image_eq_zero_of_notMem_tsupport (fun h ↦ hn ⟨hx, hH h⟩), smul_zero]

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem positive_transport_contradicts_index :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ (c : AngularFrame o ω) (z : S) (ξ : E), z ∈ c.source →
      (∀ (t : ℝ) (d : AngularFrame o ω), geodesicFlow g t z ∈ d.source →
        0 < ⟪ξ, fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y)))
          (d.chart L (geodesicFlow g t z)) (L (0, 1))⟫) →
      ∀ b : ℝ → ℝ, ContDiff ℝ ∞ b → HasCompactSupport b → 0 ≤ normalIndex g z b := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  intro c z ξ hz hpositive b hb hs
  let d : ℝ → AngularFrame o ω := fun t ↦ AngularFrame.atPoint o (geodesicFlow g t z)
  have hd (t : ℝ) : geodesicFlow g t z ∈ (d t).source := AngularFrame.mem_atPoint o _
  -- Express the transported vertical component in the product model of the Jacobi lemma.
  let covector : P →L[ℝ] ℝ := (innerSL ℝ ξ).comp (L).toContinuousLinearMap
  let j : ℝ → ℝ := fun t ↦ covector
    (fderiv ℝ (fun y ↦ c.chart J (geodesicFlow g (-t) (((d t).chart J).symm y)))
      ((d t).chart J (geodesicFlow g t z)) (0, 1))
  have hj := (_root_.GrassmannianYangyang.jacobiCotangentTransport g z o (toSmoothFrame c)
    (fun t ↦ toSmoothFrame (d t)) hz hd).1 covector
  have hjpos (t : ℝ) : 0 < j t := by
    let a := d t
    let q := geodesicFlow g t z
    let x := a.chart J q
    have hread (k : AngularFrame o ω) (y : S) : L (k.chart J y) = k.chart L y := rfl
    have hx : x ∈ (a.chart J).target := (a.chart J).map_source (hd t)
    let flowChart : E → E := a.timeMap L c (-t)
    have hxE : L x ∈ (a.timeMap L c (-t)).source := by
      change L x ∈ a.target L ∧
        geodesicFlow g (-t) ((a.chart L).symm (L x)) ∈ c.source
      rw [hread a q, (a.chart L).left_inv (hd t)]
      refine ⟨(a.chart L).map_source (hd t), ?_⟩
      rwa [← Flow.map_add, neg_add_cancel, Flow.map_zero_apply]
    have hf : DifferentiableAt ℝ flowChart (L x) :=
      ((a.smooth_timeMap L c (-t)).contDiffAt
        ((a.timeMap L c (-t)).open_source.mem_nhds hxE)).differentiableAt (by simp)
    have hconj : (fun y : P ↦ c.chart J (geodesicFlow g (-t) ((a.chart J).symm y))) =ᶠ[𝓝 x]
        (L).symm ∘ flowChart ∘ L := by
      filter_upwards [(a.chart J).open_target.mem_nhds hx] with y hy
      have hy' : (a.chart J).symm y ∈ a.source := (a.chart J).map_target hy
      have harg : a.chart L ((a.chart J).symm y) = L y := by
        rw [← hread, (a.chart J).right_inv hy]
      have hinv : (a.chart L).symm (L y) = (a.chart J).symm y := by
        rw [← harg, (a.chart L).left_inv hy']
      change _ = (L).symm (c.chart L (geodesicFlow g (-t) ((a.chart L).symm (L y))))
      rw [hinv, ← hread, (L).symm_apply_apply]
    have hderiv := ((L).symm.toContinuousLinearMap.comp_hasFDerivAt
      (hf.hasFDerivAt.comp x (L).toContinuousLinearMap.hasFDerivAt)).congr_of_eventuallyEq hconj
    change 0 < covector (fderiv ℝ _ x (0, 1))
    rw [hderiv.fderiv]
    have hbase : L x = a.chart L q := hread a q
    simp only [covector, ContinuousLinearMap.comp_apply, ContinuousLinearEquiv.coe_coe,
      ContinuousLinearEquiv.apply_symm_apply, innerSL_apply_apply, hbase]
    exact hpositive t a (hd t)
  have hcurv (t : ℝ) : deriv (deriv j) t =
      -(g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2) * j t := by
    rw [ContMDiffRiemannianMetric.scalarCurvature_def]
    exact hj.2.2.1 t
  have hjsmooth : ContDiff ℝ 2 j := hj.2.1
  rw [_root_.GrassmannianYangyang.normalIndex_eq_of_positive_jacobi g z j hjsmooth
    hjpos hcurv b hb hs]
  exact integral_nonneg fun _ ↦ by positivity

omit [Fact (finrank ℝ B = 2)] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem chart_test :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ (c : AngularFrame o ω) (O : Set E), O ⊆ c.target L →
      ∀ (f : S → ℂ), SmoothTest o f → tsupport f ⊆ c.source ∩ (c.chart L) ⁻¹' O →
      ∃ φ : 𝓓(c.domain L, ℂ), tsupport φ ⊆ O ∧
        (φ : E → ℂ) = (c.target L).indicator (f ∘ (c.chart L).symm) ∧
        c.source.indicator (φ ∘ c.chart L) = f := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  intro c O hO f hf hs
  let e := c.chart L
  let K := e '' tsupport f
  have hK : IsCompact K :=
    (isClosed_tsupport f).isCompact.image_of_continuousOn (e.continuousOn.mono fun _ hx ↦ (hs hx).1)
  have hKO : K ⊆ O := by
    rintro _ ⟨x, hx, rfl⟩
    exact (hs hx).2
  let F := e.target.indicator (f ∘ e.symm)
  have hFK : tsupport F ⊆ K := by
    refine closure_minimal (fun y hy ↦ ?_) hK.isClosed
    have hyt : y ∈ e.target := by
      by_contra hn
      exact hy (indicator_of_notMem hn _)
    refine ⟨e.symm y, subset_tsupport f ?_, e.right_inv hyt⟩
    change f (e.symm y) ≠ 0
    change F y ≠ 0 at hy
    simpa only [F, indicator_of_mem hyt, Function.comp_apply] using hy
  have hF : ContDiff ℝ ∞ F := by
    rw [contDiff_iff_contDiffAt]
    intro y
    by_cases hyt : y ∈ e.target
    · have hys := e.map_target hyt
      have hh := hf (e.symm y) (toSmoothFrame c) hys
      change ContDiffAt ℝ ∞ (f ∘ e.symm) (e (e.symm y)) at hh
      rw [e.right_inv hyt] at hh
      apply hh.congr_of_eventuallyEq
      filter_upwards [e.open_target.mem_nhds hyt] with w hw
      exact indicator_of_mem hw _
    · have hyK : y ∉ K := fun h ↦ hyt (hO (hKO h))
      apply contDiffAt_const (c := (0 : ℂ)) |>.congr_of_eventuallyEq
      filter_upwards [hK.isClosed.isOpen_compl.mem_nhds hyK] with w hw
      exact image_eq_zero_of_notMem_tsupport fun h ↦ hw (hFK h)
  let φ : 𝓓(c.domain L, ℂ) := ⟨F, hF, hK.of_isClosed_subset (isClosed_tsupport F) hFK,
    hFK.trans (hKO.trans hO)⟩
  refine ⟨φ, hFK.trans hKO, rfl, ?_⟩
  funext x
  change e.source.indicator (F ∘ e) x = f x
  by_cases hxs : x ∈ e.source
  · simp only [F, indicator_of_mem hxs, Function.comp_apply, indicator_of_mem (e.map_source hxs),
      e.left_inv hxs]
  · rw [indicator_of_notMem hxs]
    exact (image_eq_zero_of_notMem_tsupport fun h ↦ hxs (hs h).1).symm

private theorem lift_analytic_representative [MeasurableSpace B] [BorelSpace B] :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ (c : AngularFrame o ω) (v : 𝓓'(c.domain L, ℂ)) (u : D),
      (∀ φ : 𝓓(c.domain L, ℂ), v.complexPairing φ = u (c.source.indicator (φ ∘ c.chart L))) →
      ∀ z : S, z ∈ c.source → HasAnalyticRepresentative v (c.chart L z) →
      ∃ (V : Set S) (F : S → ℂ), IsOpen V ∧ z ∈ V ∧ RepresentsOn o (liouville g) u F V ∧
        ∀ (d : AngularFrame o ω) (q : S), q ∈ V ∩ d.source →
          AnalyticAt ℝ (F ∘ (d.chart L).symm) (d.chart L q) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let : MeasurableSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ,B) M) := g.sphereMeasurable
  let : BorelSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ,B) M) := g.sphereBorel
  intro c v u hlaw z hz hrep
  obtain ⟨O, ho, hp, hO, H, hH, hv⟩ := hrep
  obtain ⟨ρ, hρ, hρpos, hmap⟩ := analytic_liouville_chart g o ha c
  let e := c.chart L
  let V := e.source ∩ e ⁻¹' O
  let G : E → ℂ := fun w ↦ H w / (ρ w : ℂ)
  let F : S → ℂ := V.indicator (G ∘ e)
  have hV : IsOpen V := isOpen_iff_mem_nhds.mpr fun x hx ↦
    inter_mem (e.open_source.mem_nhds hx.1) ((e.continuousAt hx.1).preimage_mem_nhds
      (ho.mem_nhds hx.2))
  have hG : AnalyticOnNhd ℝ G O := fun w hw ↦ (hH w hw).div
    (Complex.ofRealCLM.analyticAt _ |>.comp (hρ w (hO hw)))
    (Complex.ofReal_ne_zero.mpr (hρpos w (hO hw)).ne')
  have hcharts (d : AngularFrame o ω) (q : S) (hq : q ∈ V ∩ d.source) :
      AnalyticAt ℝ (F ∘ (d.chart L).symm) (d.chart L q) := by
    let k := (d.chart L).symm.trans e
    have hk : d.chart L q ∈ k.source :=
      ⟨(d.chart L).map_source hq.2, by
        change (d.chart L).symm (d.chart L q) ∈ e.source
        rw [(d.chart L).left_inv hq.2]
        exact hq.1.1⟩
    have heq : k (d.chart L q) = e q := congrArg e ((d.chart L).left_inv hq.2)
    have han := (hG _ hq.1.2)
    rw [← heq] at han
    apply (han.comp (d.analytic_change L c hk)).congr
    have hd₀ : ContinuousAt (d.chart L).symm (d.chart L q) :=
      (d.chart L).symm.continuousAt ((d.chart L).map_source hq.2)
    have hn : V ∈ 𝓝 ((d.chart L).symm (d.chart L q)) := by
      rw [(d.chart L).left_inv hq.2]
      exact hV.mem_nhds hq.1
    filter_upwards [hd₀.preimage_mem_nhds hn] with w hw
    change G (e ((d.chart L).symm w)) = V.indicator (G ∘ e) ((d.chart L).symm w)
    exact (indicator_of_mem (show (d.chart L).symm w ∈ V from hw) (G ∘ e)).symm
  have hsm (x : S) (hx : x ∈ V) : SmoothAtDirection o F x :=
    SmoothAtDirection.of_chart (c := toSmoothFrame c) hx.1
      ((hcharts c x ⟨hx, hx.1⟩).contDiffAt)
  refine ⟨V, F, hV, ⟨hz, hp⟩, ⟨hsm, ?_⟩, hcharts⟩
  intro f hf hfs
  obtain ⟨φ, hφ, hread, hpull⟩ := chart_test g o ha c O hO f hf hfs
  rw [← hpull, ← hlaw]
  have hHcont : ContinuousOn H O := fun w hw ↦ (hH w hw).continuousAt.continuousWithinAt
  have hleft : v.complexPairing φ = ∫ w, φ w * H w :=
    Distribution.complexPairing_eq_integral (hHcont.locallyIntegrableOn ho.measurableSet) hv hφ
  rw [hpull, hleft]
  let W : S → ℂ := fun x ↦ F x * f x
  have hW : ContinuousOn W e.source := fun x hxsrc ↦ by
    by_cases hx : x ∈ V
    · exact (((hsm x hx).continuousAt).mul (hf x).continuousAt).continuousWithinAt
    · have hx' : x ∉ tsupport f := fun h ↦ hx (hfs h)
      apply continuousWithinAt_const (b := (0 : ℂ)) |>.congr_of_eventuallyEq_of_mem ?_ hxsrc
      have hn : ∀ᶠ y in 𝓝 x, y ∉ tsupport f :=
        (isClosed_tsupport f).isOpen_compl.mem_nhds hx'
      filter_upwards [hn.filter_mono nhdsWithin_le_nhds] with y hy
      change F y * f y = 0
      rw [image_eq_zero_of_notMem_tsupport hy, mul_zero]
  have hzero (x : S) (hx : x ∉ e.source) : W x = 0 := by
    simp [W, image_eq_zero_of_notMem_tsupport (fun h ↦ hx (hfs h).1)]
  have hcontρ : ContinuousOn ρ e.target := fun w hw ↦ (hρ w hw).continuousAt.continuousWithinAt
  change (∫ w, φ w * H w) = ∫ x, W x ∂(liouville g).toMeasure
  rw [e.integral_eq_setIntegral_target_smul hmap (hcontρ.aemeasurable e.open_target.measurableSet)
    (fun w hw ↦ (hρpos w hw).le) hW hzero,
    ← setIntegral_eq_integral_of_forall_compl_eq_zero (s := e.target)
      (fun w hw ↦ mul_eq_zero_of_left (image_eq_zero_of_notMem_tsupport
        (fun h ↦ hw (hO (hφ h)))) _)]
  apply setIntegral_congr_fun e.open_target.measurableSet
  intro w hw
  have hwsrc := e.map_target hw
  have hwread : φ w = f (e.symm w) :=
    (congrFun hread w).trans (indicator_of_mem hw _)
  change φ w * H w = ρ w • W (e.symm w)
  by_cases hwO : w ∈ O
  · have hWmem : e.symm w ∈ V := ⟨hwsrc, by simpa only [mem_preimage, e.right_inv hw] using hwO⟩
    have hn : (ρ w : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (hρpos w hw).ne'
    rw [hwread]
    simp only [W, F, indicator_of_mem hWmem, Function.comp_apply, e.right_inv hw, G,
      Complex.real_smul]
    field_simp
  · have hf0 : f (e.symm w) = 0 := image_eq_zero_of_notMem_tsupport fun h ↦
      hwO (by simpa only [mem_preimage, e.right_inv hw] using (hfs h).2)
    simp [hwread, hf0, W]

/-- GE-S3-clear. Local analytic regularity at a negative test. -/
theorem clear (u : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    let Expansion := fun (u : D) (bound : Option ℝ) ↦
      (verticalModes g o u).1 ∧ WeakFirstIntegral o u ∧
      ∀ c : AngularFrame o ω, ∃ a : ℕ → M → ℂ, (∀ n : ℕ, Measurable (a n)) ∧
        (∀ K : Set M, K ⊆ c.U → IsCompact K → ∃ C : ℝ, (∀ b : ℝ, bound = some b → C ≤ b) ∧
          ∀ᵐ x ∂(area g).toMeasure, x ∈ K → ∀ n : ℕ, ‖a n x‖ ≤ C) ∧
        ∀ f : S → ℂ, SmoothTest o f → tsupport f ⊆ c.source →
          Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n, ∫ z : S,
            a k (baseProjection g z) *
              Complex.exp (Complex.I * ((k + 1 : ℝ) * angleCoord L (c.chart L z))) *
              f z ∂(liouville g).toMeasure) atTop (𝓝 (u f))
    let RegularOn := fun (u : D) (V : Set S) (f : S → ℂ) ↦
      RepresentsOn o (liouville g) u f V ∧ ∀ c : AngularFrame o ω, ∀ z : S, z ∈ V ∩ c.source →
        AnalyticAt ℝ (f ∘ (c.chart L).symm) (c.chart L z)
    Expansion u none → ∀ (z : S) (b : ℝ → ℝ),
      ContDiff ℝ ∞ b → HasCompactSupport b → normalIndex g z b < 0 →
      ∃ (V : Set S) (f : S → ℂ), IsOpen V ∧ z ∈ V ∧ RegularOn u V f := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  dsimp only
  intro hexp z b hb hs hneg
  let : MeasurableSpace B := borel B
  let : BorelSpace B := ⟨rfl⟩
  let c := AngularFrame.atPoint o z
  have hz : z ∈ c.source := AngularFrame.mem_atPoint o z
  let v := chartDist o u hexp.1 c
  have hlaw := chartDist_lawOn o u hexp.1 c
  have hfiber (ξ : E) : (c.chart L z, ξ) ∉ analyticWaveFront v := by
    intro hξ
    have hpos := (_root_.GrassmannianYangyang.strictPositive g o ha u hexp c v hlaw z ξ hz hξ).2.2
    exact (not_lt_of_ge (positive_transport_contradicts_index g o ha c z ξ hz hpos b hb hs)) hneg
  have hrep := (_root_.GrassmannianYangyang.analyticLocal v).2
    (c.chart L z) ((c.chart L).map_source hz) hfiber
  exact lift_analytic_representative g o ha c v u hlaw z hz hrep

end GrassmannianYangyang.Provider
