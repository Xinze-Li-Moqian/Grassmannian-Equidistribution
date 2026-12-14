module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
import GrassmannianYangyang.Frozen.Paper.Regular
import GrassmannianYangyang.Frozen.Paper.DerivativeSign
import GrassmannianYangyang.Frozen.Paper.Disintegration
import GrassmannianYangyang.Frozen.Paper.JacobiCotangentTransport
import GrassmannianYangyang.Library.Measures.Disintegration
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.RelativeAngle
import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.AngularTests
import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.Representative
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Probability.Kernel.Composition.MapComap
import TauCeti.MeasureTheory.Integral.Bind

/-!
# The positive Jacobi field on a missing conjugate orbit

The reconstructed representative satisfies the flow equation near the
orbit. Its negative imaginary angular derivative is the transported
negative differential. Local angular conditionals give the lower bound.
-/

@[expose] public noncomputable section

open MeasureTheory ProbabilityTheory Filter TopologicalSpace Module Set
open GrassmannianEquidistribution Surface Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : GrassmannianYangyang.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "Θ" => AddCircle (2 * π)
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "ε" => ContinuousLinearEquiv.refl ℝ (B × ℝ)

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem jacobi_smooth_in_chart {F : S → ℂ} {z : S} :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ (c : AngularFrame o ∞), z ∈ c.source → SmoothAtDirection o F z →
      ContDiffAt ℝ ∞ (F ∘ (c.chart ε).symm) (c.chart ε z) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro c hz hs
  let p := c.chart ε
  let q := c.chart ι
  have hcoord (w : S) : q w = ι (p w) := rfl
  apply ((hs c hz).comp (p z) (by
    change ContDiffAt ℝ ∞ (ι : (B × ℝ) → ℰ) (p z)
    fun_prop)).congr_of_eventuallyEq
  filter_upwards [p.open_target.eventually_mem (p.map_source hz)] with y hy
  have hp : q (p.symm y) = ι y := by rw [hcoord, p.right_inv hy]
  change F (p.symm y) = F (q.symm (ι y))
  rw [← hp, q.left_inv (p.map_target hy)]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem jacobi_smooth_along (F : S → ℂ) (z : S) (W : Set S) (hW : IsOpen W)
    (hOrbit : ∀ t : ℝ, geodesicFlow g t z ∈ W) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ w ∈ W, SmoothAtDirection o F w) →
    ContDiff ℝ ∞ (fun t ↦ -(verticalDerivative o F (geodesicFlow g t z)).im) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro h
  rw [contDiff_iff_contDiffAt]
  intro t
  apply ContDiffAt.neg
  apply Complex.imCLM.contDiff.contDiffAt.comp
  let w := geodesicFlow g t z
  obtain ⟨c, hc, -⟩ := AngularFrame.exists_centered_of_order (n := ∞) o w
  let p := c.chart ι
  have hreg : SmoothAtDirection o (verticalDerivative o F) w :=
    smoothAt_verticalDerivative ((hW.eventually_mem (hOrbit t)).mono (fun _ hy ↦ h _ hy))
  have horbit := c.smooth_orbit_of_le ι le_rfl (z := z) (t := t) hc
  apply ((hreg c hc).comp t horbit).congr_of_eventuallyEq
  have ht : Continuous (fun s : ℝ ↦ geodesicFlow g s z) :=
    (g.flow).continuous continuous_id continuous_const
  filter_upwards [ht.continuousAt.eventually (c.open_source.eventually_mem hc)] with s hs
  exact congrArg (verticalDerivative o F) ((p.left_inv hs).symm)

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem jacobi_equation_along (F : S → ℂ) (z : S) (W : Set S) (hW : IsOpen W)
    (hOrbit : ∀ t : ℝ, geodesicFlow g t z ∈ W) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ w ∈ W, SmoothAtDirection o F w) → (∀ w ∈ W, flowDerivative F w = 0) →
    let j := fun t ↦ -(verticalDerivative o F (geodesicFlow g t z)).im
    ∀ t : ℝ, deriv (deriv j) t +
      g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro h hX j
  let orbit := fun t : ℝ ↦ geodesicFlow g t z
  let f := fun w : S ↦ (F w).im
  obtain ⟨c, hc, -⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  choose d hd _ using fun t ↦ AngularFrame.exists_centered_of_order (n := ∞) o (orbit t)
  obtain ⟨hode, hpair⟩ := GrassmannianYangyang.jacobiCotangentTransport g z o c d hc hd
  have hf (w : S) (hw : w ∈ W) (a : AngularFrame o ∞) (ha : w ∈ a.source) :
      ContDiffAt ℝ ∞ (F ∘ (a.chart ε).symm) (a.chart ε w) :=
    jacobi_smooth_in_chart g o a ha (h w hw)
  have him (w : S) (hw : w ∈ W) (a : AngularFrame o ∞) (ha : w ∈ a.source) (v : B × ℝ) :
      fderiv ℝ (f ∘ (a.chart ε).symm) (a.chart ε w) v =
        (fderiv ℝ (F ∘ (a.chart ε).symm) (a.chart ε w) v).im := by
    have hfd := (hf w hw a ha).differentiableAt (by simp)
    exact congrArg (fun L : (B × ℝ) →L[ℝ] ℝ ↦ L v)
      ((Complex.imCLM.hasFDerivAt.comp _ hfd.hasFDerivAt).fderiv)
  let ξ := -fderiv ℝ (f ∘ (c.chart ε).symm) (c.chart ε z)
  have heq := hpair W f hW hOrbit (fun w a hw ha ↦ by
    refine ⟨Complex.imCLM.contDiff.contDiffAt.comp _ (hf w hw a ha), ?_⟩
    have hderiv := geodesic_eq_in_chart ha ((hf w hw a ha).differentiableAt (by simp))
    rw [him w hw a ha, ← hderiv.deriv]
    change (flowDerivative F w).im = 0
    rw [hX w hw, Complex.zero_im])
  let T : ℝ → ℝ := fun t ↦ ξ (fderiv ℝ
      (fun y ↦ c.chart ε (geodesicFlow g (-t) (((d t).chart ε).symm y)))
      ((d t).chart ε (orbit t)) (0, 1))
  have he : T = j := by
    funext t
    have hloc : T t = -fderiv ℝ (f ∘ ((d t).chart ε).symm)
        ((d t).chart ε (orbit t)) (0, 1) := heq t
    rw [hloc, him (orbit t) (hOrbit t) (d t) (hd t)]
    change _ = -(deriv (fun r ↦ F (rotate o r (orbit t))) 0).im
    rw [(vertical_eq_in_chart (hd t) ((hf (orbit t) (hOrbit t) (d t) (hd t)).differentiableAt
      (by simp))).deriv]
    rfl
  have hj := (hode ξ).2.2.1
  change ∀ t : ℝ, deriv (deriv T) t =
    -gaussianCurvature 𝓘(ℝ, B) (orbit t).val.proj * T t at hj
  rw [he] at hj
  intro t
  rw [hj t, ContMDiffRiemannianMetric.scalarCurvature_def]
  change -(gaussianCurvature 𝓘(ℝ, B) (orbit t).val.proj) * j t +
    gaussianCurvature 𝓘(ℝ, B) (orbit t).val.proj * j t = 0
  rw [neg_mul, neg_add_cancel]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem jacobi_angular_box (w : S) {W : Set S} (hW : IsOpen W) (hw : w ∈ W) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∃ (U : Set M) (J : Set ℝ) (e : M → S),
      let r := fun p : M × ℝ ↦ turn o p.2 (e p.1)
      let V := r '' (U ×ˢ J)
      IsOpen U ∧ IsOpen J ∧ ContinuousOn e U ∧
      (∀ x ∈ U, (e x).val.proj = x) ∧
      IsOpen V ∧ w ∈ V ∧ V ⊆ W := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  obtain ⟨c, hc, -⟩ := AngularFrame.exists_centered_of_order (n := ∞) o w
  let p := c.chart ε
  let q := chartAt B c.center
  let θ₀ := (p w).2
  let O := p.target ∩ p.symm ⁻¹' W
  have hO : IsOpen O := p.isOpen_inter_preimage_symm hW
  have hwO : p w ∈ O := ⟨p.map_source hc, by simpa only [mem_preimage, p.left_inv hc] using hw⟩
  obtain ⟨A, L, hA, hwA, hL, hwL, hAL⟩ := mem_nhds_prod_iff'.mp (hO.mem_nhds hwO)
  have hLA : A ×ˢ L ⊆ p.target := hAL.trans inter_subset_left
  have hAq : A ⊆ q.target := fun x hx ↦ (hLA (a := (x, θ₀)) ⟨hx, hwL⟩).1
  let U := q.source ∩ q ⁻¹' A
  let J := (fun t : ℝ ↦ θ₀ + t) ⁻¹' L
  let e := fun x : M ↦ p.symm (q x, θ₀)
  have hU : IsOpen U := q.isOpen_inter_preimage hA
  have hJ : IsOpen J := hL.preimage (continuous_const.add continuous_id)
  have hq (x : M) (hx : x ∈ U) : (q x, θ₀) ∈ p.target := hLA ⟨hx.2, hwL⟩
  have he : ContinuousOn e U :=
    p.symm.continuousOn.comp
      ((q.continuousOn.mono inter_subset_left).prodMk continuousOn_const) hq
  have heb (x : M) (hx : x ∈ U) : (e x).val.proj = x := by
    change ((p.symm (q x, θ₀)).val).proj = x
    rw [c.chart_symm_val ε (hq x hx)]
    exact q.left_inv hx.1
  have hr (x : M) (hx : x ∈ U) (t : ℝ) (ht : t ∈ J) :
      turn o t (e x) = p.symm (q x, θ₀ + t) := by
    have hec : e x ∈ c.source := p.map_target (hq x hx)
    have hcoord : p (e x) + t • ε (0, 1) = (q x, θ₀ + t) := by
      rw [show p (e x) = (q x, θ₀) from p.right_inv (hq x hx)]
      ext <;> simp
    have had : p (e x) + t • ε (0, 1) ∈ p.target := by
      rw [hcoord]
      exact hLA ⟨hx.2, ht⟩
    obtain ⟨htc, htq⟩ := c.chart_rotate ε hec had
    rw [turn_coe, ← p.left_inv htc, htq, hcoord]
  have himage : (fun p : M × ℝ ↦ turn o p.2 (e p.1)) '' (U ×ˢ J) =
      p.symm '' (A ×ˢ L) := by
    ext y
    constructor
    · rintro ⟨⟨x, t⟩, ⟨hx, ht⟩, rfl⟩
      exact ⟨(q x, θ₀ + t), ⟨hx.2, ht⟩, (hr x hx t ht).symm⟩
    · rintro ⟨⟨x, t⟩, ⟨hx, ht⟩, rfl⟩
      have hq₁ := q.right_inv (hAq hx)
      have hx' : q.symm x ∈ U := ⟨q.map_target (hAq hx), by simpa only [mem_preimage, hq₁]⟩
      have ht' : t - θ₀ ∈ J := by change θ₀ + (t - θ₀) ∈ L; simpa
      exact ⟨(q.symm x, t - θ₀), ⟨hx', ht'⟩, by
        simpa [hq₁] using hr (q.symm x) hx' (t - θ₀) ht'⟩
  refine ⟨U, J, e, hU, hJ, he, heb, ?_⟩
  rw [himage]
  refine ⟨p.symm.isOpen_image_of_subset_source (hA.prod hL) hLA, ?_, ?_⟩
  · exact ⟨p w, ⟨hwA, hwL⟩, p.left_inv hc⟩
  · rintro _ ⟨y, hy, rfl⟩
    exact (hAL hy).2

