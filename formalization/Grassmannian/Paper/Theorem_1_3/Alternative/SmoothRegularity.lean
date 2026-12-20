module

public import Grassmannian.Analysis.Microlocal.FlowPushforward
public import Grassmannian.Analysis.Microlocal.WeakCharacteristic
public import Grassmannian.Paper.Theorem_1_3.Alternative.ChartRepresentative
public import Grassmannian.Paper.Theorem_1_3.Alternative.ConjugateCovectors
public import Grassmannian.Paper.Theorem_1_3.Alternative.FourierContinuation
public import Grassmannian.Paper.Theorem_1_3.Alternative.SmoothCone
public import Grassmannian.Paper.Theorem_1_3.Alternative.PositivePart
public import Grassmannian.Paper.Preliminaries.ConjugatePoints
import Grassmannian.Analysis.Distribution.Representative
import Mathlib.Analysis.InnerProductSpace.ProdL2

/-!
# Smoothness over the conjugate directions

The input on the cone below is proved separately for the strictly positive
Fourier part and for its affine completion. This suffices for the two uses
of regularity, including the support argument.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

open Grassmannian Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "m₀" => pairing (liouville g)
local notation "Θ" => AddCircle (2 * π)
local notation "K" => Set.ofPred (fun z : UnitSphere g ↦ g.conjugateDirection z)
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

open scoped Distributions RealInnerProductSpace

/-- A weak first integral whose wave front covectors have nonnegative vertical
component is smooth over each complete geodesic having conjugate points. -/
theorem smooth_of_cone (F : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ hd : IsDistribution o F, WeakFirstIntegral o F →
    (∀ (c : AngularFrame o ∞) {x ξ : E}, (x,ξ) ∈ (chartDist o F hd c).waveFrontSet →
      0 ≤ ⟪ξ, L (0,1)⟫) →
    ∃ f : S → ℂ, RepresentsOn o (liouville g) F f K := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : (liouville g).toMeasure.IsOpenPosMeasure := g.liouville_open_pos
  intro hd hX hcone
  obtain ⟨f,hf⟩ := Surface.exists_representative o (liouville g) F
  refine ⟨f,glue g o F f K hd ?_⟩
  intro z hz
  obtain ⟨c,hc,-⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  apply hf z
  apply regular_of_empty_fiber g o F z hd c (chartDist o F hd c) hc (chartDist_lawOn o F hd c)
  intro ξ hw
  have hne := (Distribution.mem_waveFrontSet_iff.mp hw).2.1
  have hchar := characteristic_of_weak o F hd hX c hw
  obtain ⟨t,d,ht,hneg⟩ := exists_negative_vertical g o z hz c ξ hc hne hchar
  have ht' := wave_transport o F hd hX c d t hc ht hw
  apply (not_le.mpr hneg)
  rw [← ContinuousLinearMap.adjoint_inner_left]
  rcases ht' with he|hη
  · exact le_of_eq ((congrArg (fun η : E ↦ ⟪η, L (0,1)⟫) he).trans (inner_zero_left _)).symm
  · exact hcone d hη

/-- The strictly positive part of a probability distribution. Its invariance
is a separate hypothesis, obtained from admissibility below. -/
theorem smooth_positive (μ : ProbabilityMeasure S) (u : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o u → WeakFirstIntegral o u →
    (∀ f : S → ℂ, SmoothTest o f →
      HasSum (fun n : ℕ ↦ pairing μ.toMeasure (dualMode o ((n : ℤ) + 1) f)) (u f)) →
    ∃ f : S → ℂ, RepresentsOn o (liouville g) u f K := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hd hX hs
  exact smooth_of_cone g o u hd hX fun c _ _ hw ↦
    smoothCone g o μ u hs c _ (chartDist_lawOn o u hd c) hw

/-- The support proof uses the completion with constant term one. -/
theorem smooth_completion (μ : ProbabilityMeasure S) (F : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o F → WeakFirstIntegral o F →
    (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ m₀ f +
        2 * ∑ k ∈ Finset.range n, (verticalModes g o (pairing μ.toMeasure)).2.1 ((k : ℤ) + 1) f)
        atTop (𝓝 (F f))) →
    ∃ f : S → ℂ, RepresentsOn o (liouville g) F f K := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hd hX hs
  exact smooth_of_cone g o F hd hX fun c _ _ hw ↦
    smoothCone_completion g o μ F hs c _ (chartDist_lawOn o F hd c) hw

/-- The equality is pointwise on the entire regular invariant set. -/
theorem invariant_on_conjugate (F : D) (f : S → ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    WeakFirstIntegral o F → RepresentsOn o (liouville g) F f K →
    ∀ z ∈ K, ∀ t, f (g.flow t z) = f z := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : (liouville g).toMeasure.IsOpenPosMeasure := g.liouville_open_pos
  intro hX hf z hz t
  have hK := (indexCriterion (B := B) (M := M)).2.2.1 g
  exact hf.orbit_constant hK.1 hX (liouville_map g) (fun s ↦ (hK.2 z s).mpr hz) t

end Grassmannian.Surfaces.Alternative
