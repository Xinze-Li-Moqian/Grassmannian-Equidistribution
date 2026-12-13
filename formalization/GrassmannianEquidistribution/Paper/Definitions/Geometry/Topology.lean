module

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.SmoothMetric
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.ChartSectionTopology
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.FixedLocus

/-!
# The Baire property of the smooth metric space in `thm:main`

Use all orders in chart coordinates and identify this topology with
the topology of smooth symmetric sections restricted to the positive cone.
-/

@[expose] public section

open TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IBs" => 𝓘(ℝ, B)

open ContMDiffRiemannianMetric

variable (B M) [CompactSpace M]

theorem smoothMetric_completelyMetrizable :
    IsCompletelyMetrizableSpace (SmoothMetric B M) := by
  let e := trivializationAt (symmetricBilinearMaps ℝ B ℝ)
    (fun x : M ↦ symmetricBilinearMaps ℝ (TangentSpace IBs x) ℝ)
  let U : M → Opens M := fun x ↦ ⟨(e x).baseSet, (e x).open_baseSet⟩
  have hU : ∀ x, (U x : Set M) ⊆ (e x).baseSet := fun _ ↦ Subset.rfl
  have hc : ∀ x, ∃ i, x ∈ U i := fun x ↦
    ⟨x, FiberBundle.mem_baseSet_trivializationAt _ _ x⟩
  change @IsCompletelyMetrizableSpace _ (chartCInftyTopology (I := IBs) (M := M))
  rw [chartCInftyTopology_eq_frameTopology e U hU hc]
  exact isCompletelyMetrizableSpace_frameTopology (IB := IBs) (n := ∞) e U hU hc

theorem smoothMetric_baire : BaireSpace (SmoothMetric B M) :=
  let _ := smoothMetric_completelyMetrizable B M
  inferInstance

end GrassmannianEquidistribution
