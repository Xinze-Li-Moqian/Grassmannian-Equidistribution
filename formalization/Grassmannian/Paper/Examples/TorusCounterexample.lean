module

public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.GaussBonnet.Euler
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
public import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth
import Grassmannian.Paper.Examples.ParallelLaw

/-!
# A flat torus admits a non-Liouville probability
-/

public noncomputable section

open MeasureTheory Module
open scoped ContDiff Manifold TauCeti.MetricCInfty
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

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

end Grassmannian.Surfaces
