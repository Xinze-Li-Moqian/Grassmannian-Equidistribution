module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
public import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth
import GrassmannianYangyang.Frozen.Paper.ParallelLaw

/-!
# A flat torus admits a non-Liouville probability
-/

public noncomputable section

open MeasureTheory Module
open scoped ContDiff Manifold TauCeti.MetricCInfty
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti ContMDiffRiemannianMetric

/-- Opposite parallel directions give an admissible probability distinct from Liouville. -/
theorem torusCounterexample (g : SmoothMetric B M)
    (ho : Orientable (𝓘(ℝ, B)) M) (h : surfaceEuler B M = 0)
    (hk : ∀ x : M, g.scalarCurvature x = 0) :
    ∃ μ : ProbabilityMeasure (UnitSphere g), μ ∈ admissible g ∧ μ ≠ liouville g := by
  obtain ⟨_, _, _, μ, hμ, hne, _⟩ := parallelLaw g ho h hk
  exact ⟨μ, hμ, hne⟩

end GrassmannianYangyang.Provider
