module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianEquidistribution.Paper.Definitions.Fourier.ModeDensity
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Boundary
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
import GrassmannianYangyang.Frozen.Paper.LowModes
import GrassmannianYangyang.Frozen.Paper.Szego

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
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

/-- Positive-frequency reconstruction and the low modes of admissible measures. -/
theorem positiveModes
    : letI : R := ⟨g.toRiemannianMetric⟩
      let Low := fun u : D ↦
        (verticalModes g o u).1 ∧ IsRealDistribution o u ∧ WeakFirstIntegral o u ∧
          HasMode o u 0 (pairing (liouville g)) ∧ HasMode o u 1 (fun _ ↦ 0)
      let Series := fun (u F : D) ↦
        IsDistribution o F ∧ ∀ f : S → ℂ, SmoothTest o f →
          Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
            2 * ∑ k ∈ Finset.range n, (verticalModes g o u).2.1 ((k : ℤ)+1) f) atTop (𝓝 (F f))
      let Positive := fun u : D ↦
        ∃ F : D, Series u F ∧
          (∀ f : S → ℂ, SmoothTest o f → (F f + conj (F (fun z ↦ conj (f z)))) / 2 = u f) ∧
          WeakFirstIntegral o F ∧ HasMode o F 0 (pairing (liouville g)) ∧ HasMode o F 1 (fun _ ↦ 0)
      (∀ u : D, Low u → Positive u) ∧
      ∀ μ : ProbabilityMeasure S, μ ∈ admissible g → Low (pairing μ.toMeasure) := by
  intro Low Series Positive
  refine ⟨fun u hu ↦ ?_, fun μ hμ ↦ ?_⟩
  · exact GrassmannianYangyang.szego g o u hu
  · exact (GrassmannianYangyang.lowModes g o μ hμ).1

end GrassmannianYangyang.Provider
