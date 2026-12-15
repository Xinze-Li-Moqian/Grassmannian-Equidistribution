module

public import GrassmannianPorted.Paper.External.MorseIndex
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Provider.Paper.MorseIndex

@[expose] public section

open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- The strict Dirichlet index theorem for geodesic segments on surfaces.
Paternain, Salo and Uhlmann, *Geometric Inverse Problems*, author edition
(2022), Definition 3.7.14 and Theorem 3.7.18, pp. 97 and 99–100. The strict
index counts conjugate times in the interior, excluding the right endpoint. -/
theorem morseIndex
    (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M] :
    GrassmannianEquidistribution.External.MorseIndex B M :=
  GrassmannianYangyang.Provider.morseIndex B M

end GrassmannianYangyang
