module

public import Grassmannian.Geometry.GeodesicCurrents.EndpointCurrent
public import Grassmannian.Geometry.Liouville.UnnormalizedLiouville

@[expose] public noncomputable section

open MeasureTheory Module
open scoped ContDiff Manifold

namespace Grassmannian.Surfaces

universe u v

/-- The endpoint current of the unnormalized Liouville measure in the chosen disk
covering. The endpoint construction already includes both orientations. -/
def liouvilleCurrent
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p) :
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    Measure E → Prop :=
  (endpointCurrent g p hp).2.2 (unnormalizedLiouville g)

end Grassmannian.Surfaces
