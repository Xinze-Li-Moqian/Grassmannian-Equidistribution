module

public import GrassmannianYangyang.Frozen.Geometry.NormalizeVector
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere

@[expose] public noncomputable section

open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Normalize a source unit vector in the destination metric at its footpoint. -/
def radialMap
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g h : SmoothMetric B M) (z : UnitSphere g) : UnitSphere h :=
  ⟨normalizeVector h z.val,
    (h.unit_iff (normalizeVector h z.val)).mpr (h.normalizeVector_unit z.val (g.unit_ne_zero z))⟩

end GrassmannianYangyang
