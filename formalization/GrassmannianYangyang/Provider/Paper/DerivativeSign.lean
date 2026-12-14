module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
import GrassmannianYangyang.Frozen.Paper.GapIdentity
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import Mathlib.MeasureTheory.Measure.OpenPos
import Mathlib.Probability.Kernel.Composition.MapComap
import Mathlib.Probability.Kernel.Composition.IntegralCompProd
import TauCeti.MeasureTheory.Integral.Bind
import TauCeti.MeasureTheory.Measure.Support

/-!
# Pointwise vertical sign on a support gap (`GE-S3-sign`)

We combine the local disintegration hypothesis on the gap `W`, the frozen gap
derivative identity (`GE-S3-gap`) evaluated at each singleton `{θ}`, and
continuity of `verticalDerivative o F` along `W` to eliminate the exceptional
base set without intersecting uncountably many full-measure sets.
-/

@[expose] public noncomputable section

open MeasureTheory ProbabilityTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution.Surface Real Bundle ContMDiffRiemannianMetric
open scoped ComplexConjugate RealInnerProductSpace

section Helpers

local notation "Θ" => AddCircle (2 * π)

/-- `t ↦ sin(t / 2)^2` is `2π`-periodic. -/
private theorem sinSqHalf_periodic :
    Function.Periodic (fun t : ℝ ↦ Real.sin (t / 2) ^ 2) (2 * π) := by
  intro t
  dsimp only
  have h : (t + 2 * π) / 2 = t / 2 + π := by ring
  rw [h, Real.sin_add_pi, neg_sq]

/-- `sin(t / 2)^2` descended to `AddCircle (2 * π)`. -/
private def sinSqHalfCircle : Θ → ℝ :=
  sinSqHalf_periodic.lift

private theorem sinSqHalfCircle_coe (t : ℝ) :
    sinSqHalfCircle (t : Θ) = Real.sin (t / 2) ^ 2 :=
  rfl

private theorem continuous_sinSqHalfCircle : Continuous sinSqHalfCircle := by
  have hcont : Continuous (fun t : ℝ ↦ Real.sin (t / 2) ^ 2) := by fun_prop
  exact hcont.quotient_liftOn' _

private theorem sinSqHalfCircle_pos {u : Θ} (hu : u ≠ 0) : 0 < sinSqHalfCircle u := by
  induction u using QuotientAddGroup.induction_on with
  | H t =>
    rw [sinSqHalfCircle_coe]
    refine sq_pos_of_ne_zero fun hsin ↦ hu ?_
    obtain ⟨k, hk⟩ := Real.sin_eq_zero_iff.mp hsin
    rw [QuotientAddGroup.eq_zero_iff]
    refine ⟨k, ?_⟩
    simp only [zsmul_eq_mul]
    linarith

