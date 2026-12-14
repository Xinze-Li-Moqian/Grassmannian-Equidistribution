module

public import GrassmannianYangyang.Frozen.Geometry.AngularLaw
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Paper.UnnormalizedLiouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import Mathlib.Probability.Kernel.Basic
import GrassmannianYangyang.Frozen.Paper.SineSeries
import GrassmannianYangyang.Frozen.Paper.Disintegration
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent.AbsoluteSine
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Probability.Kernel.Disintegration.Unique
import Mathlib.Probability.Kernel.MeasurableIntegral

/-!
# Sharp fibre inequality and equality for angular energy (`GE-S4-max`)

Native provider for `GrassmannianYangyang.angularMaximum` following the five-step
Fourier fibre proof using `GE-S4-sine` and `GE-S2-disint`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology ComplexConjugate
open scoped GrassmannianEquidistribution.SmoothMetric RealInnerProductSpace

namespace GrassmannianYangyang.Provider

open Real Classical ProbabilityTheory

local instance instFactZeroLtTwoPi : Fact (0 < 2 * π) := ⟨by positivity⟩

private lemma smul_measure_bind {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (c : ENNReal) (μ : Measure X) (κ : Kernel X Y) :
    (c • μ).bind κ = c • (μ.bind κ) := by
  ext s hs
  rw [Measure.bind_apply hs (Kernel.aemeasurable κ), smul_apply,
    Measure.bind_apply hs (Kernel.aemeasurable κ), lintegral_smul_measure, smul_eq_mul]

private lemma sineSeries_angle (θ φ : AddCircle (2 * π)) :
    HasSum (fun n : ℕ ↦ (4 / π) *
        (AddCircle.fourier (-(2 * (n + 1) : ℕ) : ℤ) θ *
          conj (AddCircle.fourier (-(2 * (n + 1) : ℕ) : ℤ) φ)).re /
        (4 * (n + 1 : ℝ) ^ 2 - 1))
      (2 / π - |(GrassmannianEquidistribution.angularVector (θ - φ)).im|) := by
  obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective θ
  obtain ⟨s, rfl⟩ := QuotientAddGroup.mk_surjective φ
  have hsin := (GrassmannianYangyang.sineSeries).1 (t - s)
  have him : |(GrassmannianEquidistribution.angularVector
      ((t : AddCircle (2 * π)) - (s : AddCircle (2 * π)))).im| = |Real.sin (t - s)| := by
    rw [← QuotientAddGroup.mk_sub, GrassmannianEquidistribution.angularVector_coe,
      Complex.exp_ofReal_mul_I_im]
  rw [him]
  refine hsin.congr_fun fun n ↦ ?_
  congr 2
  rw [← AddCircle.fourier_neg, neg_neg, AddCircle.fourier_apply, AddCircle.fourier_apply,
    ← Circle.coe_mul, ← AddCircle.toCircle_add]
  have harg : (-(2 * (n + 1) : ℕ) : ℤ) • (t : AddCircle (2 * π)) +
      ((2 * (n + 1) : ℕ) : ℤ) • (s : AddCircle (2 * π)) =
      ((-(2 * ((n : ℝ) + 1) * (t - s)) : ℝ) : AddCircle (2 * π)) := by
    rw [← QuotientAddGroup.mk_zsmul, ← QuotientAddGroup.mk_zsmul, ← QuotientAddGroup.mk_add]
    congr 1
    simp only [zsmul_eq_mul]
    push_cast
    ring
  rw [harg]
  change (GrassmannianEquidistribution.angularVector
    ((-(2 * ((n : ℝ) + 1) * (t - s)) : ℝ) : AddCircle (2 * π))).re = _
  rw [GrassmannianEquidistribution.angularVector_coe, Complex.exp_ofReal_mul_I_re, Real.cos_neg]

private lemma fourier_norm_one (n : ℤ) (θ : AddCircle (2 * π)) :
    ‖AddCircle.fourier n θ‖ = 1 := by
  rw [AddCircle.fourier_apply]
  exact Circle.norm_coe _

private lemma hasSum_angle_deficit_inner (ρ : ProbabilityMeasure (AddCircle (2 * π)))
    (b : ℕ → ℝ) (hb_sum : Summable b)
    (hbound : ∀ (n : ℕ) (z : ℂ), ‖z‖ ≤ 1 → |(4 / π) * z.re / (4 * (n + 1 : ℝ) ^ 2 - 1)| ≤ b n)
    (θ : AddCircle (2 * π)) :
    HasSum (fun n : ℕ ↦ (4 / π) *
        (AddCircle.fourier (-(2 * (n + 1) : ℕ) : ℤ) θ *
          conj (GrassmannianEquidistribution.angularMoment (ρ : Measure _) (2 * (n + 1)))).re /
        (4 * (n + 1 : ℝ) ^ 2 - 1))
      (2 / π - ∫ φ, |(GrassmannianEquidistribution.angularVector (θ - φ)).im|
        ∂(ρ : Measure _)) := by
  have h1 := hasSum_integral_of_dominated_convergence (μ := (ρ : Measure _))
    (fun n _ ↦ b n)
    (fun n ↦ (by fun_prop : Continuous fun φ : AddCircle (2 * π) ↦ (4 / π) *
      (AddCircle.fourier (-(2 * (n + 1) : ℕ) : ℤ) θ *
        conj (AddCircle.fourier (-(2 * (n + 1) : ℕ) : ℤ) φ)).re /
      (4 * (n + 1 : ℝ) ^ 2 - 1)).aestronglyMeasurable)
    (fun n ↦ Eventually.of_forall fun φ ↦ by
      rw [Real.norm_eq_abs]
      exact hbound n _ (by rw [norm_mul, RCLike.norm_conj, fourier_norm_one, fourier_norm_one,
        mul_one]))
    (Eventually.of_forall fun _ ↦ hb_sum)
    (integrable_const _)
    (Eventually.of_forall fun φ ↦ sineSeries_angle θ φ)
  have hrhs : (∫ φ, (2 / π - |(GrassmannianEquidistribution.angularVector (θ - φ)).im|)
      ∂(ρ : Measure _)) =
      2 / π - ∫ φ, |(GrassmannianEquidistribution.angularVector (θ - φ)).im|
        ∂(ρ : Measure _) := by
    have hint_im : Integrable (fun φ : AddCircle (2 * π) ↦
        |(GrassmannianEquidistribution.angularVector (θ - φ)).im|) (ρ : Measure _) :=
      (by fun_prop : Continuous _).integrable_of_hasCompactSupport
        (HasCompactSupport.of_compactSpace _)
    rw [integral_sub (integrable_const _) hint_im, integral_const, probReal_univ, one_smul]
  rw [hrhs] at h1
  refine h1.congr_fun fun n ↦ ?_
  rw [integral_div, integral_const_mul]
  congr 2
  have hint : Integrable (fun φ : AddCircle (2 * π) ↦
      AddCircle.fourier (-(2 * (n + 1) : ℕ) : ℤ) θ *
        conj (AddCircle.fourier (-(2 * (n + 1) : ℕ) : ℤ) φ)) (ρ : Measure _) :=
    (by fun_prop : Continuous _).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have hcomm := Complex.reCLM.integral_comp_comm hint
  simp only [Complex.reCLM_apply] at hcomm
  rw [hcomm, integral_const_mul, integral_conj]
  rfl

private lemma hasSum_angle_deficit (ρ : ProbabilityMeasure (AddCircle (2 * π))) :
    HasSum (fun n : ℕ ↦ (4 / π) *
        ‖GrassmannianEquidistribution.angularMoment (ρ : Measure _) (2 * (n + 1))‖ ^ 2 /
        (4 * (n + 1 : ℝ) ^ 2 - 1))
      (2 / π - ∫ θ, ∫ φ, |(GrassmannianEquidistribution.angularVector (θ - φ)).im|
        ∂(ρ : Measure _) ∂(ρ : Measure _)) := by
  obtain ⟨_, b, hb_sum, hb_le⟩ := GrassmannianYangyang.sineSeries
  have hbound : ∀ (n : ℕ) (z : ℂ), ‖z‖ ≤ 1 →
      |(4 / π) * z.re / (4 * (n + 1 : ℝ) ^ 2 - 1)| ≤ b n := by
    intro n z hz
    have hden : (0 : ℝ) < 4 * (n + 1 : ℝ) ^ 2 - 1 := by
      have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      nlinarith
    have hre : |z.re| ≤ 1 := (Complex.abs_re_le_norm z).trans hz
    have h0 := hb_le n 0
    simp only [mul_zero, Real.cos_zero, mul_one] at h0
    rw [abs_div, abs_mul, abs_of_pos (show (0 : ℝ) < 4 / π by positivity), abs_of_pos hden]
    rw [abs_div, abs_of_pos (show (0 : ℝ) < 4 / π by positivity), abs_of_pos hden] at h0
    calc (4 / π) * |z.re| / (4 * (n + 1 : ℝ) ^ 2 - 1)
        ≤ (4 / π) * 1 / (4 * (n + 1 : ℝ) ^ 2 - 1) := by gcongr
      _ = (4 / π) / (4 * (n + 1 : ℝ) ^ 2 - 1) := by rw [mul_one]
      _ ≤ b n := h0
  have houter := hasSum_integral_of_dominated_convergence (μ := (ρ : Measure _))
    (fun n _ ↦ b n)
    (fun n ↦ (by fun_prop : Continuous fun θ : AddCircle (2 * π) ↦ (4 / π) *
      (AddCircle.fourier (-(2 * (n + 1) : ℕ) : ℤ) θ *
        conj (GrassmannianEquidistribution.angularMoment (ρ : Measure _) (2 * (n + 1)))).re /
      (4 * (n + 1 : ℝ) ^ 2 - 1)).aestronglyMeasurable)
    (fun n ↦ Eventually.of_forall fun θ ↦ by
      rw [Real.norm_eq_abs]
      exact hbound n _ (by
        rw [norm_mul, RCLike.norm_conj, fourier_norm_one, one_mul]
        exact GrassmannianEquidistribution.norm_angularMoment_le _ _))
    (Eventually.of_forall fun _ ↦ hb_sum)
    (integrable_const _)
    (Eventually.of_forall (hasSum_angle_deficit_inner ρ b hb_sum hbound))
  have hrhs2 : (∫ θ, (2 / π - ∫ φ, |(GrassmannianEquidistribution.angularVector (θ - φ)).im|
      ∂(ρ : Measure _)) ∂(ρ : Measure _)) =
      2 / π - ∫ θ, ∫ φ, |(GrassmannianEquidistribution.angularVector (θ - φ)).im|
        ∂(ρ : Measure _) ∂(ρ : Measure _) := by
    have hcont : Continuous (fun q : AddCircle (2 * π) × AddCircle (2 * π) ↦
        |(GrassmannianEquidistribution.angularVector (q.1 - q.2)).im|) :=
      (Complex.continuous_im.comp
        (GrassmannianEquidistribution.angularVector.continuous.comp
          (continuous_fst.sub continuous_snd))).abs
    have hmeas : StronglyMeasurable (fun θ : AddCircle (2 * π) ↦
        ∫ φ, |(GrassmannianEquidistribution.angularVector (θ - φ)).im| ∂(ρ : Measure _)) :=
      hcont.measurable.stronglyMeasurable.integral_prod_right'
    have hint2 : Integrable (fun θ : AddCircle (2 * π) ↦
        ∫ φ, |(GrassmannianEquidistribution.angularVector (θ - φ)).im| ∂(ρ : Measure _))
        (ρ : Measure _) := by
      refine Integrable.of_bound hmeas.aestronglyMeasurable 1 (Eventually.of_forall fun θ ↦ ?_)
      have hnb := norm_integral_le_of_norm_le_const (μ := (ρ : Measure _))
        (f := fun φ ↦ |(GrassmannianEquidistribution.angularVector (θ - φ)).im|) (C := 1)
        (Eventually.of_forall fun φ ↦ by
          rw [Real.norm_eq_abs, abs_abs]
          exact (Complex.abs_im_le_norm _).trans
            (GrassmannianEquidistribution.angularVector_norm _).le)
      simpa [probReal_univ] using hnb
    rw [integral_sub (integrable_const _) hint2, integral_const, probReal_univ, one_smul]
  rw [hrhs2] at houter
  refine houter.congr_fun fun n ↦ ?_
  rw [integral_div, integral_const_mul]
  congr 2
  have hint : Integrable (fun θ : AddCircle (2 * π) ↦
      AddCircle.fourier (-(2 * (n + 1) : ℕ) : ℤ) θ *
        conj (GrassmannianEquidistribution.angularMoment (ρ : Measure _) (2 * (n + 1))))
      (ρ : Measure _) :=
    (by fun_prop : Continuous _).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have hcomm := Complex.reCLM.integral_comp_comm hint
  simp only [Complex.reCLM_apply] at hcomm
  rw [hcomm, integral_mul_const]
  symm
  change (GrassmannianEquidistribution.angularMoment (ρ : Measure _) (2 * (n + 1)) *
    conj (GrassmannianEquidistribution.angularMoment (ρ : Measure _) (2 * (n + 1)))).re = _
  rw [Complex.mul_conj, Complex.ofReal_re, Complex.normSq_eq_norm_sq]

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
    √(1 - fibreDot g z w ^ 2) = GrassmannianEquidistribution.UnitTangent.absoluteSine z w := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨⟨bx, vx⟩, hvx⟩ := z
  obtain ⟨⟨by_, vy⟩, hvy⟩ := w
  change bx = by_ at h
  subst h
  unfold GrassmannianEquidistribution.UnitTangent.absoluteSine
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
  · have habs := GrassmannianEquidistribution.UnitTangent.measurable_absoluteSine
      (I := 𝓘(ℝ, B)) (M := M)
    have hfun : s.domRestrict
        (Function.uncurry fun z w : UnitSphere g ↦ √(1 - fibreDot g z w ^ 2)) =
        (Function.uncurry GrassmannianEquidistribution.UnitTangent.absoluteSine) ∘ Subtype.val := by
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
    exact ⟨GrassmannianEquidistribution.UnitTangent.framedDirection
      (I := 𝓘(ℝ, B)) ⟨x0, GrassmannianEquidistribution.UnitTangent.frameAtPoint x0⟩ 0⟩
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
        areaProbability, GrassmannianEquidistribution.SmoothMetric.areaProbability,
        FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero,
        ← Measure.coe_nnreal_smul, ENNReal.coe_inv hmass_ne])⟩
  obtain ⟨κ₀, hκ₀, hbind₀, _, hae₀⟩ := GrassmannianYangyang.disintegrationAdmissible g hμ_adm
  have hbind_scaled : (area g : Measure M).bind κ₀ = ν := by
    have harea : ((area g).mass : ENNReal) • (areaProbability g : Measure M) =
        (area g : Measure M) := by
      rw [areaProbability, GrassmannianEquidistribution.SmoothMetric.areaProbability,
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

/-! ### Step 2: Frame construction and fibrewise even-Fourier deficit identity -/

private def frameOfPairEquiv (g : SmoothMetric B M) {x : M} {e f : UnitSphere g}
    (he : baseProjection g e = x) (hf : baseProjection g f = x)
    (hef : fibreDot g e f = 0) :
    letI : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
    ℂ ≃ₗᵢ[ℝ] TangentSpace 𝓘(ℝ, B) x := by
  letI : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
  have he' : e.val.proj = x := he
  have hf' : f.val.proj = x := hf
  let v₀ : TangentSpace 𝓘(ℝ, B) x := he' ▸ e.val.snd
  let v₁ : TangentSpace 𝓘(ℝ, B) x := hf' ▸ f.val.snd
  have hv₀ : ‖v₀‖ = 1 := by
    obtain ⟨⟨bx, vx⟩, hvx⟩ := e
    change bx = x at he'
    subst bx
    exact hvx
  have hv₁ : ‖v₁‖ = 1 := by
    obtain ⟨⟨by_, vy⟩, hvy⟩ := f
    change by_ = x at hf'
    subst by_
    exact hvy
  have horth : ⟪v₀, v₁⟫ = 0 := by
    obtain ⟨⟨bx, vx⟩, hvx⟩ := e
    obtain ⟨⟨by_, vy⟩, hvy⟩ := f
    change bx = x at he'
    change by_ = x at hf'
    subst bx
    subst by_
    have h0 : g.inner x vx vy = 0 := by simpa [fibreDot] using hef
    exact h0
  have hon : Orthonormal ℝ ![v₀, v₁] := by
    rw [orthonormal_iff_ite]
    intro i j
    fin_cases i <;> fin_cases j <;>
      simp [hv₀, hv₁, horth, real_inner_comm]
  have hcard : Fintype.card (Fin 2) = finrank ℝ (TangentSpace 𝓘(ℝ, B) x) := by
    rw [Fintype.card_fin]
    exact (show finrank ℝ (TangentSpace 𝓘(ℝ, B) x) = 2 from (Fact.out : finrank ℝ B = 2)).symm
  let b : OrthonormalBasis (Fin 2) ℝ (TangentSpace 𝓘(ℝ, B) x) :=
    (basisOfOrthonormalOfCardEqFinrank hon hcard).toOrthonormalBasis
      (by rwa [coe_basisOfOrthonormalOfCardEqFinrank])
  exact Complex.isometryOfOrthonormal b

private abbrev frameOfPair (g : SmoothMetric B M) {x : M} {e f : UnitSphere g}
    (he : baseProjection g e = x) (hf : baseProjection g f = x)
    (hef : fibreDot g e f = 0) : fibreFrames g :=
  letI : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
  ⟨x, frameOfPairEquiv g he hf hef⟩

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private lemma frameOfPair_apply_one (g : SmoothMetric B M) {x : M} {e f : UnitSphere g}
    (he : baseProjection g e = x) (hf : baseProjection g f = x)
    (hef : fibreDot g e f = 0) :
    letI : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
    frameOfPairEquiv g he hf hef 1 = ((show e.val.proj = x from he) ▸ e.val.snd) := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
  unfold frameOfPairEquiv
  rw [Complex.isometryOfOrthonormal_apply]
  simp [Basis.coe_toOrthonormalBasis, coe_basisOfOrthonormalOfCardEqFinrank]

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private lemma frameOfPair_apply_I (g : SmoothMetric B M) {x : M} {e f : UnitSphere g}
    (he : baseProjection g e = x) (hf : baseProjection g f = x)
    (hef : fibreDot g e f = 0) :
    letI : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
    frameOfPairEquiv g he hf hef Complex.I = ((show f.val.proj = x from hf) ▸ f.val.snd) := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
  unfold frameOfPairEquiv
  rw [Complex.isometryOfOrthonormal_apply]
  simp [Basis.coe_toOrthonormalBasis, coe_basisOfOrthonormalOfCardEqFinrank]

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private lemma psi_framedDirection (g : SmoothMetric B M) {x : M} {e f : UnitSphere g}
    (he : baseProjection g e = x) (hf : baseProjection g f = x)
    (hef : fibreDot g e f = 0) (θ : AddCircle (2 * π)) :
    letI : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
    let z := GrassmannianEquidistribution.UnitTangent.framedDirection
      (I := 𝓘(ℝ, B)) (frameOfPair g he hf hef) θ
    ((fibreDot g z e : ℂ) - Complex.I * fibreDot g z f) = AddCircle.fourier (-1 : ℤ) θ := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
  obtain ⟨⟨be, ve⟩, hve⟩ := e
  obtain ⟨⟨bf, vf⟩, hvf⟩ := f
  change be = x at he
  change bf = x at hf
  subst be
  subst bf
  let e' : UnitSphere g := ⟨⟨x, ve⟩, hve⟩
  let f' : UnitSphere g := ⟨⟨x, vf⟩, hvf⟩
  have he' : baseProjection g e' = x := rfl
  have hf' : baseProjection g f' = x := rfl
  let pFr : fibreFrames g := frameOfPair g (x := x) he' hf' hef
  let z := GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) pFr θ
  have hze : fibreDot g z e' = (GrassmannianEquidistribution.angularVector θ).re := by
    dsimp only [fibreDot, z, pFr, GrassmannianEquidistribution.UnitTangent.framedDirection]
    rw [dite_eq_left (rfl : x = x)]
    have h1 : ve = frameOfPairEquiv g (x := x) he' hf' hef 1 :=
      (frameOfPair_apply_one g (x := x) he' hf' hef).symm
    change ⟪frameOfPairEquiv g (x := x) he' hf' hef
      (GrassmannianEquidistribution.angularVector θ), ve⟫ = _
    rw [h1, (frameOfPairEquiv g (x := x) he' hf' hef).inner_map_map]
    simp
  have hzf : fibreDot g z f' = (GrassmannianEquidistribution.angularVector θ).im := by
    dsimp only [fibreDot, z, pFr, GrassmannianEquidistribution.UnitTangent.framedDirection]
    rw [dite_eq_left (rfl : x = x)]
    have h1 : vf = frameOfPairEquiv g (x := x) he' hf' hef Complex.I :=
      (frameOfPair_apply_I g (x := x) he' hf' hef).symm
    change ⟪frameOfPairEquiv g (x := x) he' hf' hef
      (GrassmannianEquidistribution.angularVector θ), vf⟫ = _
    rw [h1, (frameOfPairEquiv g (x := x) he' hf' hef).inner_map_map]
    simp
  change ((fibreDot g z e' : ℂ) - Complex.I * fibreDot g z f') = _
  rw [hze, hzf, GrassmannianEquidistribution.fourier_radians, zpow_neg_one]
  have hinv : (GrassmannianEquidistribution.angularVector θ)⁻¹ =
      conj (GrassmannianEquidistribution.angularVector θ) := by
    change ((AddCircle.toCircle θ : ℂ)⁻¹) = _
    rw [← Circle.coe_inv, Circle.coe_inv_eq_conj]
    rfl
  rw [hinv]
  apply Complex.ext <;> simp

omit [FiniteDimensional ℝ B] [CompactSpace M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private lemma coeff_eq_angularMoment (g : SmoothMetric B M) {x : M} {e f : UnitSphere g}
    (he : baseProjection g e = x) (hf : baseProjection g f = x)
    (hef : fibreDot g e f = 0) (ρ : ProbabilityMeasure (AddCircle (2 * π))) (n : ℕ) :
    letI : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
    let pFr := frameOfPair g he hf hef
    let μ := (ρ : Measure (AddCircle (2 * π))).map
      (GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) pFr)
    (∫ z, ((fibreDot g z e : ℂ) - Complex.I * fibreDot g z f) ^ n ∂μ) =
      GrassmannianEquidistribution.angularMoment (ρ : Measure (AddCircle (2 * π))) (n : ℤ) := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
  dsimp only
  set pFr := frameOfPair g he hf hef
  have hm_psi : Measurable (fun z : UnitSphere g ↦
      ((fibreDot g z e : ℂ) - Complex.I * fibreDot g z f) ^ n) :=
    ((Complex.continuous_ofReal.measurable.comp (measurable_fibreDot_left g e)).sub
      (measurable_const.mul
        (Complex.continuous_ofReal.measurable.comp (measurable_fibreDot_left g f)))).pow_const n
  have hfd := (GrassmannianEquidistribution.UnitTangent.continuous_framedDirection_at
    (I := 𝓘(ℝ, B)) pFr).measurable
  rw [integral_map hfd.aemeasurable hm_psi.aestronglyMeasurable]
  refine integral_congr_ae (Eventually.of_forall fun θ ↦ ?_)
  dsimp only
  rw [psi_framedDirection g he hf hef θ, GrassmannianEquidistribution.fourier_radians,
    GrassmannianEquidistribution.fourier_radians, zpow_neg_one, ← zpow_natCast,
    ← zpow_neg_one, ← zpow_mul, neg_one_mul]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
private lemma energy_eq_angle_integral (g : SmoothMetric B M) (pFr : fibreFrames g)
    (ρ : ProbabilityMeasure (AddCircle (2 * π))) :
    letI : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
    let μ := (ρ : Measure (AddCircle (2 * π))).map
      (GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) pFr)
    (∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂μ ∂μ) =
      ∫ θ, ∫ φ, |(GrassmannianEquidistribution.angularVector (θ - φ)).im| ∂(ρ : Measure _)
        ∂(ρ : Measure _) := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
  dsimp only
  have hfd := (GrassmannianEquidistribution.UnitTangent.continuous_framedDirection_at
    (I := 𝓘(ℝ, B)) pFr).measurable
  have hm := measurable_sqrt_one_sub_fibreDot_sq g
  have : IsProbabilityMeasure ((ρ : Measure _).map
      (GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) pFr)) :=
    (Measure.isProbabilityMeasure_map_iff hfd.aemeasurable).mpr inferInstance
  rw [integral_map (f := fun z ↦ ∫ w, √(1 - fibreDot g z w ^ 2) ∂((ρ : Measure _).map
      (GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) pFr)))
    hfd.aemeasurable hm.stronglyMeasurable.integral_prod_right'.aestronglyMeasurable]
  refine integral_congr_ae (Eventually.of_forall fun θ ↦ ?_)
  dsimp only
  rw [integral_map (f := fun w ↦ √(1 - fibreDot g
      (GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) pFr θ) w ^ 2))
    hfd.aemeasurable (hm.comp (measurable_const.prodMk measurable_id)).aestronglyMeasurable]
  refine integral_congr_ae (Eventually.of_forall fun φ ↦ ?_)
  dsimp only
  rw [sqrt_one_sub_fibreDot_sq_eq_absoluteSine g
    (z := GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) pFr θ)
    (w := GrassmannianEquidistribution.UnitTangent.framedDirection (I := 𝓘(ℝ, B)) pFr φ) rfl]
  exact GrassmannianEquidistribution.UnitTangent.absoluteSine_frame pFr θ φ

