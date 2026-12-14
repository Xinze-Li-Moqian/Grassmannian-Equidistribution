module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianEquidistribution.Paper.Definitions.Fourier.ModeDensity
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Boundary
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
import GrassmannianYangyang.Provider.Paper.LowModes

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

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
local notation "Θ" => AddCircle (2 * π)

/-- GE-S2-low. Conditional relative-angle densities in the chosen kernel. -/
theorem lowModes
    (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let Low := fun u : D ↦
        (verticalModes g o u).1 ∧ IsRealDistribution o u ∧ WeakFirstIntegral o u ∧
          HasMode o u 0 (pairing (liouville g)) ∧ HasMode o u 1 (fun _ ↦ 0)
    Low (pairing μ.toMeasure) ∧ ∀ k : ℤ,
      HasMode o (pairing μ.toMeasure) k (functionPairing (liouville g) (g.modeDensity o μ k)) ∧
      (∀ z : S, ‖g.modeDensity o μ k z‖ ≤ 1) ∧
      (Odd k → HasMode o (pairing μ.toMeasure) k (fun _ ↦ 0)) :=
  Provider.lowModes g o μ h

end GrassmannianYangyang
