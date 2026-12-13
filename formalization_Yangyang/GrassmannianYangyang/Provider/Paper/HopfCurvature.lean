module

public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Frozen.Paper.HopfAveragedIndex
import GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible
import Mathlib.Geometry.Manifold.ContMDiffMFDeriv
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.MeasureTheory.Integral.Average
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

public noncomputable section

open Bundle MeasureTheory Module Set
open scoped ContDiff Manifold GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

/-- The constant and linear coefficients of a nonnegative quadratic determine the sign
of its constant term and force the linear term to vanish when equality holds. -/
private theorem sign_and_eq_of_hopf_quadratic {A B C : ℝ} (hB : 0 ≤ B)
    (h : ∀ s : ℝ, 0 ≤ -C - 2 * s * B + s ^ 2 * A) :
    C ≤ 0 ∧ (C = 0 → B = 0) := by
  refine ⟨by simpa using h 0, fun hC ↦ ?_⟩
  by_contra hB0
  have hBpos := lt_of_le_of_ne hB (Ne.symm hB0)
  let s := B / (|A| + 1)
  have hden : 0 < |A| + 1 := by positivity
  have hs : 0 < s := div_pos hBpos hden
  have hproduct : s * (|A| + 1) = B := div_mul_cancel₀ B hden.ne'
  have hbound : s * A ≤ s * |A| := mul_le_mul_of_nonneg_left (le_abs_self A) hs.le
  have hnegative : s * A - 2 * B < 0 := by nlinarith only [hproduct, hbound, hs, hBpos]
  have hcontr := mul_neg_of_pos_of_neg hs hnegative
  have hnonneg := h s
  rw [hC] at hnonneg
  nlinarith only [hcontr, hnonneg]

/-- Specializing the averaged index to `1 + s * K` gives the sign of the curvature
integral and the vanishing of its square integral in the equality case. -/
private theorem integral_sign_and_eq_of_hopf_index
    {X : Type*} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X] [CompactSpace X]
    {μ : Measure X} [IsFiniteMeasure μ] {K D : X → ℝ} (hK : Continuous K) (hD : Continuous D)
    (h : ∀ s : ℝ, 0 ≤ ∫ z, (s * D z) ^ 2 - K z * (1 + s * K z) ^ 2 ∂μ) :
    (∫ z, K z ∂μ) ≤ 0 ∧ ((∫ z, K z ∂μ) = 0 → (∫ z, K z ^ 2 ∂μ) = 0) := by
  have hKI : Integrable K μ :=
    hK.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace K)
  have hK2 : Integrable (fun z ↦ K z ^ 2) μ :=
    (hK.pow _).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hdiff : Integrable (fun z ↦ D z ^ 2 - K z ^ 3) μ :=
    ((hD.pow _).sub (hK.pow _)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  refine sign_and_eq_of_hopf_quadratic (A := ∫ z, D z ^ 2 - K z ^ 3 ∂μ)
    (integral_nonneg (fun z ↦ sq_nonneg (K z))) (fun s ↦ ?_)
  have hexpand :
      (fun z ↦ (s * D z) ^ 2 - K z * (1 + s * K z) ^ 2) =
        fun z ↦ -K z - (2 * s) * K z ^ 2 + s ^ 2 * (D z ^ 2 - K z ^ 3) := by
    funext z
    ring
  have hs := h s
  have hadd := integral_add (hKI.neg.sub (hK2.const_mul (2 * s))) (hdiff.const_mul (s ^ 2))
  have hsub := integral_sub hKI.neg (hK2.const_mul (2 * s))
  simp only [Pi.neg_apply, Pi.sub_apply] at hadd hsub
  rw [hexpand, hadd, hsub, integral_neg, integral_const_mul, integral_const_mul] at hs
  exact hs

universe u v

/-- Evaluating the differential of a smooth real base test on a unit vector is continuous. -/
private theorem continuous_hopf_base_derivative
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) {f : M → ℝ} (hf : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ f) :
    Continuous (fun z : UnitSphere g ↦
      (mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f (baseProjection g z) z.val.snd : ℝ)) :=
  continuous_snd.comp ((tangentBundleModelSpaceHomeomorph 𝓘(ℝ)).continuous.comp
    ((hf.continuous_tangentMap (by simp)).comp continuous_subtypeVal))

/-- Taking the differential of the affine perturbation `1 + s * f` multiplies the
differential of the original test by `s`. -/
private theorem mfderiv_affine_hopf_test
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    {f : M → ℝ} {x : M} (hf : MDifferentiableAt 𝓘(ℝ, B) 𝓘(ℝ) f x)
    (v : TangentSpace 𝓘(ℝ, B) x) (s : ℝ) :
    let D : ℝ := mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f x v
    let perturbation : ℝ := mfderiv 𝓘(ℝ, B) 𝓘(ℝ) (fun y ↦ 1 + s * f y) x v
    perturbation = s * D := by
  have hAffine : HasFDerivAt (fun t : ℝ ↦ 1 + s * t) (s • ContinuousLinearMap.id ℝ ℝ) (f x) :=
    ((hasFDerivAt_id (f x)).const_mul s).const_add 1
  have hcomp := hAffine.hasMFDerivAt.comp x hf.hasMFDerivAt
  exact congrArg (fun d ↦ d v) hcomp.mfderiv

