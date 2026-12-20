module

public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.MeasureTheory.Probability.Borel
import all Grassmannian.Analysis.Fourier.Szego
import all Grassmannian.Analysis.Fourier.TransportModes
import Grassmannian.Analysis.Fourier.Expansion
import Grassmannian.Analysis.Fourier.Projection
import Grassmannian.Analysis.Fourier.Generator
import Grassmannian.Analysis.Fourier.AngularTests
import Grassmannian.Analysis.Fourier.Differentiation
import all Grassmannian.Analysis.Microlocal.SmoothVertical
import Grassmannian.Geometry.Liouville.FlowInvariance

/-!
# The transport defect of the positive Fourier projection

Only two boundary terms survive when the transport recurrence is summed
over strictly positive modes. Smooth modes zero and one represent these
terms by smooth functions. All pairings in this file are bilinear.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric ComplexConjugate RealInnerProductSpace

namespace Grassmannian.Surfaces.Split

open Grassmannian Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "m" => (liouville g : Measure S)
local notation "L₀" => pairing m

local notation "X" => flowDerivative
local notation "V" => verticalDerivative o
local notation "H" => horizontalDerivative o
local notation "η" => fun (s : ℤ) (f : S → ℂ) (z : S) ↦
    (X f z - s * Complex.I * H f z) / 2

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
    [BorelSpace M] [ConnectedSpace M] in
