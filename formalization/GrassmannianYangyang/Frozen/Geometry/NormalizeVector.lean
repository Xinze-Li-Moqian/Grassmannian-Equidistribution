module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric

@[expose] public noncomputable section

open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Divide a nonzero tangent vector by its norm in the destination metric,
at the same footpoint. The total extension sends a zero vector to itself. -/
abbrev normalizeVector
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (h : SmoothMetric B M) (z : TangentBundle 𝓘(ℝ, B) M) : TangentBundle 𝓘(ℝ, B) M :=
  h.normalizeVector z

end GrassmannianYangyang
