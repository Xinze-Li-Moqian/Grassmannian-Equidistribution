module

public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.Liouville.UnnormalizedLiouville
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.GaussBonnet.Euler
public import Mathlib.Probability.Kernel.Basic
import Grassmannian.MeasureTheory.Probability.BallDifferentiation
import Grassmannian.Analysis.Fourier.Angles.Herglotz
import Grassmannian.Paper.Preliminaries.AngularDisintegration
import Grassmannian.Geometry.UnitTangentBundle.AbsoluteSine
import Mathlib.Probability.Kernel.Disintegration.Unique
import Mathlib.Probability.Kernel.MeasurableIntegral

/-!
# Sharp fibre inequality and equality for angular energy (`GE-S4-max`)

Proof of `Grassmannian.Surfaces.angularMaximum` following the five-step
Fourier fibre proof using `GE-S4-sine` and `GE-S2-disint`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology ComplexConjugate
open scoped Grassmannian.SmoothMetric RealInnerProductSpace

namespace Grassmannian.Surfaces

open Real Classical ProbabilityTheory

local instance instFactZeroLtTwoPi : Fact (0 < 2 * π) := ⟨by positivity⟩

private lemma smul_measure_bind {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (c : ENNReal) (μ : Measure X) (κ : Kernel X Y) :
    (c • μ).bind κ = c • (μ.bind κ) := by
  ext s hs
  rw [Measure.bind_apply hs (Kernel.aemeasurable κ), smul_apply,
    Measure.bind_apply hs (Kernel.aemeasurable κ), lintegral_smul_measure, smul_eq_mul]

/-- Specialize the mixed identity to equal laws. The sign of the angular
coordinate disappears upon taking the squared norm. -/
private lemma hasSum_angular_self {X : Type*} [MeasurableSpace X]
    (μ : Measure X) [IsProbabilityMeasure μ] (ζ : X → ℂ)
    (hm : Measurable ζ) (hb : ∀ z, ‖ζ z‖ ≤ 1) (hu : ∀ᵐ z ∂μ, ‖ζ z‖ = 1) :
    HasSum (fun n : ℕ ↦ (4 / π) * ‖∫ z, (conj (ζ z)) ^ (2 * (n + 1)) ∂μ‖ ^ 2 /
        (4 * (n + 1 : ℝ) ^ 2 - 1))
      (2 / π - ∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂μ ∂μ) := by
  refine (Angular.hasSum_angular_pair μ μ ζ hm hb hu hu).congr_fun fun n ↦ ?_
  simp only [Complex.star_def, Complex.mul_conj, Complex.ofReal_re, Complex.normSq_eq_norm_sq,
    ← map_pow, integral_conj, RCLike.norm_conj]

private lemma hasSum_angle_deficit (ρ : ProbabilityMeasure (AddCircle (2 * π))) :
    HasSum (fun n : ℕ ↦ (4 / π) *
        ‖Grassmannian.angularMoment (ρ : Measure _) (2 * (n + 1))‖ ^ 2 /
        (4 * (n + 1 : ℝ) ^ 2 - 1))
      (2 / π - ∫ θ, ∫ φ, |(Grassmannian.angularVector (θ - φ)).im|
        ∂(ρ : Measure _) ∂(ρ : Measure _)) := by
  have h := hasSum_angular_self (ρ : Measure _) angularVector angularVector.continuous.measurable
    (fun z ↦ (angularVector_norm z).le) (Eventually.of_forall angularVector_norm)
  simp_rw [angularVector_sub]
  refine h.congr_fun fun n ↦ ?_
  have he (θ : AddCircle (2 * π)) :
      (conj (angularVector θ)) ^ (2 * (n + 1)) =
        AddCircle.fourier (-(2 * (n + 1) : ℤ)) θ := by
    rw [AddCircle.fourier_neg, fourier_radians, ← map_pow, ← zpow_natCast]
    push_cast
    rfl
  simp_rw [he]
  rfl

section Geometry

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

private abbrev fibreDot (g : SmoothMetric B M) (z w : UnitSphere g) : ℝ :=
  if h : z.val.proj = w.val.proj then
    g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0

private abbrev fibreFrames (g : SmoothMetric B M) :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  TauCeti.OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) ℂ

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private lemma measurable_fibreDot_left (g : SmoothMetric B M) (e : UnitSphere g) :
    Measurable (fun z : UnitSphere g ↦ fibreDot g z e) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  let s : Set (UnitSphere g) := {z | z.val.proj = e.val.proj}
  have hs : MeasurableSet s :=
    (isClosed_eq (baseProjection g).continuous continuous_const).measurableSet
  apply measurable_of_restrict_of_restrict_compl hs
  · let w (z : s) : TangentSpace 𝓘(ℝ, B) z.val.val.proj :=
      (show z.val.val.proj = e.val.proj from z.property).symm ▸ e.val.snd
    have hw : Continuous (fun z : s ↦ Bundle.TotalSpace.mk' B z.val.val.proj (w z)) := by
      refine (continuous_const (y := e.val)).congr ?_
      intro z
      obtain ⟨⟨⟨b, v⟩, hv⟩, h⟩ := z
      change b = e.val.proj at h
      subst h
      rfl
    have hz : Continuous (fun z : s ↦ Bundle.TotalSpace.mk' B z.val.val.proj z.val.val.snd) :=
      continuous_subtypeVal.comp continuous_subtypeVal
    refine ((hz.inner_bundle hw).congr ?_).measurable
    intro z
    dsimp only [Set.domRestrict_apply, fibreDot]
    rw [dite_eq_left (show z.val.val.proj = e.val.proj from z.property)]
    rfl
  · refine ((continuous_const (y := (0 : ℝ))).congr ?_).measurable
    intro z
    dsimp only [Set.domRestrict_apply, fibreDot]
    rw [dite_eq_right (show z.val.val.proj ≠ e.val.proj from z.property)]

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private lemma sqrt_one_sub_fibreDot_sq_eq_absoluteSine (g : SmoothMetric B M)
    {z w : UnitSphere g} (h : z.val.proj = w.val.proj) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    √(1 - fibreDot g z w ^ 2) = Grassmannian.UnitTangent.absoluteSine z w := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨⟨bx, vx⟩, hvx⟩ := z
  obtain ⟨⟨by_, vy⟩, hvy⟩ := w
  change bx = by_ at h
  subst h
  unfold Grassmannian.UnitTangent.absoluteSine
  rw [dite_eq_left rfl]
  dsimp only [fibreDot]
  rw [dite_eq_left rfl]
  congr 3
  exact (real_inner_comm (F := TangentSpace 𝓘(ℝ, B) bx) vx vy).symm

omit [Fact (finrank ℝ B = 2)] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private lemma measurable_sqrt_one_sub_fibreDot_sq (g : SmoothMetric B M) :
    Measurable (Function.uncurry fun z w : UnitSphere g ↦ √(1 - fibreDot g z w ^ 2)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := g.sphereSecondCountable
  let s : Set (UnitSphere g × UnitSphere g) := {q | q.1.val.proj = q.2.val.proj}
  have hs : MeasurableSet s :=
    (isClosed_eq ((baseProjection g).continuous.comp continuous_fst)
      ((baseProjection g).continuous.comp continuous_snd)).measurableSet
  apply measurable_of_restrict_of_restrict_compl hs
  · have habs := Grassmannian.UnitTangent.measurable_absoluteSine
      (I := 𝓘(ℝ, B)) (M := M)
    have hfun : s.domRestrict
        (Function.uncurry fun z w : UnitSphere g ↦ √(1 - fibreDot g z w ^ 2)) =
        (Function.uncurry Grassmannian.UnitTangent.absoluteSine) ∘ Subtype.val := by
      funext q
      exact sqrt_one_sub_fibreDot_sq_eq_absoluteSine g q.property
    rw [hfun]
    exact habs.comp measurable_subtypeVal
  · refine ((continuous_const (y := (1 : ℝ))).congr ?_).measurable
    intro q
    dsimp only [Set.domRestrict_apply, Function.uncurry, fibreDot]
    rw [dite_eq_right (show q.val.1.val.proj ≠ q.val.2.val.proj from q.property)]
    norm_num

omit [Fact (finrank ℝ B = 2)] [CompactSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private lemma stronglyMeasurable_energy (g : SmoothMetric B M)
    (κ : Kernel M (UnitSphere g)) [IsMarkovKernel κ] :
    StronglyMeasurable (fun x : M ↦ ∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂κ x ∂κ x) := by
  apply StronglyMeasurable.integral_kernel_prod_right
  exact StronglyMeasurable.integral_kernel_prod_right'
    (κ := κ.comap Prod.fst measurable_fst)
    ((measurable_sqrt_one_sub_fibreDot_sq g).stronglyMeasurable.comp_measurable
      (measurable_fst.snd.prodMk measurable_snd))

/-! ### Step 1: Uniqueness of Markov fibre disintegrations and reversal invariance -/

omit [Fact (finrank ℝ B = 2)] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M] in
private lemma compProd_eq_map_graph (g : SmoothMetric B M)
    {ν : Measure (UnitSphere g)} [IsFiniteMeasure ν]
    {κ : Kernel M (UnitSphere g)} [IsMarkovKernel κ]
    (hd : (area g : Measure M).bind κ = ν)
    (hf : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x) :
    (area g : Measure M) ⊗ₘ κ = ν.map (fun z ↦ (baseProjection g z, z)) := by
  have hgraph : Measurable (fun z : UnitSphere g ↦ (baseProjection g z, z)) :=
    (baseProjection g).continuous.measurable.prodMk measurable_id
  have : IsFiniteMeasure (ν.map (fun z ↦ (baseProjection g z, z))) :=
    Measure.isFiniteMeasure_map ν _
  refine Measure.ext_prod fun {U V} hU hV ↦ ?_
  rw [Measure.compProd_apply (hU.prod hV), Measure.map_apply hgraph (hU.prod hV),
    ← hd, Measure.bind_apply (hgraph (hU.prod hV)) (Kernel.aemeasurable κ)]
  refine lintegral_congr_ae ?_
  filter_upwards [hf] with x hx
  refine measure_congr ?_
  filter_upwards [hx] with z hz
  change (x ∈ U ∧ z ∈ V) ↔ (baseProjection g z ∈ U ∧ z ∈ V)
  rw [hz]

private lemma kernel_eq_ae_of_bind_eq (g : SmoothMetric B M)
    {ν : Measure (UnitSphere g)} [IsFiniteMeasure ν]
    {κ₁ κ₂ : Kernel M (UnitSphere g)} [IsMarkovKernel κ₁] [IsMarkovKernel κ₂]
    (h1 : (area g : Measure M).bind κ₁ = ν) (h2 : (area g : Measure M).bind κ₂ = ν)
    (hf1 : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ₁ x, baseProjection g z = x)
    (hf2 : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ₂ x, baseProjection g z = x) :
    κ₁ =ᵐ[(area g : Measure M)] κ₂ := by
  have : StandardBorelSpace (UnitSphere g) := by
    let _ : MetricSpace (UnitSphere g) := TopologicalSpace.metrizableSpaceMetric (UnitSphere g)
    infer_instance
  have : Nonempty (UnitSphere g) := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    let x0 : M := Classical.arbitrary M
    exact ⟨Grassmannian.UnitTangent.framedDirection
      (I := 𝓘(ℝ, B)) ⟨x0, Grassmannian.UnitTangent.frameAtPoint x0⟩ 0⟩
  have hprod : (area g : Measure M) ⊗ₘ κ₁ = (area g : Measure M) ⊗ₘ κ₂ :=
    (compProd_eq_map_graph g h1 hf1).trans (compProd_eq_map_graph g h2 hf2).symm
  have hc1 := ProbabilityTheory.condKernel_compProd (area g : Measure M) κ₁
  have hc2 := ProbabilityTheory.condKernel_compProd (area g : Measure M) κ₂
  have hck : ((area g : Measure M) ⊗ₘ κ₁).condKernel =
      ((area g : Measure M) ⊗ₘ κ₂).condKernel := by
    congr 1
  rw [hck] at hc1
  exact hc1.symm.trans hc2

private lemma ae_map_reversal_eq (g : SmoothMetric B M)
    {ν : Measure (UnitSphere g)} [IsFiniteMeasure ν]
    {κ : Kernel M (UnitSphere g)} [IsMarkovKernel κ]
    (hr : ν.map (reversal g) = ν) (hi : ∀ t : ℝ, ν.map (geodesicFlow g t) = ν)
    (hm : ν.map (baseProjection g) = (area g : Measure M))
    (hd : (area g : Measure M).bind κ = ν)
    (hf : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x) :
    ∀ᵐ x ∂(area g : Measure M), (κ x).map (reversal g) = κ x := by
  have hmass_ne : (area g).mass ≠ 0 := (area g).mass_ne_zero_iff.mpr g.area_ne_zero
  have hmass_enn : ((area g).mass : ENNReal) ≠ 0 := by exact_mod_cast hmass_ne
  have hmass_top : ((area g).mass : ENNReal) ≠ ⊤ := ENNReal.coe_ne_top
  have hν_univ : ν univ = ((area g).mass : ENNReal) := by
    have h1 := congrArg (fun m : Measure M ↦ m univ) hm
    rw [Measure.map_apply (baseProjection g).continuous.measurable MeasurableSet.univ,
      preimage_univ] at h1
    exact h1.trans (ENNReal.coe_toNNReal (measure_ne_top _ _)).symm
  let μ_meas : Measure (UnitSphere g) := ((area g).mass : ENNReal)⁻¹ • ν
  have hμ_prob : IsProbabilityMeasure μ_meas := ⟨by
    change ((area g).mass : ENNReal)⁻¹ * ν univ = 1
    rw [hν_univ, ENNReal.inv_mul_cancel hmass_enn hmass_top]⟩
  let μ : ProbabilityMeasure (UnitSphere g) := ⟨μ_meas, hμ_prob⟩
  have hμ_adm : μ ∈ admissible g := ⟨fun t ↦ ProbabilityMeasure.toMeasure_injective (by
      change (((area g).mass : ENNReal)⁻¹ • ν).map (geodesicFlow g t) =
        ((area g).mass : ENNReal)⁻¹ • ν
      rw [Measure.map_smul _ ((geodesicFlow g).continuous_toFun t).measurable.aemeasurable, hi t]),
    ProbabilityMeasure.toMeasure_injective (by
      change (((area g).mass : ENNReal)⁻¹ • ν).map (reversal g) =
        ((area g).mass : ENNReal)⁻¹ • ν
      rw [Measure.map_smul _ (reversal g).continuous.measurable.aemeasurable, hr]),
    ProbabilityMeasure.toMeasure_injective (by
      change (((area g).mass : ENNReal)⁻¹ • ν).map (baseProjection g) =
        (areaProbability g : Measure M)
      rw [Measure.map_smul _ (baseProjection g).continuous.measurable.aemeasurable, hm,
        areaProbability, Grassmannian.SmoothMetric.areaProbability,
        FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero,
        ← Measure.coe_nnreal_smul, ENNReal.coe_inv hmass_ne])⟩
  obtain ⟨κ₀, hκ₀, hbind₀, _, hae₀⟩ := Grassmannian.Surfaces.disintegrationAdmissible g hμ_adm
  have hbind_scaled : (area g : Measure M).bind κ₀ = ν := by
    have harea : ((area g).mass : ENNReal) • (areaProbability g : Measure M) =
        (area g : Measure M) := by
      rw [areaProbability, Grassmannian.SmoothMetric.areaProbability,
        FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero,
        ← Measure.coe_nnreal_smul, smul_smul, ENNReal.coe_inv hmass_ne,
        ENNReal.mul_inv_cancel hmass_enn hmass_top, one_smul]
    have hμ_scaled : ((area g).mass : ENNReal) • (μ : Measure (UnitSphere g)) = ν := by
      change ((area g).mass : ENNReal) • (((area g).mass : ENNReal)⁻¹ • ν) = ν
      rw [smul_smul, ENNReal.mul_inv_cancel hmass_enn hmass_top, one_smul]
    rw [← harea, smul_measure_bind, hbind₀, hμ_scaled]
  have hκ_eq : κ =ᵐ[(area g : Measure M)] κ₀ :=
    kernel_eq_ae_of_bind_eq g hd hbind_scaled hf
      (hae₀.mono fun _ hx ↦ hx.2.mono fun _ hz ↦ hz.1)
  filter_upwards [hκ_eq, hae₀] with x hxeq hx₀
  rw [hxeq, hx₀.1]

/-! ### Step 2: The deficit in arbitrary orthonormal coordinates -/

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
private lemma energy_eq_angle_integral (g : SmoothMetric B M) (pFr : fibreFrames g)
    (ρ : ProbabilityMeasure (AddCircle (2 * π))) :
    letI : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
    let μ := (ρ : Measure (AddCircle (2 * π))).map
      (Grassmannian.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) pFr)
    (∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂μ ∂μ) =
      ∫ θ, ∫ φ, |(Grassmannian.angularVector (θ - φ)).im| ∂(ρ : Measure _)
        ∂(ρ : Measure _) := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
  dsimp only
  have hfd := (Grassmannian.UnitTangent.continuous_framedDirection_at
    (I := 𝓘(ℝ, B)) pFr).measurable
  have hm := measurable_sqrt_one_sub_fibreDot_sq g
  have : IsProbabilityMeasure ((ρ : Measure _).map
      (Grassmannian.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) pFr)) :=
    (Measure.isProbabilityMeasure_map_iff hfd.aemeasurable).mpr inferInstance
  rw [integral_map (f := fun z ↦ ∫ w, √(1 - fibreDot g z w ^ 2) ∂((ρ : Measure _).map
      (Grassmannian.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) pFr)))
    hfd.aemeasurable hm.stronglyMeasurable.integral_prod_right'.aestronglyMeasurable]
  refine integral_congr_ae (Eventually.of_forall fun θ ↦ ?_)
  dsimp only
  rw [integral_map (f := fun w ↦ √(1 - fibreDot g
      (Grassmannian.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) pFr θ) w ^ 2))
    hfd.aemeasurable (hm.comp (measurable_const.prodMk measurable_id)).aestronglyMeasurable]
  refine integral_congr_ae (Eventually.of_forall fun φ ↦ ?_)
  dsimp only
  rw [sqrt_one_sub_fibreDot_sq_eq_absoluteSine g
    (z := Grassmannian.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) pFr θ)
    (w := Grassmannian.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) pFr φ) rfl]
  exact Grassmannian.UnitTangent.absoluteSine_frame pFr θ φ

