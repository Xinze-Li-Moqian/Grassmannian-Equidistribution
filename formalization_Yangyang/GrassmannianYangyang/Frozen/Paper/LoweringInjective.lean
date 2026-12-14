module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Provider.Paper.LoweringInjective

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti Real ContMDiffRiemannianMetric
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "S" => UnitSphere g
open GrassmannianEquidistribution.Surface

/-- GE-S6-inject. The positive degree lowering operator on the sphere. -/
theorem loweringInjective
    (h : surfaceEuler B M = 2) (o : TauCeti.Manifold.Orientation IB M (Fin 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (k : ℤ), 1 ≤ k → ∀ w : (S → ℂ) → ℂ, (verticalModes g o w).1 → HasMode o w k w →
      (∀ f : S → ℂ, SmoothTest o f → w (fun z ↦ (flowDerivative f z +
        Complex.I * horizontalDerivative o f z)/2) = 0) → ∀ f : S → ℂ, SmoothTest o f → w f = 0 :=
  Provider.loweringInjective g h o

end GrassmannianYangyang
