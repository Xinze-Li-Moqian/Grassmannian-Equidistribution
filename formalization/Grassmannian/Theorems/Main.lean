module
public import Grassmannian.Theorems.Reduction
import Grassmannian.Jacobi.ClosedNoConjugate
import Grassmannian.Rigidity.Density
import Grassmannian.Measures.GenericBase
import Grassmannian.Selection.Approximation
import Grassmannian.Geometry.EmptyInteriorOfNonnegativeEuler

/-! The four main results. The remaining inputs are listed in archive/lean/OBLIGATIONS.md. -/
@[expose] public section
open Grassmannian Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric
namespace Grassmannian
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

theorem theorem13 : Target13 B M :=
  (rigidity_iff_density Grassmannian.Surfaces.closedNoConjugate).mpr Grassmannian.Surfaces.denseRigidity

theorem theorem14 : Target14 B M := by
  by_cases he : Grassmannian.Surfaces.surfaceEuler B M < 0
  · by_cases hn : Nonempty (SmoothMetric B M)
    · obtain ⟨r⟩ := hn
      exact individual_of_approximation r (Grassmannian.Surfaces.nearbyOrbitApproximation he r)
    · exact Filter.Eventually.of_forall fun g ↦ (hn ⟨g.val⟩).elim
  · have hempty := Grassmannian.Surfaces.emptyInteriorOfNonnegativeEuler (not_lt.mp he)
    exact Filter.Eventually.of_forall fun g ↦ (by simpa [hempty] using g.property : False).elim

theorem theorem11 : Target11 B M :=
  assemble Grassmannian.Surfaces.closedNoConjugate Grassmannian.Surfaces.genericBase theorem13 theorem14

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
/-- The closing result prescribes the original unit vector, including its base point. -/
theorem corollary12 : Target12 B M := by
  let _ : SecondCountableTopology M := ChartedSpace.secondCountable_of_sigmaCompact B M
  let _ : MeasurableSpace M := borel M
  let _ : BorelSpace M := ⟨rfl⟩
  exact close_of_tangent (theorem11 (B := B) (M := M))
end Grassmannian