private theorem leibniz (a f : S → ℂ) (s : ℤ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    SmoothTest o a → SmoothTest o f →
    η s (fun z ↦ a z * f z) = fun z ↦ η s a z * f z + a z * η s f z := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro ha hf
  funext z
  have hx : X (fun z ↦ a z * f z) = fun z ↦ X a z * f z + a z * X f z := by
    funext y
    simpa only [Flow.map_zero_apply] using! ((ha y).hasDerivAt.mul (hf y).hasDerivAt).deriv
  have hv : V (fun z ↦ a z * f z) = fun z ↦ V a z * f z + a z * V f z := by
    funext y
    simpa only [rotate_zero] using! ((ha y).hasDerivAt_rotate.mul (hf y).hasDerivAt_rotate).deriv
  have hvx : V (X (fun z ↦ a z * f z)) z =
      V (X a) z * f z + X a z * V f z + (V a z * X f z + a z * V (X f) z) := by
    rw [hx]
    simpa only [rotate_zero] using!
      (((ha.flowDerivative z).hasDerivAt_rotate.mul (hf z).hasDerivAt_rotate).add
        ((ha z).hasDerivAt_rotate.mul (hf.flowDerivative z).hasDerivAt_rotate)).deriv
  have hxv : X (V (fun z ↦ a z * f z)) z =
      X (V a) z * f z + V a z * X f z + (X a z * V f z + a z * X (V f) z) := by
    rw [hv]
    simpa only [Flow.map_zero_apply] using!
      (((ha.vertical z).hasDerivAt.mul (hf z).hasDerivAt).add
        ((ha z).hasDerivAt.mul (hf.vertical z).hasDerivAt)).deriv
  dsimp only [horizontalDerivative]
  rw [hvx,hxv,hx]
  ring

private theorem mean_zero (s : ℤ) (f : S → ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    SmoothTest o f → L₀ (η s f) = 0 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hf
  have zeroX : WeakFirstIntegral o L₀ := by
    intro ψ hψ
    have ha := g.liouville_admissible_oriented (liouvilleInvariance B M) o
    change IsAdmissible _ _ _ _ (g.liouville : ProbabilityMeasure S) at ha
    exact integral_flowDerivative_zero
      (fun t ↦ congrArg ProbabilityMeasure.toMeasure (ha.flowInvariant t)) hψ
  have zeroV (ψ : S → ℂ) (hψ : SmoothTest o ψ) : L₀ (V ψ) = 0 := by
    have he : dualMode o 0 (V ψ) = fun _ ↦ 0 := by
      funext z
      simp only [dualMode_verticalDerivative hψ,Int.cast_zero,neg_zero,zero_mul]
    rw [← liouville_mode_zero g o _ hψ.vertical,he]
    simp [pairing]
  have hm : IsDistribution o L₀ := pairing_distribution _
  have hh := hf.flowDerivative.vertical.add ((smoothTest_const (-1)).mul hf.vertical.flowDerivative)
  have he : η s f = fun z ↦ (2 : ℂ)⁻¹ *
      (X f z + (-(s : ℂ) * Complex.I) * (V (X f) z + (-1 : ℂ) * X (V f) z)) := by
    funext z
    dsimp only [horizontalDerivative]
    ring
  rw [he,hm.2.1 _ _ (hf.flowDerivative.add ((smoothTest_const _).mul hh)),
    hm.1 _ _ hf.flowDerivative ((smoothTest_const _).mul hh),hm.2.1 _ _ hh,
    hm.1 _ _ hf.flowDerivative.vertical ((smoothTest_const _).mul hf.vertical.flowDerivative),
    hm.2.1 _ _ hf.vertical.flowDerivative,zeroX _ hf,zeroX _ hf.vertical,zeroV _ hf.flowDerivative]
  ring

private theorem transpose (a f : S → ℂ) (s : ℤ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    SmoothTest o a → SmoothTest o f →
    functionPairing m a (η s f) = -functionPairing m (η s a) f := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro ha hf
  have h := mean_zero g o s _ (ha.mul hf)
  have hm : IsDistribution o L₀ := pairing_distribution _
  rw [leibniz g o _ _ _ ha hf,hm.1 _ _ ((smoothTest_eta g o ha s).mul hf)
    (ha.mul (smoothTest_eta g o hf s))] at h
  exact eq_neg_of_add_eq_zero_right h

/-- Summation cancels all pairs except the two crossing indices zero and one. -/
private theorem sum_boundary (u : D) (f : S → ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o u → WeakFirstIntegral o u → SmoothTest o f →
    positivePart (o := o) u (X f) =
      u (dualMode o 1 (η (-1) f)) - u (dualMode o 0 (η 1 f)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hu hX hf
  have hp := smoothTest_eta g o hf 1
  have hn := smoothTest_eta g o hf (-1)
  let a (n : ℕ) := u (dualMode o (n+1) (η 1 f))
  let b (n : ℕ) := u (dualMode o (n+1) (η (-1) f))
  have hpa : Summable a := positive_summable (hasSum_dualMode hu hp)
  have hnb : Summable b := positive_summable (hasSum_dualMode hu hn)
  have hrec (k : ℤ) : u (dualMode o (k-1) (η 1 f)) + u (dualMode o (k+1) (η (-1) f)) = 0 :=
    (transportModes g o u hu).2.2.mp hX k f hf
  have he (n : ℕ) : b (n+1+1) = -a n := by
    have hr := hrec (n+2)
    rw [show (n : ℤ)+2-1 = n+1 by omega] at hr
    simpa [a,b,show (n : ℤ)+1+1=n+2 by omega] using eq_neg_of_add_eq_zero_right hr
  have he1 : b 1 = -u (dualMode o 0 (η 1 f)) := by
    simpa [b] using eq_neg_of_add_eq_zero_right (hrec 1)
  have he0 : b 0 = u (dualMode o 1 (η (-1) f)) := by simp [b]
  have hsplit : X f = fun z ↦ η 1 f z + η (-1) f z := by
    funext z
    dsimp only
    push_cast
    ring
  have heq (n : ℕ) : u (dualMode o (n+1) (X f)) = a n + b n := by
    have he' : dualMode o (n+1) (X f) = fun z ↦
        dualMode o (n+1) (η 1 f) z + dualMode o (n+1) (η (-1) f) z := by
      rw [hsplit]
      funext z
      simpa using dualMode_sub_const_mul hp hn (-1) (n+1) z
    rw [he',hu.1 _ _ (smooth_dualMode hp _) (smooth_dualMode hn _)]
  have htail : Summable (fun n : ℕ ↦ b (n+1)) := (summable_nat_add_iff 1).mpr hnb
  have ht : (∑' n, b n) = b 0 + (b 1 + ∑' n, -a n) := by
    rw [hnb.tsum_eq_zero_add,htail.tsum_eq_zero_add]
    simp only [he,zero_add]
  unfold positivePart
  simp_rw [heq]
  rw [hpa.tsum_add hnb,ht,he1,he0,tsum_neg]
  ring

/-- Decompose at mode one. In test convention the defect is
η₊a − η₋b where a and b represent the two low modes. -/
theorem smooth_defect (u : D) (a b : S → ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o u → WeakFirstIntegral o u → SmoothTest o a → SmoothTest o b →
    HasMode o u 0 (functionPairing m a) → HasMode o u 1 (functionPairing m b) →
    ∃ (w : D) (r : S → ℂ), IsDistribution o w ∧ SmoothTest o r ∧
      (∀ f, SmoothTest o f → w (X f) = functionPairing m r f) ∧
      (∀ k : ℤ, k < 0 → HasMode o w k (fun _ ↦ 0)) ∧
      (∀ k : ℤ, 0 < k → HasMode o (fun f ↦ u f - w f) k (fun _ ↦ 0)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hu hX ha hb h0 h1
  let w := positivePart (o := o) u
  let A := η 1 a
  let C := η (-1) b
  let r := fun z ↦ A z + (-1 : ℂ) * C z
  have hA := smoothTest_eta g o ha 1
  have hC := smoothTest_eta g o hb (-1)
  have hz : IsDistribution o (fun _ ↦ 0) := by simpa using hu.const_mul 0
  have hw : IsDistribution o w := by
    have hp := positive_distribution hz hu (fun hf k ↦ smooth_dualMode hf k)
      (fun hf ↦ positive_summable (hasSum_dualMode hu hf))
    have he : (fun f ↦ (2 : ℂ)⁻¹ * positiveCompletion (o := o) (fun _ ↦ 0) u f) = w := by
      funext f
      dsimp [w,positiveCompletion]
      ring
    rw [← he]
    exact hp.const_mul _
  have hm (k : ℤ) (f : S → ℂ) : 2 * w (dualMode o k f) =
      if 0 < k then 2 * u (dualMode o k f) else 0 := by
    have hh := positive_mode («m» := fun _ ↦ 0) (f := f) (k := k) hu (by simp)
    by_cases hk : k = 0
    · subst k
      simpa only [positiveCompletion,w,zero_add,lt_self_iff_false,ite_true,ite_false] using hh
    simpa only [positiveCompletion,w,zero_add,hk,ite_false] using hh
  refine ⟨w,r,hw,hA.add ((smoothTest_const _).mul hC),?_,?_,?_⟩
  · intro f hf
    have hpa := smoothTest_eta g o hf 1
    have hnb := smoothTest_eta g o hf (-1)
    have hr : functionPairing m r f = functionPairing m A f - functionPairing m C f := by
      have hL : IsDistribution o L₀ := pairing_distribution _
      have he : (fun z ↦ r z * f z) = fun z ↦ A z * f z + (-1 : ℂ) * (C z * f z) := by
        funext z
        simp only [r, add_mul, mul_assoc]
      change L₀ (fun z ↦ r z * f z) = _
      rw [he,hL.1 _ _ (hA.mul hf) ((smoothTest_const _).mul (hC.mul hf)),
        hL.2.1 _ _ (hC.mul hf),neg_one_mul,← sub_eq_add_neg]
      rfl
    change positivePart (o := o) u (X f) = _
    rw [sum_boundary g o u f hu hX hf,h1 _ hnb,h0 _ hpa,hr,
      transpose g o b f (-1) hb hf,transpose g o a f 1 ha hf]
    dsimp [A,C]
    ring
  · intro k hk f _
    have h := hm k f
    rw [ite_eq_right (not_lt_of_ge hk.le)] at h
    exact (mul_eq_zero.mp h).resolve_left (by norm_num)
  · intro k hk f _
    have h := hm k f
    rw [ite_eq_left hk] at h
    exact sub_eq_zero.mpr (mul_left_cancel₀ (by norm_num : (2 : ℂ) ≠ 0) h).symm

end Grassmannian.Surfaces.Split
