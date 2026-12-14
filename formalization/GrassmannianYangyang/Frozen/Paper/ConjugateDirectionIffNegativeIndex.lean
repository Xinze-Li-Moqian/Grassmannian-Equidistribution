module

public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Provider.Paper.ConjugateDirectionIffNegativeIndex

@[expose] public noncomputable section

open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- A complete unit-speed geodesic has conjugate times exactly when some
smooth compactly supported normal variation has strictly negative index. -/
theorem conjugateDirection_iff_negativeIndex
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
    (g : SmoothMetric B M) (z : UnitSphere g) :
    HasConjugatePoints g (fun t : ℝ ↦ baseProjection g (geodesicFlow g t z)) ↔
      ∃ (b : ℝ → ℝ), ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ normalIndex g z b < 0 :=
  Provider.conjugateDirection_iff_negativeIndex g z

end GrassmannianYangyang
