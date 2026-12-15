module

public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Jacobi.Fundamental
import Grassmannian.Geometry.Jacobi.CotangentTransport
import Grassmannian.Geometry.Surface.JointAction
import Grassmannian.Analysis.Fourier.AngularTests
import Grassmannian.Analysis.Fourier.Tests.Bump
import Grassmannian.Paper.Preliminaries.PositiveModes
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
import Grassmannian.Paper.Theorem_1_3.Lemma_4_1.FlowInvariance
import TauCeti.MeasureTheory.Measure.Support
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic

/-!
# Transported angular derivatives on smooth tests

We use real tests. The adjoint of a sum of transported fields with
variable coefficients is controlled by testing the product rule against
Liouville measure. This keeps the derivatives of the coefficients.
-/
@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open Grassmannian Surface Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Transport
open StrictPositive

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : Grassmannian.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "Θ" => AddCircle (2 * π)
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "ε" => ContinuousLinearEquiv.refl ℝ (B × ℝ)
local notation "φ" => geodesicFlow g
local notation "m" => (liouville g : Measure S)


abbrev Test (f : S → ℝ) : Prop :=
  let : R := ⟨g.toRiemannianMetric⟩
  SmoothTest o (fun z ↦ (f z : ℂ))

def Y (t : ℝ) (f : S → ℝ) (z : S) : ℝ :=
  let : R := ⟨g.toRiemannianMetric⟩
  (verticalDerivative o (fun w ↦ (f (φ (-t) w) : ℂ)) (φ t z)).re

section
omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [BorelSpace M] [MeasurableSpace M] [ConnectedSpace M]
variable {f a b : UnitSphere g → ℝ}

omit [CompactSpace M] [T2Space M] in
theorem Test.cont (hf : Test g o f) : Continuous f := by
  let : R := ⟨g.toRiemannianMetric⟩
  exact Complex.continuous_re.comp (SmoothTest.continuous hf)

omit [CompactSpace M] [T2Space M] in
theorem Test.prod (ha : Test g o a) (hb : Test g o b) :
    Test g o (fun z ↦ a z * b z) := by
  let : R := ⟨g.toRiemannianMetric⟩
  unfold Test
  simp only [Complex.ofReal_mul]
  exact SmoothTest.mul ha hb

omit [CompactSpace M] [T2Space M] in
theorem Test.minus (ha : Test g o a) (hb : Test g o b) :
    Test g o (fun z ↦ a z - b z) := by
  let : R := ⟨g.toRiemannianMetric⟩
  unfold Test
  simpa only [Complex.ofReal_sub, Complex.ofReal_add, Complex.ofReal_neg, sub_eq_add_neg, neg_one_mul] using
    SmoothTest.add ha ((smoothTest_const (-1)).mul hb)

omit [CompactSpace M] [T2Space M] in
theorem Test.plus (ha : Test g o a) (hb : Test g o b) :
    Test g o (fun z ↦ a z + b z) := by
  let : R := ⟨g.toRiemannianMetric⟩
  unfold Test
  simp only [Complex.ofReal_add]
  exact SmoothTest.add ha hb

