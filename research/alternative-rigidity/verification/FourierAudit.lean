module

import Grassmannian.Analysis.Fourier.OneSided
import Grassmannian.Analysis.Fourier.OneSidedTests
import Grassmannian.Paper.Preliminaries.PositiveModes
import Grassmannian.Paper.Theorem_1_3.Alternative.RotatedTests
import Grassmannian.Paper.Theorem_1_3.Alternative.Recovery
import Grassmannian.Paper.Theorem_1_3.Alternative.SmoothCone
import Mathlib.Analysis.InnerProductSpace.ProdL2

noncomputable section

open scoped RealInnerProductSpace Distributions

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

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

#print axioms oneSided_eq_zero_of_eventuallyEq
#print axioms dualMode_comp_turn_neg
#print axioms SmoothTest.comp_turn
#print axioms IsDistribution.hasSum_nonnegative_turn
#print axioms IsDistribution.zero_on_rotated
#print axioms positiveSeries_mode
#print axioms rotated_constant_of_nonnegative
#print axioms rotated_constant
#print axioms probability_eq_of_smooth_tests
#print axioms probability_of_constant
#print axioms positiveModes

theorem smoke (μ : ProbabilityMeasure S) (hμ : μ ∈ admissible g) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∃ F : D, IsDistribution o F ∧ WeakFirstIntegral o F ∧
      HasMode o F 0 m₀ ∧ HasMode o F 1 (fun _ ↦ 0) ∧
      (∀ k : ℤ, k < 0 → HasMode o F k (fun _ ↦ 0)) ∧
      (∀ c U, IsOpen U → RepresentsOn o (liouville g) F (fun _ ↦ c) U →
        ∀ t : Θ, RepresentsOn o (liouville g) F (fun _ ↦ c) (turn o t '' U)) ∧
      ∀ c, RepresentsOn o (liouville g) F (fun _ ↦ c) univ →
        c = 1 ∧ μ = liouville g := by
  let : R := ⟨g.toRiemannianMetric⟩
  obtain ⟨F, ⟨hF, hseries⟩, hreal, hflow, hzero, hone⟩ :=
    (positiveModes g o).1 (pairing μ.toMeasure) ((positiveModes g o).2 μ hμ)
  refine ⟨F, hF, hflow, hzero, hone, ?_, fun c U ↦ rotated_constant g o μ F c U hseries,
    fun c ↦ probability_of_constant g o μ F c hreal hzero⟩
  intro k hk f hf
  simp only [positiveSeries_mode g o μ F hseries hf k, hk.ne, not_lt_of_ge hk.le, ite_false]

#print axioms smoke
#print axioms strictPart_hasSum
#print axioms positivePart_smooth
#print axioms smoothTest_indicator_chart
#print axioms testNull_indicator_of_tendsto
#print axioms chartDist_lawOn
#print axioms chartDist_eq_of_lawOn
#print axioms dualMode_verticalDerivative
#print axioms verticalDerivative_indicator_chart
#print axioms AngularFrame.smoothTest_waveTest
#print axioms AngularFrame.dualMode_waveTest
#print axioms AngularFrame.bound_dualMode_waveTest
#print axioms AngularFrame.bound_dualMode_negative
#print axioms AngularFrame.bound_pairing_negative
#print axioms waveFront_nonnegative_of_decay
#print axioms waveFront_nonnegative_of_positive_sum
#print axioms smoothCone
#print axioms smoothCone_completion

local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

theorem cone_smoke (μ : ProbabilityMeasure S) (hμ : μ ∈ admissible g) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∃ (F : D) (hF : IsDistribution o F), WeakFirstIntegral o F ∧
      ∀ (c : AngularFrame o ∞) {z ξ : E},
        (z, ξ) ∈ (chartDist o F hF c).waveFrontSet → 0 ≤ ⟪ξ, L (0, 1)⟫ := by
  let : R := ⟨g.toRiemannianMetric⟩
  obtain ⟨F, ⟨hF, hseries⟩, _, hflow, _⟩ :=
    (positiveModes g o).1 (pairing μ.toMeasure) ((positiveModes g o).2 μ hμ)
  refine ⟨F, hF, hflow, ?_⟩
  intro c z ξ hw
  exact smoothCone_completion g o μ F hseries c _ (chartDist_lawOn o F hF c) hw

theorem strict_smoke (μ : ProbabilityMeasure S) (hμ : μ ∈ admissible g) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∃ (u : D) (hu : IsDistribution o u), WeakFirstIntegral o u ∧
      (∀ k : ℤ, k ≤ 1 → HasMode o u k (fun _ ↦ 0)) ∧
      ∀ (c : AngularFrame o ∞) {z ξ : E},
        (z, ξ) ∈ (chartDist o u hu c).waveFrontSet → 0 ≤ ⟪ξ, L (0, 1)⟫ := by
  let : R := ⟨g.toRiemannianMetric⟩
  obtain ⟨F, _, hu, hflow, hlow, hsum, _⟩ := positivePart_smooth g o μ hμ
  refine ⟨strictPart g F, hu, hflow, hlow, ?_⟩
  intro c z ξ hw
  exact smoothCone g o μ _ hsum c _ (chartDist_lawOn o _ hu c) hw

#print axioms cone_smoke
#print axioms strict_smoke

end Grassmannian.Surfaces
