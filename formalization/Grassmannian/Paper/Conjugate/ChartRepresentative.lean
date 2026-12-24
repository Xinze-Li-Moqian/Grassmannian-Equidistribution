module

public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.Analysis.Microlocal.SmoothChart
public import TauCeti.Analysis.Distribution.WaveFrontSet.SingularSupport
import Grassmannian.Analysis.Distribution.SmoothDensity
import TauCeti.Geometry.Manifold.Measure.Chart.Basic

/-!
# A smooth representative relative to normalized Liouville measure

The chart distribution is pushed forward by pairing with test functions.
Its smooth representative is taken relative to coordinate volume. Dividing
by the smooth positive Liouville density therefore recovers the function
that pairs against Liouville probability on the unit tangent bundle.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Real Set TauCeti TestFunction TopologicalSpace
open scoped ContDiff Distributions Manifold Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

open Grassmannian.Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "S" => UnitSphere g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "D" => (S → ℂ) → ℂ

-- A test supported inside the chart can be pushed to the model space
-- and extended by zero without losing smoothness at the chart boundary.
omit [Fact (finrank ℝ B = 2)] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private theorem chart_test :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ (c : AngularFrame o ∞) (O : Set E), O ⊆ c.target L →
      ∀ (f : S → ℂ), SmoothTest o f → tsupport f ⊆ c.source ∩ (c.chart L) ⁻¹' O →
      ∃ φ : 𝓓(c.smoothDomain L, ℂ), tsupport φ ⊆ O ∧
        (φ : E → ℂ) = (c.target L).indicator (f ∘ (c.chart L).symm) ∧
        c.source.indicator (φ ∘ c.chart L) = f := by
  let : R := ⟨g.toRiemannianMetric⟩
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
      have hh := hf (e.symm y) c hys
      change ContDiffAt ℝ ∞ (f ∘ e.symm) (e (e.symm y)) at hh
      rw [e.right_inv hyt] at hh
      apply hh.congr_of_eventuallyEq
      filter_upwards [e.open_target.mem_nhds hyt] with w hw
      exact indicator_of_mem hw _
    · have hyK : y ∉ K := fun h ↦ hyt (hO (hKO h))
      apply contDiffAt_const (c := (0 : ℂ)) |>.congr_of_eventuallyEq
      filter_upwards [hK.isClosed.isOpen_compl.mem_nhds hyK] with w hw
      exact image_eq_zero_of_notMem_tsupport fun h ↦ hw (hFK h)
  let φ : 𝓓(c.smoothDomain L, ℂ) := ⟨F, hF, hK.of_isClosed_subset (isClosed_tsupport F) hFK,
    hFK.trans (hKO.trans hO)⟩
  refine ⟨φ, hFK.trans hKO, rfl, ?_⟩
  funext x
  change e.source.indicator (F ∘ e) x = f x
  by_cases hxs : x ∈ e.source
  · simp only [F, indicator_of_mem hxs, Function.comp_apply, indicator_of_mem (e.map_source hxs),
      e.left_inv hxs]
  · rw [indicator_of_notMem hxs]
    exact (image_eq_zero_of_notMem_tsupport fun h ↦ hxs (hs h).1).symm