theorem Y_cast (hf : Test g o f) (t : ℝ) (z : S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (Y g o t f z : ℂ) =
    verticalDerivative o (fun w ↦ (f (φ (-t) w) : ℂ)) (φ t z) := by
  let : R := ⟨g.toRiemannianMetric⟩
  have h := ((smoothTest_comp_flow o hf (-t)) (φ t z)).hasDerivAt_rotate
  exact (Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt 0
    (Complex.reCLM.hasFDerivAt.comp_hasDerivAt 0 h)).unique h

theorem Test.transported (hf : Test g o f) (t : ℝ) : Test g o (Y g o t f) := by
  let : R := ⟨g.toRiemannianMetric⟩
  unfold Test
  simp_rw [Y_cast g o hf t]
  exact smoothTest_comp_flow o (smoothTest_comp_flow o hf (-t)).vertical t

theorem Y_prod (ha : Test g o a) (hb : Test g o b) (t : ℝ) (z : S) :
    Y g o t (fun z ↦ a z * b z) z =
      Y g o t a z * b z + a z * Y g o t b z := by
  let : R := ⟨g.toRiemannianMetric⟩
  apply Complex.ofReal_injective
  rw [Complex.ofReal_add, Complex.ofReal_mul, Complex.ofReal_mul,
    Y_cast g o ha t, Y_cast g o hb t, Y_cast g o (ha.prod g o hb) t]
  simp only [Complex.ofReal_mul]
  have ha' : SmoothTest o (fun z ↦ (a (φ (-t) z) : ℂ)) := smoothTest_comp_flow o ha (-t)
  have hb' : SmoothTest o (fun z ↦ (b (φ (-t) z) : ℂ)) := smoothTest_comp_flow o hb (-t)
  rw [verticalDerivative_mul (U := Set.univ)
    (fun w _ ↦ ha' w) hb'
    (subset_univ _)]
  simp only [← (geodesicFlow g).map_add, neg_add_cancel, Flow.map_zero_apply]

end

variable {f a b : UnitSphere g → ℝ}

theorem Y_integral (hf : Test g o f) (t : ℝ) :
    (∫ z, Y g o t f z ∂m) = 0 := by
  let : R := ⟨g.toRiemannianMetric⟩
  let F : S → ℂ := fun z ↦ (f (φ (-t) z) : ℂ)
  have hF : SmoothTest o F := smoothTest_comp_flow o hf (-t)
  have hzero : dualMode o 0 (verticalDerivative o F) = fun _ ↦ 0 := by
    funext z
    have hder (t : ℝ) : HasDerivAt (fun r ↦ F (rotate o r z))
        (verticalDerivative o F (rotate o t z)) t := by
      have h := (hF (rotate o t z)).hasDerivAt_rotate
      have he : (0 : ℝ) = id t - t := by simp
      have h' := h.scomp_of_eq t ((hasDerivAt_id t).sub_const t) he
      rw [one_smul] at h'
      convert h' using 1
      funext r
      rw [Function.comp_apply, id_eq, ← turn_coe o (r - t) (rotate o t z),
        ← turn_coe o t z, ← turn_add, ← AddCircle.coe_add, sub_add_cancel, turn_coe o r z]
    have hcon : Continuous (fun t ↦ verticalDerivative o F (rotate o t z)) :=
      hF.vertical.continuous.comp ((continuous_rotate o).comp (continuous_id.prodMk continuous_const))
    have hT : Fact ((0 : ℝ) < 2 * π) := ⟨by positivity⟩
    rw [dualMode_zero, AddCircle.integral_haarAddCircle,
      ← AddCircle.integral_preimage (2 * π) 0, zero_add,
      ← intervalIntegral.integral_of_le hT.out.le]
    simp only [turn_coe]
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ ↦ hder t)
      (hcon.intervalIntegrable _ _)]
    simp only [← turn_coe, AddCircle.coe_period, AddCircle.coe_zero, sub_self, smul_zero]
  have hl := liouvilleMemAdmissible g
  have h₀ := ((positiveModes g o).2 _ hl).2.2.2.1
  change IsAdmissible g.flow g.reverse g.base g.areaProbability _ at hl
  have hi : (m).map (φ t) = m := congrArg ProbabilityMeasure.toMeasure (hl.flowInvariant t)
  apply Complex.ofReal_injective
  rw [Complex.ofReal_zero, ← integral_complex_ofReal]
  simp_rw [Y_cast g o hf t]
  change (∫ z, verticalDerivative o F (φ t z) ∂m) = 0
  rw [← integral_map ((φ).continuous_toFun t).measurable.aemeasurable
    hF.vertical.continuous.aestronglyMeasurable, hi]
  change pairing m (verticalDerivative o F) = 0
  rw [← h₀ _ hF.vertical, hzero]
  exact integral_zero _ _

/-- With arbitrary weights `a,b,c`, transpose the vector field identity by
integrating its product rule against its own defect. -/
theorem adjoint {c : S → ℝ} (ha : Test g o a) (hb : Test g o b) (hc : Test g o c)
    (s l r : ℝ)
    (h : ∀ F : S → ℝ, Test g o F → ∀ z,
      a z * Y g o s F z + b z * Y g o l F z + c z * Y g o r F z = 0) :
    ∀ z, Y g o s a z + Y g o l b z + Y g o r c z = 0 := by
  let F := fun z ↦ Y g o s a z + Y g o l b z + Y g o r c z
  have hF : Test g o F := Test.plus g o (Test.plus g o (ha.transported g o s)
    (hb.transported g o l)) (hc.transported g o r)
  have hF' := hF.cont g o
  have he : (fun z ↦ F z ^ 2) = fun z ↦ Y g o s (fun x ↦ a x * F x) z +
      Y g o l (fun x ↦ b x * F x) z + Y g o r (fun x ↦ c x * F x) z := by
    funext z
    rw [Y_prod g o ha hF, Y_prod g o hb hF, Y_prod g o hc hF, pow_two]
    calc
      _ = (Y g o s a z + Y g o l b z + Y g o r c z) * F z := rfl
      _ = _ := by linear_combination -h F hF z
  have hint {f : S → ℝ} (hf : Test g o f) (t : ℝ) : Integrable (Y g o t f) m :=
    ((hf.transported g o t).cont g o).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hA := ha.prod g o hF
  have hB := hb.prod g o hF
  have hC := hc.prod g o hF
  have hI : (∫ z, F z ^ 2 ∂m) = 0 := by
    rw [he, integral_add (f := fun z ↦ Y g o s (fun x ↦ a x * F x) z + Y g o l (fun x ↦ b x * F x) z) ((hint hA s).add (hint hB l) : Integrable
      (fun z ↦ Y g o s (fun x ↦ a x * F x) z + Y g o l (fun x ↦ b x * F x) z) m) (hint hC r),
      integral_add (hint hA s) (hint hB l), Y_integral g o hA, Y_integral g o hB,
      Y_integral g o hC, add_zero, add_zero]
  have hcont := hF'.pow 2
  have hzero := (integral_eq_zero_iff_of_nonneg (fun z ↦ sq_nonneg (F z))
    (hcont.integrable_of_hasCompactSupport (μ := m) (HasCompactSupport.of_compactSpace _))).mp hI
  let : (m).IsOpenPosMeasure := g.liouville_open_pos
  exact fun z ↦ sq_eq_zero_iff.mp (congrFun (Measure.eq_of_ae_eq hzero hcont continuous_const) z)
