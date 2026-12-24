module

public import Grassmannian.Geometry.Variational.SurfaceVolumeSpectrum

/-!
# External realization and Weyl law for surface widths

The external input supplies a min-max model of the mod-two sweepouts, together
with the realization theorem and the Weyl law for its widths.
-/

@[expose] public noncomputable section

open MeasureTheory Module
open scoped ContDiff Manifold

namespace Grassmannian.Surfaces

universe u v

/-- On each closed connected surface, the min-max widths have primitive geodesic
realizations (CM23, Theorem 1.2) and satisfy the surface Weyl law with a universal
positive constant (LMN18, Theorem 1.1). -/
theorem externalVolumeSpectrum :
    ∃ c : ℝ, 0 < c ∧ ∀ (B : Type u) (M : Type v)
      [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
      [Fact (finrank ℝ B = 2)] [TopologicalSpace M] [ChartedSpace B M]
      [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
      [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M],
      ∃ W : MinMaxWidthModel.{u, v, max u v} B M,
        WidthRealization W.width ∧ WidthWeylLaw W.width c := by
  sorry

end Grassmannian.Surfaces
