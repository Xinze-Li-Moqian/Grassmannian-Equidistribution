module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianEquidistribution.Paper.Definitions.Fourier.ModeDensity
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Boundary
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
import GrassmannianYangyang.Provider.Paper.Gap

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

/-- GE-S2-gap. All derivative orders away from the diagonal. -/
theorem gap
    : ∀ J K : Set Θ, IsOpen J → IsCompact K → K ⊆ J → ∀ n : ℕ,
        TendstoUniformlyOn (fun r : ℝ ↦ fun p : Θ × Θ ↦ angularHerglotzDerivative n r (p.1 - p.2))
          (fun p ↦ angularHerglotzDerivative n 1 (p.1 - p.2)) (𝓝[<] 1) (K ×ˢ Jᶜ) :=
  Provider.gap

end GrassmannianYangyang
