module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianEquidistribution.Paper.Definitions.Fourier.ModeDensity
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Boundary
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
import GrassmannianYangyang.Frozen.Paper.Abel
import GrassmannianYangyang.Frozen.Paper.Gap

/-!
# Provider for `GE-L2.7`: Lemma 2.7 · Radial Herglotz formula

Assembles the radial Herglotz identity and distributional Abel limit (`GE-S2-abel`,
`GrassmannianYangyang.abel`) with the uniform gap convergence of all angular
derivatives (`GE-S2-gap`, `GrassmannianYangyang.gap`), without importing or
wrapping `Paper.Section02.Lemma_2_7.*`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open GrassmannianEquidistribution Surface Real Bundle
open scoped ComplexConjugate RealInnerProductSpace
variable (g : GrassmannianYangyang.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "Θ" => AddCircle (2 * π)

/-- Provider for `GE-L2.7`: radial Herglotz formula, distributional Abel limit,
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
  fun hF ↦ ⟨GrassmannianYangyang.abel g o μ h F hF, GrassmannianYangyang.gap⟩

end GrassmannianYangyang.Provider
