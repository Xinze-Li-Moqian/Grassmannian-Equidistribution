module

public import Grassmannian.Analysis.Microlocal.PositiveWaveFront
public import Grassmannian.Paper.Theorem_1_3.Alternative.PositivePart
import Grassmannian.Geometry.Liouville.FlowInvariance
import Grassmannian.Paper.Preliminaries.PositiveModes
import Mathlib.Analysis.InnerProductSpace.ProdL2

/-!
# The nonnegative vertical cone for smooth metrics

Apply the angular estimates to the strict positive part and to the completion
with constant mode one. All wave front sets here are smooth wave front sets.
-/

@[expose] public noncomputable section

open scoped Distributions RealInnerProductSpace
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

local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- No negative vertical covector occurs in the wave front set of the positive sum. -/
theorem smoothCone (μ : ProbabilityMeasure S) (u : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f : S → ℂ, SmoothTest o f →
      HasSum (fun n : ℕ ↦ pairing μ.toMeasure (dualMode o ((n : ℤ) + 1) f)) (u f)) →
    ∀ (c : AngularFrame o ∞) (v : 𝓓'(c.smoothDomain L, ℂ)),
      (∀ φ : 𝓓(c.smoothDomain L, ℂ), v.complexPairing φ = u (c.source.indicator (φ ∘ c.chart L))) →
      ∀ {z ξ : E}, (z, ξ) ∈ v.waveFrontSet → 0 ≤ ⟪ξ, L (0, 1)⟫ := by
  let : R := ⟨g.toRiemannianMetric⟩
  intro hsum c v hlaw z ξ hw
  exact waveFront_nonnegative_of_positive_sum μ.toMeasure μ.toMeasure u u 0 1 hsum
    (fun _ _ ↦ by simp) c v hlaw hw

/-- The constant mode of the completion is the angular average of the Liouville
measure. It satisfies the same nonstationary phase estimate as the positive modes. -/
theorem smoothCone_completion (μ : ProbabilityMeasure S) (F : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ m₀ f +
        2 * ∑ k ∈ Finset.range n, (verticalModes g o (pairing μ.toMeasure)).2.1 ((k : ℤ) + 1) f)
        atTop (𝓝 (F f))) →
    ∀ (c : AngularFrame o ∞) (v : 𝓓'(c.smoothDomain L, ℂ)),
      (∀ φ : 𝓓(c.smoothDomain L, ℂ), v.complexPairing φ = F (c.source.indicator (φ ∘ c.chart L))) →
      ∀ {z ξ : E}, (z, ξ) ∈ v.waveFrontSet → 0 ≤ ⟪ξ, L (0, 1)⟫ := by
  let : R := ⟨g.toRiemannianMetric⟩
  intro hseries c v hlaw z ξ hw
  have hL := (positiveModes g o).2 (liouville g)
    (g.liouville_admissible_oriented (liouvilleInvariance B M) o)
  refine waveFront_nonnegative_of_positive_sum μ.toMeasure (liouville g) (strictPart g F) F 1 2
    (strictPart_hasSum g o μ F hseries) (fun f hf ↦ ?_) c v hlaw hw
  rw [hL.2.2.2.1 f hf]
  unfold strictPart
  ring

end Grassmannian.Surfaces
