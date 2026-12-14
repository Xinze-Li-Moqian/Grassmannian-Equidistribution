module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.OrientationLift
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Covering
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Covering

/-!
# Total curvature and Euler characteristic under the orientation cover

The pullback metric has the same scalar curvature over each point, and the
curvature integral and Euler characteristic both acquire the covering degree.
The two identities apply to the whole cover, including a disconnected cover.
-/

public noncomputable section

open Bundle MeasureTheory TauCeti TauCeti.Manifold
open scoped ContDiff Manifold
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang.Library.GaussBonnet

open GrassmannianEquidistribution.OrientationLift

universe u

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type u} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [T2Space M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]

local notation "Mc" => OrientationCover 𝓘(ℝ, B) M

/-- Pulling back the metric to the orientation cover multiplies total curvature by its degree. -/
theorem integral_orientationCover (g : SmoothMetric B M) :
    (∫ x : Mc, (metric g).scalarCurvature x / 2 ∂(area (metric g) : Measure Mc)) =
      Nat.card ℤˣ • (∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M)) := by
  let : RiemannianBundle (TangentSpace 𝓘(ℝ, B) : M → Type _) := ⟨g.toRiemannianMetric⟩
  let := g.continuous_metric
  let : RiemannianBundle (TangentSpace 𝓘(ℝ, B) : Mc → Type _) :=
    ⟨(metric g).toRiemannianMetric⟩
  let := (metric g).continuous_metric
  have hcurv (x : Mc) : (metric g).scalarCurvature x =
      g.scalarCurvature (projection B M x) :=
    g.scalarCurvature_pullback_of_isInvertible OrientationCover.contMDiff_proj
      (invertible B M) x
  simp only [hcurv]
  exact (quotient B M).integral_comp_riemannianVolume (projection_isometry g).inner_mfderiv
    (g.continuous_scalarCurvature.div_const 2).aestronglyMeasurable

omit [MeasurableSpace M] [BorelSpace M] in
/-- The Euler characteristic of a surface's orientation cover is its degree times that of
the base. -/
theorem euler_orientationCover :
    surfaceEuler B Mc = (Nat.card ℤˣ : ℤ) * surfaceEuler B M := by
  let := FiniteCWType.of_isManifold (I := 𝓘(ℝ, B)) M
  let q := quotient B M
  exact eulerChar_eq_mul_of_isCoveringMap q.isCoveringMap q.finite_fiber q.natCard_fiber

end GrassmannianYangyang.Library.GaussBonnet