/-- Local regularity for an arbitrary chart distribution with the stated
pairing law. The representative obtained by projecting the smooth wave
front set initially acts on real test functions. -/
private theorem lift_representative [MeasurableSpace B] [BorelSpace B] :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ (c : AngularFrame o ∞) (v : 𝓓'(c.smoothDomain L, ℂ)) (u : D),
      (∀ φ : 𝓓(c.smoothDomain L, ℂ), v.complexPairing φ = u (c.source.indicator (φ ∘ c.chart L))) →
      ∀ z : S, z ∈ c.source → c.chart L z ∉ v.singularSupport →
      z ∉ singularSupport o (liouville g) u := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : MeasurableSpace (Grassmannian.UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  let : BorelSpace (Grassmannian.UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  intro c v u hlaw z hz hrep
  obtain ⟨O, ho, hp, hsub, H, hH, hv⟩ :=
    Distribution.exists_isOpen_subset_diff_singularSupport
      (T := v) (x := c.chart L z) ⟨(c.chart L).map_source hz, hrep⟩
  have hO : O ⊆ c.target L := fun _ hw ↦ (hsub hw).1
  obtain ⟨ρ, hρ, hρpos, hmap⟩ := smooth_liouville_chart g o c
  let e := c.chart L
  let V := e.source ∩ e ⁻¹' O
  let G : E → ℂ := fun w ↦ H w / (ρ w : ℂ)
  let F : S → ℂ := V.indicator (G ∘ e)
  have hV : IsOpen V := isOpen_iff_mem_nhds.mpr fun x hx ↦
    inter_mem (e.open_source.mem_nhds hx.1) ((e.continuousAt hx.1).preimage_mem_nhds
      (ho.mem_nhds hx.2))
  have hG (w : E) (hw : w ∈ O) : ContDiffAt ℝ ∞ G w := by
    have hden : ContDiffAt ℝ ∞ (fun y ↦ (ρ y : ℂ)) w :=
      Complex.ofRealCLM.contDiff.contDiffAt.comp w
        (hρ.contDiffAt ((c.open_target L).mem_nhds (hO hw)))
    simp only [G, div_eq_mul_inv]
    exact (hH.contDiffAt (ho.mem_nhds hw)).mul
      (hden.inv (Complex.ofReal_ne_zero.mpr (hρpos w (hO hw)).ne'))
  have hsm (x : S) (hx : x ∈ V) : SmoothAtDirection o F x := by
    apply SmoothAtDirection.of_chart (c := c) hx.1
    apply (hG (e x) hx.2).congr_of_eventuallyEq
    filter_upwards [e.open_target.mem_nhds (e.map_source hx.1), ho.mem_nhds hx.2] with w hw hwO
    have hmem : e.symm w ∈ V :=
      ⟨e.map_target hw, by simpa only [mem_preimage, e.right_inv hw] using hwO⟩
    change V.indicator (G ∘ e) (e.symm w) = G w
    rw [indicator_of_mem hmem, Function.comp_apply, e.right_inv hw]
  refine fun hsing ↦ hsing ⟨V, F, hV, ⟨hz, hp⟩, hsm, ?_⟩
  intro f hf hfs
  obtain ⟨φ, hφ, hread, hpull⟩ := chart_test g o c O hO f hf hfs
  rw [← hpull, ← hlaw]
  have hHcont : ContinuousOn H O := hH.continuousOn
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
  have hcontρ : ContinuousOn ρ e.target := hρ.continuousOn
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

/-- If a chart distribution has no smooth wave front directions over the
given point, the original distribution has a smooth local representative
relative to normalized Liouville measure there. -/
theorem regular_of_empty_fiber (F : D) (z : g.Sphere) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o F →
    ∀ (c : AngularFrame o ∞) (v : 𝓓'(c.smoothDomain L, ℂ)), z ∈ c.source →
      (∀ ψ, v.complexPairing ψ = F (c.source.indicator (ψ ∘ c.chart L))) →
      (∀ ξ : E, (c.chart L z, ξ) ∉ v.waveFrontSet) →
      z ∉ singularSupport o (liouville g) F := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : MeasurableSpace B := borel B
  let : BorelSpace B := ⟨rfl⟩
  intro _ c v hz hlaw hfiber
  apply lift_representative g o c v F hlaw z hz
  rw [← Distribution.fst_image_waveFrontSet]
  rintro ⟨⟨x, ξ⟩, h, heq⟩
  change x = c.chart L z at heq
  exact hfiber ξ (heq ▸ h)

end Grassmannian.Surfaces.Alternative
