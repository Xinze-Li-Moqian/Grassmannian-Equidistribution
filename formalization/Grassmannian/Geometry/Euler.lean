module

public import TauCeti.Geometry.Manifold.Morse.CWModel

@[expose] public noncomputable section

open Module
open scoped ContDiff Manifold

namespace Grassmannian.Surfaces

universe u v

/-- Integer Euler characteristic from a finite CW model of the compact manifold.
Uses `TauCeti.eulerChar`. -/
def surfaceEuler
    (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] : ℤ :=
  letI : TauCeti.FiniteCWType M := TauCeti.FiniteCWType.of_isManifold (I := 𝓘(ℝ, B)) M
  TauCeti.eulerChar M

end Grassmannian.Surfaces
