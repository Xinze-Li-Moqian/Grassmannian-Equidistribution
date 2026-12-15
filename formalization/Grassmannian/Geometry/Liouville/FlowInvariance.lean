module

public import Grassmannian.Geometry.Liouville.LiouvilleCriterion
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
import Grassmannian.Geometry.Liouville.GeodesicLiouville

/-!
# Proof of `Grassmannian.Surfaces.liouvilleInvariance`

Proof of `Grassmannian.External.Liouville` from
`Grassmannian.Surfaces.Dynamics.liouvilleIntegral_comp_flow`.
-/

public noncomputable section

open Module
open scoped ContDiff Manifold

namespace Grassmannian.Surfaces

universe u v

/-- Proof of `Grassmannian.Surfaces.liouvilleInvariance`: Liouville invariance of the
unnormalized measure `dA_g dθ` under every time map of the unit-speed geodesic flow on a closed
connected Riemannian surface (orientation unused). -/
theorem liouvilleInvariance
    (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
    [MeasurableSpace M] [BorelSpace M] :
    Grassmannian.External.Liouville B M :=
  fun _ g t F ↦ Grassmannian.Surfaces.Dynamics.liouvilleIntegral_comp_flow g t F

end Grassmannian.Surfaces