omit [CompactSpace M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private lemma hasSum_fibre_deficit (g : SmoothMetric B M)
    {x : M} {μ : Measure (UnitSphere g)} [IsProbabilityMeasure μ]
    (hfx : ∀ᵐ z ∂μ, baseProjection g z = x)
    {e f : UnitSphere g} (he : baseProjection g e = x) (hf : baseProjection g f = x)
    (hef : fibreDot g e f = 0) :
    let coeff := fun n : ℕ ↦ ∫ z, ((fibreDot g z e : ℂ) - Complex.I * fibreDot g z f) ^ n ∂μ
    HasSum (fun n : ℕ ↦ (4 / π) * ‖coeff (2 * (n + 1))‖ ^ 2 / (4 * (n + 1 : ℝ) ^ 2 - 1))
      (2 / π - ∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂μ ∂μ) := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
  set pFr := frameOfPair g he hf hef
  have hfx' : ∀ᵐ z ∂μ, z.val.proj = pFr.proj := hfx
  obtain ⟨ρ, hρ⟩ := GrassmannianEquidistribution.UnitTangent.exists_angleMeasure
    (I := 𝓘(ℝ, B)) pFr μ hfx'
  rw [← hρ]
  have hsum := hasSum_angle_deficit ρ
  rw [← energy_eq_angle_integral g pFr ρ] at hsum
  refine hsum.congr_fun fun n ↦ ?_
  have hc := coeff_eq_angularMoment g he hf hef ρ (2 * (n + 1))
  dsimp only at hc ⊢
  rw [hc]
  norm_cast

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
  let pFr : fibreFrames g := ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩
  have hfx' : ∀ᵐ z ∂μ, z.val.proj = pFr.proj := hfx
  obtain ⟨ρ, hρ⟩ := GrassmannianEquidistribution.UnitTangent.exists_angleMeasure
    (I := 𝓘(ℝ, B)) pFr μ hfx'
  have hsum := hasSum_angle_deficit ρ
  rw [← energy_eq_angle_integral g pFr ρ, hρ] at hsum
  have hterm_nonneg : ∀ n : ℕ, 0 ≤ (4 / π) *
      ‖GrassmannianEquidistribution.angularMoment (ρ : Measure _) (2 * (n + 1))‖ ^ 2 /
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
        ‖GrassmannianEquidistribution.angularMoment (ρ : Measure _) (2 * (n + 1))‖ ^ 2 /
        (4 * (n + 1 : ℝ) ^ 2 - 1)) 0 := by
      have heq' : (∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂μ ∂μ) = 2 / π := heq
      rw [heq', sub_self] at hsum
      exact hsum
    have hR : (ρ : Measure (AddCircle (2 * π))).map (fun θ ↦ θ + (π : AddCircle (2 * π))) =
        (ρ : Measure _) :=
      GrassmannianEquidistribution.UnitTangent.angleMeasure_antipodal pFr ρ (by rwa [hρ])
    have hhaar : (ρ : Measure (AddCircle (2 * π))) = AddCircle.haarAddCircle := by
      apply GrassmannianEquidistribution.angularMeasure_eq_haar
      intro k hk
      rcases Int.even_or_odd k with ⟨m, rfl⟩ | hodd
      · obtain ⟨n, hn⟩ : ∃ n : ℕ, m = (n + 1 : ℤ) := ⟨(m - 1).toNat, by omega⟩
        have hteq : (4 / π) *
            ‖GrassmannianEquidistribution.angularMoment (ρ : Measure _) (2 * (n + 1))‖ ^ 2 /
            (4 * (n + 1 : ℝ) ^ 2 - 1) = 0 :=
          le_antisymm (le_hasSum hzero n (fun i _ ↦ hterm_nonneg i)) (hterm_nonneg n)
        have hden : (0 : ℝ) < 4 * (n + 1 : ℝ) ^ 2 - 1 := by
          have hnn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
          nlinarith
        have hpos : (0 : ℝ) < (4 / π) / (4 * (n + 1 : ℝ) ^ 2 - 1) := by positivity
        have hmul : ((4 / π) / (4 * (n + 1 : ℝ) ^ 2 - 1)) *
            ‖GrassmannianEquidistribution.angularMoment (ρ : Measure _) (2 * (n + 1))‖ ^ 2 = 0 := by
          linarith [show (4 / π) *
            ‖GrassmannianEquidistribution.angularMoment (ρ : Measure _) (2 * (n + 1))‖ ^ 2 /
            (4 * (n + 1 : ℝ) ^ 2 - 1) =
            ((4 / π) / (4 * (n + 1 : ℝ) ^ 2 - 1)) *
            ‖GrassmannianEquidistribution.angularMoment (ρ : Measure _) (2 * (n + 1))‖ ^ 2 by ring]
        have hmom := norm_eq_zero.mp
          (sq_eq_zero_iff.mp ((mul_eq_zero.mp hmul).resolve_left hpos.ne'))
        have hk_eq : m + m = (2 * (n + 1) : ℤ) := by omega
        simpa [hk_eq] using hmom
      · exact GrassmannianEquidistribution.angularMoment_of_antipodal _ hR hodd
    rw [← hρ, hhaar]
    rfl
  · have hρ_haar : (ρ : Measure (AddCircle (2 * π))) = AddCircle.haarAddCircle := by
      have hfd_emb := (GrassmannianEquidistribution.UnitTangent.continuous_framedDirection_at
        (I := 𝓘(ℝ, B)) pFr).measurableEmbedding
        (GrassmannianEquidistribution.UnitTangent.framedDirection_injective pFr)
      exact hfd_emb.map_injective (hρ.trans heq)
    have hsum0 : HasSum (fun _ : ℕ ↦ (0 : ℝ))
        (2 / π - ∫ z, ∫ w, √(1 - fibreDot g z w ^ 2) ∂μ ∂μ) := by
      refine hsum.congr_fun fun n ↦ ?_
      rw [hρ_haar, GrassmannianEquidistribution.angularMoment_haar _ (by omega)]
      simp
    exact (sub_eq_zero.mp (hasSum_zero.unique hsum0).symm).symm

/-! ### Step 5: Liouville kernel and identification -/

private def angularKernel (g : SmoothMetric B M) : Kernel M (UnitSphere g) :=
  ⟨fun x ↦ (angularLaw g x : Measure (UnitSphere g)),
    GrassmannianEquidistribution.measurable_conditional_law (angularLaw g)⟩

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
    rw [areaProbability, GrassmannianEquidistribution.SmoothMetric.areaProbability,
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
  have hproj := GrassmannianEquidistribution.UnitTangent.angularLaw_projection (I := 𝓘(ℝ, B)) x
  have hcompl : MeasurableSet ({x}ᶜ : Set M) := (measurableSet_singleton x).compl
  have hset : {z : UnitSphere g | ¬ baseProjection g z = x} =
      (baseProjection g) ⁻¹' ({x}ᶜ : Set M) := rfl
  rw [hset, ← Measure.map_apply (baseProjection g).continuous.measurable hcompl]
  change ((GrassmannianEquidistribution.UnitTangent.angularLaw (I := 𝓘(ℝ, B)) x).map
    (GrassmannianEquidistribution.UnitTangent.footpoint 𝓘(ℝ, B) M) : Measure M) {x}ᶜ = 0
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

end GrassmannianYangyang.Provider