omit [FiniteDimensional ℝ B] [SecondCountableTopology M] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private lemma hasSum_fibre_deficit (g : SmoothMetric B M)
    {x : M} {μ : Measure (UnitSphere g)} [IsProbabilityMeasure μ]
    (hfx : ∀ᵐ z ∂μ, baseProjection g z = x)
    {e f : UnitSphere g} (he : baseProjection g e = x) (hf : baseProjection g f = x)
    (hef : fibreDot g e f = 0) :
    let coeff := fun n : ℕ ↦ ∫ z, ((fibreDot g z e : ℂ) - Complex.I * fibreDot g z f) ^ n ∂μ
    HasSum (fun n : ℕ ↦ (4 / π) * ‖coeff (2 * (n + 1))‖ ^ 2 / (4 * (n + 1 : ℝ) ^ 2 - 1))
      (2 / π - ∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂μ ∂μ) := by
  let ζ : UnitSphere g → ℂ := fun z ↦ ⟨fibreDot g z e, fibreDot g z f⟩
  have hm : Measurable ζ := Complex.equivRealProdCLM.symm.continuous.measurable.comp
    ((measurable_fibreDot_left g e).prodMk (measurable_fibreDot_left g f))
  have hu (z : UnitSphere g) (hz : baseProjection g z = x) : ‖ζ z‖ = 1 :=
    (Angular.frame_coords_unit_and_sine g he hf hef hz).1
  have hb (z : UnitSphere g) : ‖ζ z‖ ≤ 1 := by
    by_cases hz : baseProjection g z = x
    · exact (hu z hz).le
    have he' : z.val.proj ≠ e.val.proj := fun h ↦ hz (h.trans he)
    have hf' : z.val.proj ≠ f.val.proj := fun h ↦ hz (h.trans hf)
    simp only [ζ, fibreDot, dite_eq_right he', dite_eq_right hf']
    exact (norm_zero (E := ℂ)).le.trans zero_le_one
  have hs := hasSum_angular_self μ ζ hm hb (hfx.mono hu)
  have hi : (∫ z, ∫ w, |(ζ z * star (ζ w)).im| ∂μ ∂μ) =
      ∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂μ ∂μ :=
    integral_congr_ae (hfx.mono fun z hz ↦ integral_congr_ae (hfx.mono
      (Angular.frame_coords_unit_and_sine g he hf hef hz).2))
  have hc (z : UnitSphere g) :
      conj (ζ z) = (fibreDot g z e : ℂ) - Complex.I * fibreDot g z f := by
    apply Complex.ext <;> simp [ζ]
  simp_rw [hi, hc] at hs
  exact hs