/-- Step 2 integral comparison: if `κ` puts zero mass on the periodic preimage of an open
neighborhood `G` of `(θ : Θ)`, then `(sin((θ - φ) / 2)^2)⁻¹` is `κ`-integrable with integral
at least `1`. -/
private theorem one_le_integral_inv_sinSqHalf {κ : ProbabilityMeasure ℝ}
    {G : Set Θ} (hG : IsOpen G) {θ : ℝ} (hθ : (θ : Θ) ∈ G)
    (hnull : ∀ᵐ φ : ℝ ∂κ.toMeasure, (φ : Θ) ∉ G) :
    1 ≤ ∫ φ : ℝ, (Real.sin ((θ - φ) / 2) ^ 2)⁻¹ ∂κ.toMeasure := by
  let g₀ : Θ → ℝ := fun ψ ↦ (sinSqHalfCircle ((θ : Θ) - ψ))⁻¹
  have hg₀_cont : ContinuousOn g₀ Gᶜ := by
    refine ContinuousOn.inv₀ ?_ ?_
    · exact (continuous_sinSqHalfCircle.comp (continuous_const.sub continuous_id)).continuousOn
    · intro ψ hψ
      exact (sinSqHalfCircle_pos
        (sub_ne_zero.mpr (show (θ : Θ) ≠ ψ from fun heq ↦ hψ (heq ▸ hθ)))).ne'
  have : Fact (0 < 2 * π) := ⟨Real.two_pi_pos⟩
  obtain ⟨C, hC⟩ := hG.isClosed_compl.isCompact.exists_bound_of_continuousOn hg₀_cont
  have hmeas : Measurable (fun φ : ℝ ↦ (Real.sin ((θ - φ) / 2) ^ 2)⁻¹) := by fun_prop
  have heq_g₀ (φ : ℝ) : (Real.sin ((θ - φ) / 2) ^ 2)⁻¹ = g₀ (φ : Θ) := by
    simp only [g₀, ← QuotientAddGroup.mk_sub, sinSqHalfCircle_coe]
  have hint : Integrable (fun φ : ℝ ↦ (Real.sin ((θ - φ) / 2) ^ 2)⁻¹) κ.toMeasure := by
    refine Integrable.of_bound hmeas.aestronglyMeasurable C ?_
    filter_upwards [hnull] with φ hφ
    rw [heq_g₀ φ]
    exact hC (φ : Θ) hφ
  have hle : ∀ᵐ φ : ℝ ∂κ.toMeasure, (1 : ℝ) ≤ (Real.sin ((θ - φ) / 2) ^ 2)⁻¹ := by
    filter_upwards [hnull] with φ hφ
    have hpos : 0 < Real.sin ((θ - φ) / 2) ^ 2 := by
      have hne : ((θ - φ : ℝ) : Θ) ≠ 0 := by
        rw [QuotientAddGroup.mk_sub]
        exact sub_ne_zero.mpr fun heq ↦ hφ (heq ▸ hθ)
      simpa only [sinSqHalfCircle_coe] using sinSqHalfCircle_pos hne
    exact (one_le_inv₀ hpos).mpr (Real.sin_sq_le_one _)
  have hmono := integral_mono_ae (integrable_const (1 : ℝ)) hint hle
  simpa only [integral_const, probReal_univ, one_smul] using hmono

/-- Local pushforward kernel associated to a measurable family of probabilities `κ` and a
jointly measurable map `r : X × T → Y`. -/
private def signPushKernel {X T Y : Type*} [MeasurableSpace X] [MeasurableSpace T]
    [MeasurableSpace Y] (κ : X → ProbabilityMeasure T) (hκ : Measurable κ)
    (r : X × T → Y) : Kernel X Y :=
  (Kernel.id ×ₖ (⟨fun x ↦ (κ x).toMeasure, measurable_subtypeVal.comp hκ⟩ :
    Kernel X T)).map r

private theorem signPushKernel_apply {X T Y : Type*}
    [MeasurableSpace X] [MeasurableSpace T] [MeasurableSpace Y]
    (κ : X → ProbabilityMeasure T) (hκ : Measurable κ) {r : X × T → Y} (hr : Measurable r)
    (x : X) : signPushKernel κ hκ r x = (κ x).toMeasure.map (fun t ↦ r (x, t)) := by
  unfold signPushKernel
  let η : Kernel X T := ⟨fun x ↦ (κ x).toMeasure, measurable_subtypeVal.comp hκ⟩
  let _ : IsMarkovKernel η := ⟨fun x ↦ (κ x).prop⟩
  ext A hA
  change ((Kernel.id ×ₖ η).map r) x A = _
  have hx : Measurable (fun t ↦ r (x, t)) := hr.comp measurable_prodMk_left
  rw [Kernel.map_apply' _ hr _ hA, Kernel.id_prod_apply' _ _ (hr hA), Measure.map_apply hx hA]
  rfl

private theorem signPushKernel_markov {X T Y : Type*}
    [MeasurableSpace X] [MeasurableSpace T] [MeasurableSpace Y]
    (κ : X → ProbabilityMeasure T) (hκ : Measurable κ) {r : X × T → Y}
    (hr : Measurable r) : IsMarkovKernel (signPushKernel κ hκ r) := by
  constructor
  intro x
  rw [signPushKernel_apply κ hκ hr x]
  exact (Measure.isProbabilityMeasure_map_iff
    (hr.comp measurable_prodMk_left).aemeasurable).mpr inferInstance

