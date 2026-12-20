module
public import Optimization.Relative
import Optimization.TauBasis.Section
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.ChartSectionTopology

/-!
# Countable bases for the smooth metrics and every metric subspace
Use a finite covering by bundle frames. The three second-countability
modules are compiled directly from the pinned TauCeti sources.
-/
@[expose] public noncomputable section

open TopologicalSpace Bundle Set TauCeti Module ContMDiffRiemannianMetric
open scoped ContDiff Manifold TauCeti.MetricCInfty
namespace Grassmannian.Optimization
variable (B : Type*) [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  (M : Type*) [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [SecondCountableTopology M] [T2Space M]
local notation "I₀" => 𝓘(ℝ, B)

theorem metric_second_countable : SecondCountableTopology (SmoothMetric B M) := by
  let t := trivializationAt (symmetricBilinearMaps ℝ B ℝ)
    (fun x : M ↦ symmetricBilinearMaps ℝ (TangentSpace I₀ x) ℝ)
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ (t x).baseSet)
    (fun x ↦ (t x).open_baseSet) (fun x _ ↦ mem_iUnion.mpr
      ⟨x, FiberBundle.mem_baseSet_trivializationAt _ _ x⟩)
  let e := fun i : ↥s ↦ t i.val
  let U : ↥s → Opens M := fun i ↦ ⟨(e i).baseSet, (e i).open_baseSet⟩
  have hU : ∀ i, (U i : Set M) ⊆ (e i).baseSet := fun _ ↦ Subset.rfl
  have hc : ∀ x, ∃ i, x ∈ U i := by
    intro x
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact ⟨⟨i, hi⟩,hx⟩
  let _ := ContMDiffSection.frameTopology (I := I₀) (n := ∞) e U hU
  have _ : ∀ i, SigmaCompactSpace ↥(U i) := by
    intro i
    let _ : LocallyCompactSpace M := inferInstance
    let _ : LocallyCompactSpace ↥(U i) := (U i).isOpen.locallyCompactSpace
    exact sigmaCompactSpace_of_locallyCompact_secondCountable
  let _ := ContMDiffSection.secondCountableTopology_frameTopology_of_sigmaCompactDomains
    (I := I₀) (n := ∞) e U hU
  exact (isEmbedding_toSymmetricSection_chartCInfty e U hU hc).secondCountableTopology

end Grassmannian.Optimization