omit [Fact (finrank ℝ B = 2)] [ConnectedSpace M] in
/-- Extend the relative circle angle measurably and choose its representative in `(-π, π]`. -/
private theorem jacobi_borel_angle (z : S) {U : Set M} {e : M → S} (hU : IsOpen U)
    (he : ContinuousOn e U) (hb : ∀ x ∈ U, (e x).val.proj = x) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∃ a : S → ℝ, Measurable a ∧
      ∀ w : S, g.base w ∈ U → turn o (a w : Θ) (e (g.base w)) = w := by
  classical
  let _ : R := ⟨g.toRiemannianMetric⟩
  let G := turnGraph o
  have hG : Continuous G := continuous_fst.prodMk ((continuous_turn o).comp continuous_swap)
  have hinj : Function.Injective G := by
    rintro ⟨v, s⟩ ⟨w, t⟩ h
    obtain ⟨rfl, hst⟩ := Prod.mk.inj h
    exact Prod.ext rfl (UnitTangent.framedDirection_injective
      (I := 𝓘(ℝ, B)) (M := M) ⟨v.val.proj, basedFrame o v⟩ hst)
  obtain ⟨readAngle, hread, hreadG⟩ := (hG.isClosedEmbedding hinj).measurableEmbedding
    |>.exists_measurable_extend (measurable_snd : Measurable fun p : S × Θ ↦ p.2)
      (fun _ ↦ ⟨0⟩)
  let e' := U.piecewise e (fun _ ↦ z)
  have he' : Measurable e' := he.measurable_piecewise continuousOn_const hU.measurableSet
  let liftAngle := AddCircle.measurableEquivIoc (2 * π) (-π)
  let a := fun w : S ↦ (liftAngle (readAngle (e' (g.base w), w))).val
  refine ⟨a, measurable_subtypeVal.comp (liftAngle.measurable.comp
    (hread.comp ((he'.comp g.base.continuous.measurable).prodMk measurable_id))), ?_⟩
  intro w hw
  obtain ⟨θ, hθ⟩ := exists_turn o (hb (g.base w) hw).symm
  have hreadθ : readAngle (e' (g.base w), w) = θ := by
    rw [show e' (g.base w) = e (g.base w) from piecewise_eq_of_mem U e (fun _ ↦ z) hw]
    calc
      readAngle (e (g.base w), w) = readAngle (G (e (g.base w), θ)) :=
        congrArg (fun v ↦ readAngle (e (g.base w), v)) hθ.symm
      _ = θ := congrFun hreadG (e (g.base w), θ)
  change turn o (↑(liftAngle (readAngle (e' (g.base w), w))).val : Θ) (e (g.base w)) = w
  rw [hreadθ]
  exact (congrArg (fun t : Θ ↦ turn o t (e (g.base w)))
    (AddCircle.coe_equivIoc (a := -π) (y := θ))).trans hθ

/-- Disintegrate over the base and push each fibre measure to its real angle coordinate. -/
private theorem jacobi_local_angle_law (μ : ProbabilityMeasure S) (h : μ ∈ admissible g)
    {U : Set M} {e : M → S} (hU : IsOpen U) {a : S → ℝ} (ha : Measurable a) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ w : S, g.base w ∈ U → turn o (a w : Θ) (e (g.base w)) = w) →
    ∃ κ : M → ProbabilityMeasure ℝ, Measurable κ ∧ ∀ f : C(S, ℝ),
      (∫ w in baseProjection g ⁻¹' U, f w ∂μ.toMeasure) =
      ∫ x in U, (∫ t : ℝ, f (turn o t (e x)) ∂(κ x).toMeasure) ∂(areaProbability g).toMeasure := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hangle
  obtain ⟨P, hP, -, hPint, hPfiber⟩ := GrassmannianYangyang.disintegrationAdmissible g h
  let _ : IsMarkovKernel P := hP
  let η := P.map a
  let _ : IsMarkovKernel η := Kernel.IsMarkovKernel.map P ha
  let κ : M → ProbabilityMeasure ℝ := fun x ↦ ⟨η x, inferInstance⟩
  refine ⟨κ, η.measurable.subtype_mk, ?_⟩
  have hV : MeasurableSet (baseProjection g ⁻¹' U) := g.base.continuous.measurable hU.measurableSet
  have hPf : ∀ᵐ x ∂(areaProbability g).toMeasure, ∀ᵐ w ∂P x, g.base w = x := by
    have hp : ae (areaProbability g).toMeasure = ae (area g).toMeasure :=
      Library.Measures.areaProbability_ae g
    rw [hp]
    exact hPfiber.mono fun _ hx ↦ hx.2.mono fun _ hw ↦ hw.1
  intro f
  let φ := (baseProjection g ⁻¹' U).indicator f
  have hφ : Integrable φ μ.toMeasure := (f.continuous.integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)).indicator hV
  rw [← integral_indicator hV, ← integral_indicator hU.measurableSet]
  change (∫ w, φ w ∂μ.toMeasure) = _
  rw [hPint φ hφ]
  apply integral_congr_ae
  filter_upwards [hPf] with x hx
  by_cases hxu : x ∈ U
  · rw [indicator_of_mem hxu]
    change ∫ w, φ w ∂P x = ∫ t : ℝ, f (turn o t (e x)) ∂η x
    have hf : Continuous (fun t : ℝ ↦ f (turn o t (e x))) :=
      f.continuous.comp ((continuous_turn o).comp
        ((AddCircle.continuous_mk' (2 * π)).prodMk continuous_const))
    rw [show η x = (P x).map a from Kernel.map_apply _ ha _,
      integral_map ha.aemeasurable hf.aestronglyMeasurable]
    apply integral_congr_ae
    filter_upwards [hx] with w hw
    have hwu : g.base w ∈ U := hw ▸ hxu
    rw [show φ w = f w from indicator_of_mem (show w ∈ baseProjection g ⁻¹' U from hwu) _,
      ← hw, hangle w hwu]
  · rw [indicator_of_notMem hxu, ← integral_zero (α := S) (G := ℝ) (μ := P x)]
    apply integral_congr_ae
    filter_upwards [hx] with w hw
    exact indicator_of_notMem (show w ∉ baseProjection g ⁻¹' U from fun hwu ↦ hxu (hw ▸ hwu)) _

/-- The supplied representative has a positive scalar Jacobi derivative on the entire orbit. -/
theorem positiveJacobi (μ : ProbabilityMeasure S) (F : S → ℂ) (h : μ ∈ admissible g)
    (z : S) (hz : HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z)))
    (hs : z ∉ μ.toMeasure.support) (W : Set S) (hW : IsOpen W)
    (hOrbit : ∀ t : ℝ, geodesicFlow g t z ∈ W) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let recOn := fun (F : S → ℂ) (W : Set S) ↦
      ∃ u : (S → ℂ) → ℂ, IsDistribution o u ∧
        (∀ f : S → ℂ, SmoothTest o f →
          Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
            ∑ k ∈ Finset.range n, 2 * pairing μ.toMeasure (dualMode o ((k : ℤ) + 1) f))
            atTop (𝓝 (u f))) ∧ RepresentsOn o (liouville g) u F W
    recOn F W →
    let j : ℝ → ℝ := fun t ↦ -(verticalDerivative o F (geodesicFlow g t z)).im
    ContDiff ℝ ∞ j ∧ ∀ t : ℝ, 1 / 2 ≤ j t ∧ deriv (deriv j) t +
      g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro recOn hrec j
  obtain ⟨u, hu, hlimit, hrep⟩ := hrec
  obtain ⟨W₀, F₀, hW₀, hOrbit₀, hDisjoint, ⟨u₀, -, hlimit₀, hrep₀⟩, hX₀⟩ :=
    GrassmannianYangyang.regular g o μ h z hz hs
  have hsame : RepresentsOn o (liouville g) u F₀ W₀ := by
    refine ⟨hrep₀.1, fun f hf hfs ↦ ?_⟩
    exact (tendsto_nhds_unique (hlimit f hf) (hlimit₀ f hf)).trans (hrep₀.2 f hf hfs)
  let _ : (liouville g).toMeasure.IsOpenPosMeasure := g.liouville_open_pos
  let N := W ∩ W₀
  have hN : IsOpen N := hW.inter hW₀
  have hAlong (t : ℝ) : geodesicFlow g t z ∈ N := ⟨hOrbit t, hOrbit₀ t⟩
  have hEq (w : S) (hw : w ∈ N) : F w = F₀ w := hrep.eq_on hsame hW hW₀ hw.1 hw.2
  have hSmooth (w : S) (hw : w ∈ N) : SmoothAtDirection o F w := hrep.1 w hw.1
  have hX (w : S) (hw : w ∈ N) : flowDerivative F w = 0 := by
    have hflow : Continuous (fun s : ℝ ↦ geodesicFlow g s w) :=
      (g.flow).continuous continuous_id continuous_const
    have hzero : geodesicFlow g 0 w ∈ N := by simpa only [Flow.map_zero_apply] using hw
    have hmem : ∀ᶠ s : ℝ in 𝓝 0, geodesicFlow g s w ∈ N :=
      hflow.continuousAt.eventually (hN.eventually_mem hzero)
    have he : (fun s : ℝ ↦ F (geodesicFlow g s w)) =ᶠ[𝓝 0]
        (fun s : ℝ ↦ F₀ (geodesicFlow g s w)) := hmem.mono fun _ hs ↦ hEq _ hs
    exact he.deriv_eq.trans (hX₀ w hw.2)
  refine ⟨jacobi_smooth_along g o F z N hN hAlong hSmooth, fun t ↦
    ⟨?_, jacobi_equation_along g o F z N hN hAlong hSmooth hX t⟩⟩
  obtain ⟨U, J, e, hU, hJ, he, heb, hV, hmem, hsub⟩ :=
    jacobi_angular_box g o (geodesicFlow g t z) hN (hAlong t)
  obtain ⟨a, ha, hangle⟩ := jacobi_borel_angle g o z hU he heb
  obtain ⟨κ, hκ, hlaw⟩ := jacobi_local_angle_law g o μ h hU ha hangle
  let V := (fun p : M × ℝ ↦ turn o p.2 (e p.1)) '' (U ×ˢ J)
  have hsubW : V ⊆ W := hsub.trans inter_subset_left
  have hrepV : RepresentsOn o (liouville g) u F V :=
    ⟨fun w hw ↦ hrep.1 w (hsubW hw), fun f hf hfs ↦ hrep.2 f hf (hfs.trans hsubW)⟩
  have hbound := GrassmannianYangyang.derivativeSign g o μ U J e κ F h
    ⟨hU, hJ, he, heb, hV, hDisjoint.mono_left (hsub.trans inter_subset_right),
      ⟨u, hu, hlimit, hrepV⟩, hκ, hlaw⟩
  obtain ⟨⟨x, θ⟩, ⟨hx, hθ⟩, hcoord⟩ := hmem
  change turn o θ (e x) = geodesicFlow g t z at hcoord
  change 1 / 2 ≤ -(verticalDerivative o F (geodesicFlow g t z)).im
  rw [← hcoord]
  linarith only [hbound x hx θ hθ]

end GrassmannianYangyang.Provider
