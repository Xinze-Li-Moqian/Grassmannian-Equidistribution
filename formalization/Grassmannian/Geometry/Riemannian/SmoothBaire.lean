module

public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.ChartSectionTopology
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.FixedLocus
import Mathlib.Topology.Baire.Lemmas

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle
variable (g : SmoothMetric B M)
local notation "G" => SmoothMetric B M
local notation "IBs" => 𝓘(ℝ, B)

open TauCeti ContMDiffRiemannianMetric

omit [Fact (finrank ℝ B = 2)] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- Complete metrizability of the smooth metric space and simultaneous residual selection. -/
theorem smoothBaire
    (U : Set G) (hu : IsOpen U) (hn : U.Nonempty)
    (W : ℕ → Set G) (hw : ∀ n : ℕ, W n ∈ residual G) :
    IsCompletelyMetrizableSpace G ∧ BaireSpace G ∧ (U ∩ ⋂ n, W n).Nonempty := by
  let e := trivializationAt (symmetricBilinearMaps ℝ B ℝ)
    (fun x : M ↦ symmetricBilinearMaps ℝ (TangentSpace IBs x) ℝ)
  let chartDomain : M → Opens M := fun x ↦ ⟨(e x).baseSet, (e x).open_baseSet⟩
  have hsub : ∀ x : M, (chartDomain x : Set M) ⊆ (e x).baseSet := fun _ ↦ Subset.rfl
  have hcover : ∀ x : M, ∃ i : M, x ∈ chartDomain i := fun x ↦
    ⟨x, FiberBundle.mem_baseSet_trivializationAt _ _ x⟩
  have hcomplete : IsCompletelyMetrizableSpace G := by
    rw [chartCInftyTopology_eq_frameTopology e chartDomain hsub hcover]
    exact isCompletelyMetrizableSpace_frameTopology (IB := IBs) (n := ∞)
      e chartDomain hsub hcover
  let : IsCompletelyMetrizableSpace G := hcomplete
  have hW : (⋂ n, W n) ∈ residual G := countable_iInter_mem.mpr hw
  exact ⟨hcomplete, inferInstance, (dense_of_mem_residual hW).inter_open_nonempty U hu hn⟩

end Grassmannian.Surfaces
