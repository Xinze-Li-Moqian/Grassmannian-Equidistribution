module

public import GrassmannianEquidistribution.Paper.External.SymplecticReturn
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier

@[expose] public noncomputable section

open Module
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Contreras, *Annals of Mathematics* 172 (2010), §2, pp. 766–767. For every
smooth Riemannian metric on a closed surface (`finrank ℝ B = 2`) and every
marked periodic trajectory, there exists a regular transverse return germ whose
linearization at the origin preserves a nonzero alternating two-form. -/
theorem externalSymplecticReturn
    (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] :
    GrassmannianEquidistribution.External.SymplecticReturn B M := by sorry

end GrassmannianYangyang