/-! ### Steps 3–4: Fibrewise bound and equality characterization -/

omit [CompactSpace M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private lemma fibre_energy_le_and_eq_iff (g : SmoothMetric B M)
    {x : M} {μ : Measure (UnitSphere g)} [IsProbabilityMeasure μ]
    (hfx : ∀ᵐ z ∂μ, baseProjection g z = x)
    (hrev : μ.map (reversal g) = μ) :
    (0 ≤ ∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂μ ∂μ) ∧
    (∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂μ ∂μ) ≤ 2 / π ∧
    ((∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂μ ∂μ) = 2 / π ↔
      μ = (angularLaw g x : Measure (UnitSphere g))) := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
  let pFr : fibreFrames g := ⟨x, Grassmannian.UnitTangent.frameAtPoint x⟩
  have hfx' : ∀ᵐ z ∂μ, z.val.proj = pFr.proj := hfx
  obtain ⟨ρ, hρ⟩ := Grassmannian.UnitTangent.exists_angleMeasure
    (I := 𝓘(ℝ, B)) pFr μ hfx'
  have hsum := hasSum_angle_deficit ρ
  rw [← energy_eq_angle_integral g pFr ρ, hρ] at hsum
  have hterm_nonneg : ∀ n : ℕ, 0 ≤ (4 / π) *
      ‖Grassmannian.angularMoment (ρ : Measure _) (2 * (n + 1))‖ ^ 2 /
      (4 * (n + 1 : ℝ) ^ 2 - 1) := by
    intro n
    have hden : (0 : ℝ) < 4 * (n + 1 : ℝ) ^ 2 - 1 := by
      have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      nlinarith
    positivity
  have h0 : 0 ≤ ∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂μ ∂μ :=
    integral_nonneg fun _ ↦ integral_nonneg fun _ ↦ Real.sqrt_nonneg _
  have hle : (∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂μ ∂μ) ≤ 2 / π :=
    sub_nonneg.mp (hsum.nonneg hterm_nonneg)
  refine ⟨h0, hle, ⟨fun heq ↦ ?_, fun heq ↦ ?_⟩⟩
  · have hzero : HasSum (fun n : ℕ ↦ (4 / π) *
        ‖Grassmannian.angularMoment (ρ : Measure _) (2 * (n + 1))‖ ^ 2 /
        (4 * (n + 1 : ℝ) ^ 2 - 1)) 0 := by
      have heq' : (∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂μ ∂μ) = 2 / π := heq
      rw [heq', sub_self] at hsum
      exact hsum
    have hR : (ρ : Measure (AddCircle (2 * π))).map (fun θ ↦ θ + (π : AddCircle (2 * π))) =
        (ρ : Measure _) :=
      Grassmannian.UnitTangent.angleMeasure_antipodal pFr ρ (by rwa [hρ])
    have hhaar : (ρ : Measure (AddCircle (2 * π))) = AddCircle.haarAddCircle := by
      apply Grassmannian.angularMeasure_eq_haar
      intro k hk
      rcases Int.even_or_odd k with ⟨m, rfl⟩ | hodd
      · obtain ⟨n, hn⟩ : ∃ n : ℕ, m = (n + 1 : ℤ) := ⟨(m - 1).toNat, by omega⟩
        have hteq : (4 / π) *
            ‖Grassmannian.angularMoment (ρ : Measure _) (2 * (n + 1))‖ ^ 2 /
            (4 * (n + 1 : ℝ) ^ 2 - 1) = 0 :=
          le_antisymm (le_hasSum hzero n (fun i _ ↦ hterm_nonneg i)) (hterm_nonneg n)
        have hden : (0 : ℝ) < 4 * (n + 1 : ℝ) ^ 2 - 1 := by
          have hnn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
          nlinarith
        have hpos : (0 : ℝ) < (4 / π) / (4 * (n + 1 : ℝ) ^ 2 - 1) := by positivity
        have hmul : ((4 / π) / (4 * (n + 1 : ℝ) ^ 2 - 1)) *
            ‖Grassmannian.angularMoment (ρ : Measure _) (2 * (n + 1))‖ ^ 2 = 0 := by
          linarith [show (4 / π) *
            ‖Grassmannian.angularMoment (ρ : Measure _) (2 * (n + 1))‖ ^ 2 /
            (4 * (n + 1 : ℝ) ^ 2 - 1) =
            ((4 / π) / (4 * (n + 1 : ℝ) ^ 2 - 1)) *
            ‖Grassmannian.angularMoment (ρ : Measure _) (2 * (n + 1))‖ ^ 2 by ring]
        have hmom := norm_eq_zero.mp
          (sq_eq_zero_iff.mp ((mul_eq_zero.mp hmul).resolve_left hpos.ne'))
        have hk_eq : m + m = (2 * (n + 1) : ℤ) := by omega
        simpa [hk_eq] using hmom
      · exact Grassmannian.angularMoment_of_antipodal _ hR hodd
    rw [← hρ, hhaar]
    rfl
  · have hρ_haar : (ρ : Measure (AddCircle (2 * π))) = AddCircle.haarAddCircle := by
      have hfd_emb := (Grassmannian.UnitTangent.continuous_framedDirection_at
        (I := 𝓘(ℝ, B)) pFr).measurableEmbedding
        (Grassmannian.UnitTangent.framedDirection_injective pFr)
      exact hfd_emb.map_injective (hρ.trans heq)
    have hsum0 : HasSum (fun _ : ℕ ↦ (0 : ℝ))
        (2 / π - ∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂μ ∂μ) := by
      refine hsum.congr_fun fun n ↦ ?_
      rw [hρ_haar, Grassmannian.angularMoment_haar _ (by omega)]
      simp
    exact (sub_eq_zero.mp (hasSum_zero.unique hsum0).symm).symm

/-! ### Step 5: Liouville kernel and identification -/

private def angularKernel (g : SmoothMetric B M) : Kernel M (UnitSphere g) :=
  ⟨fun x ↦ (angularLaw g x : Measure (UnitSphere g)),
    Grassmannian.measurable_conditional_law (angularLaw g)⟩

private instance instIsMarkovKernel_angularKernel (g : SmoothMetric B M) :
    IsMarkovKernel (angularKernel g) :=
  ⟨fun x ↦ (angularLaw g x).property⟩

private lemma bind_angularKernel_eq_unnormalizedLiouville (g : SmoothMetric B M) :
    (area g : Measure M).bind (angularKernel g) =
      (unnormalizedLiouville g : Measure (UnitSphere g)) := by
  have hmass_ne : (area g).mass ≠ 0 := (area g).mass_ne_zero_iff.mpr g.area_ne_zero
  have hmass_enn : ((area g).mass : ENNReal) ≠ 0 := by exact_mod_cast hmass_ne
  have hmass_top : ((area g).mass : ENNReal) ≠ ⊤ := ENNReal.coe_ne_top
  have harea : ((area g).mass : ENNReal) • (areaProbability g : Measure M) =
      (area g : Measure M) := by
    rw [areaProbability, Grassmannian.SmoothMetric.areaProbability,
      FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero,
      ← Measure.coe_nnreal_smul, smul_smul, ENNReal.coe_inv hmass_ne,
      ENNReal.mul_inv_cancel hmass_enn hmass_top, one_smul]
  rw [← harea, smul_measure_bind]
  change ((area g).mass : ENNReal) • (liouville g : Measure (UnitSphere g)) =
    (unnormalizedLiouville g : Measure (UnitSphere g))
  rfl

omit [ConnectedSpace M] in
private lemma ae_base_angularKernel (g : SmoothMetric B M) (x : M) :
    ∀ᵐ z ∂angularKernel g x, baseProjection g z = x := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
  rw [ae_iff]
  have hproj := Grassmannian.UnitTangent.angularLaw_projection (I := 𝓘(ℝ, B)) x
  have hcompl : MeasurableSet ({x}ᶜ : Set M) := (measurableSet_singleton x).compl
  have hset : {z : UnitSphere g | ¬ baseProjection g z = x} =
      (baseProjection g) ⁻¹' ({x}ᶜ : Set M) := rfl
  rw [hset, ← Measure.map_apply (baseProjection g).continuous.measurable hcompl]
  change ((Grassmannian.UnitTangent.angularLaw (I := 𝓘(ℝ, B)) x).map
    (Grassmannian.UnitTangent.footpoint 𝓘(ℝ, B) M) : Measure M) {x}ᶜ = 0
  rw [hproj]
  simp

/-! ### Main theorem (`GE-S4-max`) -/

variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
local notation "p" => baseProjection g
local notation "A₀" => (area g : Measure M)

/-- The even Fourier deficit and the equality case for the angular energy. -/
theorem angularMaximum (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g)
    (ν : Measure S) (κ : Kernel M S) (hν : IsFiniteMeasure ν)
    (hr : ν.map (reversal g) = ν) (hi : ∀ t : ℝ, ν.map (geodesicFlow g t) = ν)
    (hm : ν.map p = A₀) (hk : IsMarkovKernel κ) (hd : (A₀).bind κ = ν)
    (hf : ∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, p z = x) :
    let dot (z w : S) : ℝ :=
      if h : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0
    let energy := fun x : M ↦ ∫ z, ∫ w, √(1 - dot z w ^ 2) ∂κ x ∂κ x
    let J := ∫ x, energy x ∂A₀
    let bound := 2 / π * (A₀).real univ
    (∀ᵐ x ∂A₀, ∀ e f : S, p e = x → p f = x → dot e f = 0 →
      let coeff := fun n : ℕ ↦ ∫ z, ((dot z e : ℂ) - Complex.I * dot z f) ^ n ∂κ x
      HasSum (fun n : ℕ ↦ (4 / π) * ‖coeff (2 * (n + 1))‖ ^ 2 / (4 * (n + 1 : ℝ) ^ 2 - 1))
        (2 / π - energy x)) ∧
    J ≤ bound ∧
    (J = bound ↔ ∀ᵐ x ∂A₀, κ x = (angularLaw g x : Measure S)) ∧
    (J = bound ↔ ν = (unnormalizedLiouville g : Measure S)) := by
  have _ := χ
  have _ := hg
  have hrev := ae_map_reversal_eq g hr hi hm hd hf
  let energy := fun x : M ↦ ∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂κ x ∂κ x
  have hfib : ∀ᵐ x ∂A₀, 0 ≤ energy x ∧ energy x ≤ 2 / π ∧
      (energy x = 2 / π ↔ κ x = (angularLaw g x : Measure S)) := by
    filter_upwards [hf, hrev] with x hfx hrx
    exact fibre_energy_le_and_eq_iff g hfx hrx
  have hle_ae : energy ≤ᵐ[A₀] (fun _ ↦ 2 / π) := hfib.mono fun _ hx ↦ hx.2.1
  have hent_int : Integrable energy A₀ := by
    refine Integrable.of_bound (stronglyMeasurable_energy g κ).aestronglyMeasurable (2 / π) ?_
    filter_upwards [hfib] with x hx
    rw [Real.norm_of_nonneg hx.1]
    exact hx.2.1
  have hconst_int : Integrable (fun _ : M ↦ (2 / π : ℝ)) A₀ := integrable_const _
  have hbound_eq : (∫ _ : M, (2 / π : ℝ) ∂A₀) = 2 / π * (A₀).real univ :=
    (integral_const _).trans (mul_comm _ _)
  have hJ_le : (∫ x, energy x ∂A₀) ≤ 2 / π * (A₀).real univ := by
    rw [← hbound_eq]
    exact integral_mono_ae hent_int hconst_int hle_ae
  have hJ_eq_iff_ae : (∫ x, energy x ∂A₀) = 2 / π * (A₀).real univ ↔
      ∀ᵐ x ∂A₀, κ x = (angularLaw g x : Measure S) := by
    rw [← hbound_eq, integral_eq_iff_of_ae_le hent_int hconst_int hle_ae]
    exact ⟨fun h ↦ by filter_upwards [hfib, h] with x hx hxe; exact hx.2.2.mp hxe,
      fun h ↦ by filter_upwards [hfib, h] with x hx hxk; exact hx.2.2.mpr hxk⟩
  have hJ_eq_iff_liou : (∫ x, energy x ∂A₀) = 2 / π * (A₀).real univ ↔
      ν = (unnormalizedLiouville g : Measure S) := by
    rw [hJ_eq_iff_ae]
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · rw [← hd, ← bind_angularKernel_eq_unnormalizedLiouville g]
      exact Measure.bind_congr_right h
    · rw [← bind_angularKernel_eq_unnormalizedLiouville g] at h
      exact kernel_eq_ae_of_bind_eq g hd h.symm hf
        (Eventually.of_forall (ae_base_angularKernel g))
  refine ⟨?_, hJ_le, hJ_eq_iff_ae, hJ_eq_iff_liou⟩
  filter_upwards [hf] with x hfx e f he hfe hef
  exact hasSum_fibre_deficit g hfx he hfe hef

end Geometry

end Grassmannian.Surfaces
