module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import GrassmannianYangyang.Provider.Paper.SmoothBaire

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle
variable (g : SmoothMetric B M)
local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ,B)

/-- GE-S3-baire. Complete metrizability and simultaneous residual choices. -/
theorem smoothBaire
    (U : Set G) (hu : IsOpen U) (hn : U.Nonempty)
    (W : ℕ → Set G) (hw : ∀ n : ℕ, W n ∈ residual G) :
    IsCompletelyMetrizableSpace G ∧ BaireSpace G ∧ (U ∩ ⋂ n, W n).Nonempty :=
  Provider.smoothBaire U hu hn W hw

end GrassmannianYangyang