/-- A continuous base test integrates against Liouville probability as its average
against the unnormalized Riemannian area. -/
private theorem integral_liouville_base_eq_div_area
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) {f : M → ℝ} (hf : Continuous f) :
    (∫ z, f (baseProjection g z) ∂(liouville g : Measure (UnitSphere g))) =
      (∫ x, f x ∂(area g : Measure M)) / (area g : Measure M).real univ := by
  have ha : GrassmannianEquidistribution.IsAdmissible g.flow g.reverse
      (baseProjection g) (areaProbability g) (liouville g) := liouvilleMemAdmissible g
  calc
    _ = ∫ x, f x ∂(Measure.map (baseProjection g) (liouville g : Measure (UnitSphere g))) :=
      (integral_map (baseProjection g).continuous.measurable.aemeasurable
        hf.aestronglyMeasurable).symm
    _ = ∫ x, f x ∂(areaProbability g : Measure M) := by
      rw [← ProbabilityMeasure.toMeasure_map, ha.areaProjection]
    _ = _ := by
      rw [g.integral_areaProbability, average_eq, smul_eq_mul, div_eq_mul_inv, mul_comm]

/-- The averaged index inequality gives Hopf's total-curvature sign and equality case. -/
theorem hopfCurvature
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) :
    (∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M)) ≤ 0 ∧
      ((∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M)) = 0 →
        ∀ x : M, g.scalarCurvature x / 2 = 0) := by
  let K : M → ℝ := fun x ↦ g.scalarCurvature x / 2
  let D : UnitSphere g → ℝ := fun z ↦ mfderiv 𝓘(ℝ, B) 𝓘(ℝ) K (baseProjection g z) z.val.snd
  have hK : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ K := g.contMDiff_scalarCurvature.div_const 2
  have : CompactSpace (UnitSphere g) := g.sphere_compact
  have hIndex (s : ℝ) :
      0 ≤ ∫ z, (s * D z) ^ 2 - K (baseProjection g z) * (1 + s * K (baseProjection g z)) ^ 2
        ∂(liouville g : Measure (UnitSphere g)) := by
    let f : M → ℝ := fun x ↦ 1 + s * K x
    have hf : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ f := contMDiff_const.add (contMDiff_const.mul hK)
    have hderiv (z : UnitSphere g) :
        let df : ℝ := mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f (baseProjection g z) z.val.snd
        df = s * D z :=
      mfderiv_affine_hopf_test (hK.mdifferentiableAt (by simp)) z.val.snd s
    refine (hopfAveragedIndexNonnegative g hg f hf).trans_eq (integral_congr_ae ?_)
    exact Filter.Eventually.of_forall fun z ↦ by simp only [hderiv, f, K]
  have hKBase : Continuous (fun z : UnitSphere g ↦ K (baseProjection g z)) :=
    hK.continuous.comp (baseProjection g).continuous
  obtain ⟨hsign, hequality⟩ := integral_sign_and_eq_of_hopf_index hKBase
    (continuous_hopf_base_derivative g hK) hIndex
  have : Measure.IsOpenPosMeasure (area g : Measure M) := g.area_open_pos
  have : NeZero (area g : Measure M) :=
    ⟨fun h ↦ isOpen_univ.measure_ne_zero (area g : Measure M) univ_nonempty (by simp [h])⟩
  have harea : 0 < (area g : Measure M).real univ := measureReal_univ_pos
  have hmean := integral_liouville_base_eq_div_area g hK.continuous
  refine ⟨?_, fun hzero x ↦ ?_⟩
  · rw [hmean] at hsign
    simpa only [zero_mul] using (div_le_iff₀ harea).1 hsign
  have hmeanZero : (∫ z, K (baseProjection g z) ∂(liouville g : Measure (UnitSphere g))) = 0 :=
    hmean.trans (by rw [show (∫ x, K x ∂(area g : Measure M)) = 0 from hzero, zero_div])
  have hsq := hequality hmeanZero
  have hK2 : Continuous (fun x ↦ K x ^ 2) := hK.continuous.pow 2
  rw [integral_liouville_base_eq_div_area g hK2] at hsq
  have hsqArea : (∫ x, K x ^ 2 ∂(area g : Measure M)) = 0 :=
    (div_eq_zero_iff.mp hsq).resolve_right harea.ne'
  by_contra hx
  have hK2Int : Integrable (fun y ↦ K y ^ 2) (area g : Measure M) :=
    hK2.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hpos := integral_pos_of_integrable_nonneg_ne_zero hK2 hK2Int
    (fun y ↦ sq_nonneg (K y)) (pow_ne_zero 2 hx)
  exact hpos.ne' hsqArea

end GrassmannianYangyang.Provider
