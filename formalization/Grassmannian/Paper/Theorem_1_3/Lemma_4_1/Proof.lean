module

public import Grassmannian.Analysis.Microlocal.AnalyticWaveFront
public import Grassmannian.Geometry.Jacobi.Index
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.MeasureTheory.Probability.Borel
public import Grassmannian.Geometry.Riemannian.AnalyticMetric
public import Grassmannian.Geometry.Surface.AngularChart

import Grassmannian.Paper.Theorem_1_3.Lemma_4_1.StrictPositive
import Grassmannian.Analysis.Microlocal.Analytic.SingularSupport
import Grassmannian.Paper.Theorem_1_3.Lemma_4_1.Cone
import TauCeti.Analysis.Distribution.SmulLeft
import Grassmannian.Paper.Theorem_1_3.Lemma_4_1.FlowInvariance
import Grassmannian.Analysis.Fourier.BranchDensity
import Grassmannian.Analysis.Fourier.FiberAverage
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
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real TauCeti TestFunction Distribution
open Grassmannian.Surface Grassmannian.Microlocal
open scoped Distributions RealInnerProductSpace
variable [IsManifold 𝓘(ℝ,B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2)) (ha : g.IsAnalytic)
local notation "S" => UnitSphere g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "RA" => IsContMDiffRiemannianBundle 𝓘(ℝ,B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "D" => (S → ℂ) → ℂ

open StrictPositive (chartDist chartDist_lawOn toSmoothFrame scalarDist frameDensity
  frameDensity_pos analyticOnNhd_frameDensity)

private theorem analytic_liouville_chart [MeasurableSpace B] [BorelSpace B] :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ c : AngularFrame o ω, ∃ density : E → ℝ, AnalyticOnNhd ℝ density (c.target L) ∧
      (∀ w ∈ c.target L, 0 < density w) ∧
      (((liouville g).toMeasure).restrict c.source).map (c.chart L) =
        (volume.restrict (c.target L)).withDensity (fun w ↦ ENNReal.ofReal (density w)) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let : MeasurableSpace (Grassmannian.UnitTangent 𝓘(ℝ,B) M) := g.sphereMeasurable
  let : BorelSpace (Grassmannian.UnitTangent 𝓘(ℝ,B) M) := g.sphereBorel
  intro c
  have he : MeasurePreserving L volume volume := WithLp.volume_preserving_toLp _ _
  obtain ⟨ρ, hr, hp, _, hmap⟩ := angular_chart_density g o ha he c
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
  exact ⟨density, hD, hpD, hmap⟩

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
  let : MeasurableSpace (Grassmannian.UnitTangent 𝓘(ℝ,B) M) := g.sphereMeasurable
  let : BorelSpace (Grassmannian.UnitTangent 𝓘(ℝ,B) M) := g.sphereBorel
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
      ContDiff ℝ ∞ b → HasCompactSupport b → Grassmannian.SmoothMetric.normalIndex g z b < 0 →
      ∃ (V : Set S) (f : S → ℂ), IsOpen V ∧ z ∈ V ∧ RegularOn u V f := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  dsimp only
  intro hexp z b hb hs hneg
  let : MeasurableSpace B := borel B
  let : BorelSpace B := ⟨rfl⟩
  let c := AngularFrame.atPoint o z
  have hz : z ∈ c.source := AngularFrame.mem_atPoint o z
  let v := scalarDist o u hexp.1 c
  have hlaw := chartDist_lawOn o u hexp.1 c
  have hfiber (ξ : E) : (c.chart L z, ξ) ∉ analyticWaveFront v := by
    intro hξ
    exact (not_lt_of_ge (index_nonneg_of_wavefront g o ha u hexp c z ξ hz hξ b hb hs)) hneg
  have hrep := hasAnalyticRepresentative_of_no_waveFront (u := v) ((c.chart L).map_source hz) hfiber
  -- Restore the density after obtaining an analytic function. This avoids
  -- any need for a wavefront theorem about multiplication of distributions.
  refine lift_analytic_representative g o ha c (chartDist o u hexp.1 c) u hlaw z hz ?_
  obtain ⟨O, ho, hp, hO, H, hH, hv⟩ := hrep
  have hρ := analyticOnNhd_frameDensity o c
  have hρd : ContDiffOn ℝ ∞ (frameDensity o c) (c.domain L) :=
    hρ.contDiffOn_of_completeSpace
  refine ⟨O, ho, hp, hO, fun x ↦ (frameDensity o c x : ℂ) * H x,
    fun x hx ↦ ((Complex.ofRealCLM.analyticAt _).comp (hρ x (hO hx))).mul (hH x hx), ?_⟩
  intro φ hφ
  let ψ := TestFunction.smulLeftCLMOfContDiffOn hρd φ
  have hψ : tsupport ψ ⊆ O :=
    (TestFunction.tsupport_smulLeftCLMOfContDiffOn_subset hρd φ).trans (inter_subset_right.trans hφ)
  have heq : v ψ = chartDist o u hexp.1 c φ := by
    unfold v scalarDist
    rw [Distribution.smulLeftCLMOfContDiffOn_apply]
    congr 1
    ext x
    by_cases hx : x ∈ c.target L
    · simp only [ψ, TestFunction.smulLeftCLMOfContDiffOn_apply, smul_eq_mul, ← mul_assoc,
        inv_mul_cancel₀ (frameDensity_pos o c hx).ne', one_mul]
    · have h0 : φ x = 0 := image_eq_zero_of_notMem_tsupport (fun h ↦ hx (φ.tsupport_subset h))
      simp [ψ, TestFunction.smulLeftCLMOfContDiffOn_apply, h0]
  rw [← heq, hv ψ hψ]
  apply integral_congr_ae
  filter_upwards with x
  simp only [ψ, TestFunction.smulLeftCLMOfContDiffOn_apply, smul_eq_mul, Complex.real_smul,
    Complex.ofReal_mul]
  ring

end Grassmannian.Surfaces
