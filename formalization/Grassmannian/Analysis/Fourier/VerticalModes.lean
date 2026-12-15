module

public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Analysis.Fourier.Tests.Transport

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Grassmannian.Surface Bundle
variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ

/-- Scalar distribution predicate, distribution modes, smooth projections and singular support.
The two projections use opposite test characters for the bilinear pairing. -/
def verticalModes (u : D) :
    Prop × (ℤ → D) × (ℤ → (S → ℂ) → S → ℂ) × Set S :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x) := ⟨g.toRiemannianMetric⟩
  (IsDistribution o u, fun k f ↦ u (dualMode o k f),
    fun k ↦ dualMode o (-k), singularSupport o (liouville g) u)

end Grassmannian.Surfaces