/-- Step 1 measure identification: equality on continuous real tests determines the
restricted Borel measure `μ.restrict (base ⁻¹' U)`. -/
private theorem local_bind_eq_restrict {X T Y : Type*} [MeasurableSpace X] [MeasurableSpace T]
    [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [CompactSpace Y]
    [HasOuterApproxClosed Y] (m : Measure X) [IsFiniteMeasure m]
    (μ : Measure Y) [IsFiniteMeasure μ] {U : Set X} (hU : MeasurableSet U)
    (base : Y → X) (κ : X → ProbabilityMeasure T) (hκ : Measurable κ)
    {r : X × T → Y} (hr : Measurable r) (r₀ : X → T → Y)
    (hrr : ∀ x ∈ U, ∀ t, r (x, t) = r₀ x t)
    (hlaw : ∀ f : C(Y, ℝ),
      (∫ y in base ⁻¹' U, f y ∂μ) =
        ∫ x in U, (∫ t, f (r₀ x t) ∂(κ x).toMeasure) ∂m) :
    (m.restrict U).bind (signPushKernel κ hκ r) = μ.restrict (base ⁻¹' U) := by
  let η := signPushKernel κ hκ r
  let _ : IsMarkovKernel η := signPushKernel_markov κ hκ hr
  change (m.restrict U).bind η = _
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro f
  rw [Measure.integral_bind η.aemeasurable
    (f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))]
  have ht := hlaw f.toContinuousMap
  change (∫ y in base ⁻¹' U, f y ∂μ) =
    ∫ x in U, (∫ t, f (r₀ x t) ∂(κ x).toMeasure) ∂m at ht
  rw [ht]
  apply integral_congr_ae
  filter_upwards [ae_restrict_mem hU] with x hx
  have hrx : Measurable (fun t ↦ r (x, t)) := hr.comp measurable_prodMk_left
  change ∫ y, f y ∂η x = _
  rw [signPushKernel_apply κ hκ hr x,
    integral_map hrx.aemeasurable f.continuous.aestronglyMeasurable]
  simp only [hrr x hx]

end Helpers

section Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : GrassmannianYangyang.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "Θ" => AddCircle (2 * π)
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Step 3 helper: `verticalDerivative o F` is continuous on any open set `W` where `F`
is smooth at every direction. -/
private theorem continuousOn_verticalDerivative {F : S → ℂ} {W : Set S}
    (hF : ∀ z ∈ W, letI : R := ⟨g.toRiemannianMetric⟩; SmoothAtDirection o F z) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ContinuousOn (verticalDerivative o F) W := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro z₀ hz₀W
  obtain ⟨c, hz₀c, _⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z₀
  have hsmooth : ContDiffAt ℝ 1 (F ∘ (c.chart ι).symm) (c.chart ι z₀) :=
    (hF z₀ hz₀W c hz₀c).of_le (by simp)
  obtain ⟨N, hN_nhds, hN_diff⟩ := hsmooth.contDiffOn (m := 1) le_rfl (by simp)
  obtain ⟨V, hVN, hV_open, hz₀V⟩ := mem_nhds_iff.mp hN_nhds
  have hV_diff : ContDiffOn ℝ 1 (F ∘ (c.chart ι).symm) V := hN_diff.mono hVN
  have hcont_fderiv : ContinuousAt (fun z : S ↦
      fderiv ℝ (F ∘ (c.chart ι).symm) (c.chart ι z) (ι (0, 1))) z₀ := by
    have hfd : ContinuousAt (fderiv ℝ (F ∘ (c.chart ι).symm)) (c.chart ι z₀) :=
      (hV_diff.continuousOn_fderiv_of_isOpen hV_open le_rfl).continuousAt (hV_open.mem_nhds hz₀V)
    exact (hfd.comp ((c.chart ι).continuousAt hz₀c)).clm_apply continuousAt_const
  apply ContinuousAt.continuousWithinAt
  apply hcont_fderiv.congr
  have hmem : ∀ᶠ z in 𝓝 z₀, z ∈ c.source ∧ c.chart ι z ∈ V :=
    (c.open_source.eventually_mem hz₀c).and
      (((c.chart ι).continuousAt hz₀c).eventually (hV_open.eventually_mem hz₀V))
  filter_upwards [hmem] with z ⟨hzc, hzV⟩
  have hfd_at : HasFDerivAt (F ∘ (c.chart ι).symm)
      (fderiv ℝ (F ∘ (c.chart ι).symm) (c.chart ι z)) (c.chart ι z) :=
    ((hV_diff.differentiableOn one_ne_zero _ hzV).differentiableAt
      (hV_open.mem_nhds hzV)).hasFDerivAt
  have hcomp : HasDerivAt ((F ∘ (c.chart ι).symm) ∘ fun t : ℝ ↦ c.chart ι (rotate o t z))
      (fderiv ℝ (F ∘ (c.chart ι).symm) (c.chart ι z) (ι (0, 1))) 0 :=
    (by rwa [rotate_zero] : HasFDerivAt (F ∘ (c.chart ι).symm)
      (fderiv ℝ (F ∘ (c.chart ι).symm) (c.chart ι z)) (c.chart ι (rotate o 0 z))).comp_hasDerivAt
      0 (c.hasDerivAt_rotate ι hzc)
  have hev : (fun t : ℝ ↦ (F ∘ (c.chart ι).symm) (c.chart ι (rotate o t z))) =ᶠ[𝓝 0]
      (fun t : ℝ ↦ F (rotate o t z)) :=
    (c.eventually_rotate ι hzc).mono fun t ht ↦
      congrArg F ((c.chart ι).left_inv ht.1)
  exact (hcomp.congr_of_eventuallyEq hev.symm).deriv.symm

omit [Fact (finrank ℝ B = 2)] in
/-- Step 1: for `area g`-a.e. `x ∈ U`, `κ x` assigns zero mass to the periodic preimage
of `q '' J`. -/
private theorem periodic_gap_ae_null
    (μ : ProbabilityMeasure S) (U : Set M) (J : Set ℝ) (e : M → S)
    (κ : M → ProbabilityMeasure ℝ) (hU : IsOpen U) (he : ContinuousOn e U)
    (hκ : Measurable κ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let r : M → ℝ → S := fun x (t : ℝ) ↦ turn o t (e x)
    let W := Set.image (Function.uncurry r) (U ×ˢ J)
    IsOpen W → Disjoint W μ.toMeasure.support →
    (∀ f : C(S, ℝ),
      (∫ z in baseProjection g ⁻¹' U, f z ∂μ.toMeasure) =
      ∫ x in U, (∫ t, f (r x t) ∂(κ x).toMeasure) ∂(areaProbability g).toMeasure) →
    ∀ᵐ x ∂(area g).toMeasure, x ∈ U →
      ∀ᵐ φ : ℝ ∂(κ x).toMeasure, (φ : Θ) ∉ (fun s : ℝ ↦ (s : Θ)) '' J := by
  classical
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro r W hW hdisj hlaw
  let _ : Nonempty S := ⟨e (Classical.arbitrary M)⟩
  let r₁ : M × ℝ → S :=
    (U ×ˢ (univ : Set ℝ)).piecewise (Function.uncurry r) (fun _ ↦ Classical.arbitrary S)
  have hr₁ : Measurable r₁ := by
    refine ContinuousOn.measurable_piecewise ?_ continuousOn_const
      (hU.measurableSet.prod MeasurableSet.univ)
    have hc : ContinuousOn (fun p : M × ℝ ↦ ((p.2 : Θ), e p.1)) (U ×ˢ univ) :=
      ((AddCircle.continuous_mk' (2 * π)).comp continuous_snd).continuousOn.prodMk
        (he.comp continuous_fst.continuousOn fun _ hp ↦ hp.1)
    exact (continuous_turn o).comp_continuousOn hc
  have hrr : ∀ x ∈ U, ∀ t : ℝ, r₁ (x, t) = r x t := fun x hx t ↦
    piecewise_eq_of_mem _ _ _ ⟨hx, trivial⟩
  let m := (areaProbability g).toMeasure
  let η := signPushKernel κ hκ r₁
  let _ : IsMarkovKernel η := signPushKernel_markov κ hκ hr₁
  have hbind : (m.restrict U).bind η = μ.toMeasure.restrict (baseProjection g ⁻¹' U) :=
    local_bind_eq_restrict m μ.toMeasure hU.measurableSet (baseProjection g) κ hκ hr₁ r hrr hlaw
  have hW_zero : μ.toMeasure W = 0 := by
    rw [measure_eq_zero_iff_ae_notMem]
    have hs : ∀ᵐ z ∂μ.toMeasure, z ∈ μ.toMeasure.support := Measure.support_mem_ae
    exact hs.mono fun _ hz hzW ↦ Set.disjoint_left.mp hdisj hzW hz
  have hηW : ∀ᵐ x ∂m.restrict U, ∀ᵐ y ∂η x, y ∉ W := by
    apply Measure.ae_ae_of_ae_bind η.aemeasurable
    rw [← measure_eq_zero_iff_ae_notMem, hbind, Measure.restrict_apply hW.measurableSet]
    exact measure_mono_null inter_subset_left hW_zero
  have hae_m : ae m = ae (area g).toMeasure := by
    change ae (g.areaProbability : Measure M) = ae (g.area : Measure M)
    rw [GrassmannianEquidistribution.SmoothMetric.areaProbability,
      FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero]
    exact Measure.ae_smul_measure_eq (inv_ne_zero (g.area.mass_ne_zero_iff.mpr g.area_ne_zero)) _
  rw [← hae_m, ← ae_restrict_iff' hU.measurableSet]
  filter_upwards [ae_restrict_mem hU.measurableSet, hηW] with x hxU hxW
  have hrx : Measurable (r x) :=
    ((continuous_turn o).comp
      ((AddCircle.continuous_mk' (2 * π)).prodMk continuous_const)).measurable
  rw [signPushKernel_apply κ hκ hr₁ x,
    show (fun t ↦ r₁ (x, t)) = r x from funext (hrr x hxU),
    ae_map_iff hrx.aemeasurable hW.measurableSet.compl] at hxW
  filter_upwards [hxW] with φ hφ
  rintro ⟨s, hsJ, hsφ⟩
  apply hφ
  exact ⟨(x, s), ⟨hxU, hsJ⟩, congrArg (fun a : Θ ↦ turn o a (e x)) hsφ⟩

variable (μ : ProbabilityMeasure (UnitSphere g))
variable (U : Set M) (J : Set ℝ) (e : M → UnitSphere g) (κ : M → ProbabilityMeasure ℝ)
  (F : UnitSphere g → ℂ)

/-- GE-S3-sign. Pointwise bound on the smooth gap. -/
theorem derivativeSign
    (h : μ ∈ admissible g) :
      letI : R := ⟨g.toRiemannianMetric⟩
      let recOn := fun (F : S → ℂ) (W : Set S) ↦
        ∃ u : D, IsDistribution o u ∧
          (∀ f : S → ℂ, SmoothTest o f →
            Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
              ∑ k ∈ Finset.range n, 2 * pairing μ.toMeasure (dualMode o ((k : ℤ)+1) f))
              atTop (𝓝 (u f))) ∧ RepresentsOn o (liouville g) u F W
      (let r : M → ℝ → S := fun x (t : ℝ) ↦ turn o t (e x)
      let W := Set.image (Function.uncurry r) (U ×ˢ J)
      IsOpen U ∧ IsOpen J ∧ ContinuousOn e U ∧ (∀ x : M, x ∈ U → (e x).val.proj = x) ∧
      IsOpen W ∧ Disjoint W μ.toMeasure.support ∧ recOn F W ∧
      Measurable κ ∧ ∀ f : C(S,ℝ),
        (∫ z in baseProjection g ⁻¹' U, f z ∂μ.toMeasure) =
        ∫ x in U, (∫ t, f (r x t) ∂(κ x).toMeasure) ∂(areaProbability g).toMeasure) →
    ∀ x : M, x ∈ U → ∀ θ : ℝ, θ ∈ J → (verticalDerivative o F (turn o θ (e x))).im ≤ -1/2 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro recOn H x hxU θ hθJ
  have ⟨hU, hJ, he, _, hW, hdisj, ⟨_, _, _, huF⟩, hκ, hlaw⟩ := H
  let G : Set Θ := (fun s : ℝ ↦ (s : Θ)) '' J
  have hG : IsOpen G := QuotientAddGroup.isOpenMap_coe _ hJ
  have hnull := periodic_gap_ae_null g o μ U J e κ hU he hκ hW hdisj hlaw
  have hgap := GrassmannianYangyang.gapIdentity g o μ U J e κ F h {θ}
    isCompact_singleton (singleton_subset_iff.mpr hθJ) H
  have hae_le : ∀ᵐ y ∂(area g).toMeasure, y ∈ U →
      (verticalDerivative o F (turn o θ (e y))).im ≤ -1 / 2 := by
    filter_upwards [hnull, hgap] with y hyn hyg hyU
    have hvd := (hyg hyU).2 θ (mem_singleton θ)
    rw [hvd.2]
    have him : (-Complex.I / 2 *
        (↑(∫ φ, (Real.sin ((θ - φ) / 2) ^ 2)⁻¹ ∂(κ y).toMeasure) : ℂ)).im =
        -(1 / 2) * ∫ φ, (Real.sin ((θ - φ) / 2) ^ 2)⁻¹ ∂(κ y).toMeasure := by
      simp only [Complex.mul_im, Complex.div_ofNat_re, Complex.div_ofNat_im, Complex.neg_re,
        Complex.neg_im, Complex.I_re, Complex.I_im, Complex.ofReal_re, Complex.ofReal_im]
      ring
    rw [him]
    have hone := one_le_integral_inv_sinSqHalf hG (mem_image_of_mem _ hθJ) (hyn hyU)
    linarith
  let q_fn : M → ℝ := fun y ↦ (verticalDerivative o F (turn o θ (e y))).im
  have hturn_cont : ContinuousOn (fun y : M ↦ turn o (θ : Θ) (e y)) U :=
    (continuous_turn o).comp_continuousOn (continuousOn_const.prodMk he)
  have hturn_maps : MapsTo (fun y : M ↦ turn o (θ : Θ) (e y)) U
      (Set.image (Function.uncurry (fun y (t : ℝ) ↦ turn o t (e y))) (U ×ˢ J)) :=
    fun y hyU ↦ ⟨(y, θ), ⟨hyU, hθJ⟩, rfl⟩
  have hq_cont : ContinuousOn q_fn U :=
    Complex.continuous_im.comp_continuousOn
      ((continuousOn_verticalDerivative g o huF.1).comp hturn_cont hturn_maps)
  by_contra hnot
  have hlt : -1 / 2 < q_fn x := lt_of_not_ge hnot
  let V : Set M := U ∩ q_fn ⁻¹' Ioi (-1 / 2)
  have hV_open : IsOpen V := hq_cont.isOpen_inter_preimage hU isOpen_Ioi
  have hV_pos : 0 < (area g).toMeasure V := by
    let _ : Measure.IsOpenPosMeasure (area g : Measure M) := g.area_open_pos
    exact hV_open.measure_pos _ ⟨x, hxU, hlt⟩
  have hV_zero : (area g).toMeasure V = 0 := by
    rw [measure_eq_zero_iff_ae_notMem]
    filter_upwards [hae_le] with y hy hyV
    exact not_lt_of_ge (hy hyV.1) hyV.2
  exact hV_pos.ne' hV_zero

end Surface

end GrassmannianYangyang.Provider
