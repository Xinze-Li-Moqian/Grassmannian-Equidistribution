module

public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Analysis.Fourier.Tests.ModeDensity
public import Grassmannian.Analysis.Fourier.Angles.Boundary
public import Grassmannian.MeasureTheory.Probability.Borel
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.SurfaceAbel
import Grassmannian.Analysis.Fourier.HerglotzGap

/-!
# Radial Herglotz formula

Assembles the radial Herglotz identity and distributional Abel limit (`GE-S2-abel`,
`Grassmannian.Surfaces.abel`) with the uniform gap convergence of all angular
derivatives (`GE-S2-gap`, `Grassmannian.Surfaces.gap`).
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Grassmannian Surface Real Bundle
open scoped ComplexConjugate RealInnerProductSpace
variable (g : Grassmannian.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "Θ" => AddCircle (2 * π)

/-- Proof of `GE-L2.7`: radial Herglotz formula, distributional Abel limit,
and uniform gap convergence of every angular derivative order. -/
theorem abelMeans
    (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) (F : D)
    : letI : R := ⟨g.toRiemannianMetric⟩
      let Series := fun (u F : D) ↦
        IsDistribution o F ∧ ∀ f : S → ℂ, SmoothTest o f →
          Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
            2 * ∑ k ∈ Finset.range n, (verticalModes g o u).2.1 ((k : ℤ) + 1) f) atTop (𝓝 (F f))
      let Abel := fun (μ : ProbabilityMeasure S) (F : D) ↦
        (∀ (ν : Measure Θ) [IsProbabilityMeasure ν] (r : ℝ), 0 < r → r < 1 → ∀ θ : Θ,
          (∫ φ, radialHerglotz r (θ - φ) ∂ν) = 1 + 2 *
            ∑' k : ℕ, ((r : ℂ) * angularVector θ) ^ (k + 1) * angularMoment ν (k + 1)) ∧
        ∀ f : S → ℂ, SmoothTest o f →
          Tendsto (fun r : ℝ ↦ functionPairing (liouville g)
            (fun z ↦ 1 + 2 * ∑' k : ℕ, (r : ℂ) ^ (k + 1) * g.modeDensity o μ (k + 1) z) f)
            (𝓝[<] 1) (𝓝 (F f))
      Series (pairing μ.toMeasure) F →
      Abel μ F ∧
      (∀ J K : Set Θ, IsOpen J → IsCompact K → K ⊆ J → ∀ n : ℕ,
        TendstoUniformlyOn (fun r : ℝ ↦ fun p : Θ × Θ ↦ angularHerglotzDerivative n r (p.1 - p.2))
          (fun p ↦ angularHerglotzDerivative n 1 (p.1 - p.2)) (𝓝[<] 1) (K ×ˢ Jᶜ)) :=
  fun hF ↦ ⟨Grassmannian.Surfaces.abel g o μ h F hF, Grassmannian.Surfaces.gap⟩

end Grassmannian.Surfaces
