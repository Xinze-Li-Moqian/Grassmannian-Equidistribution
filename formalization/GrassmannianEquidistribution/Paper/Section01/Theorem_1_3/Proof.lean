module

public import GrassmannianEquidistribution.Paper.Section01.Theorem_1_3.Equidistribution
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_1.Proof
public import GrassmannianEquidistribution.Topology.ClosedGraph
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric
import Mathlib.MeasureTheory.Measure.Prokhorov

/-!
# `thm:rigidity` reduced to density and the radial-coordinate geometric inputs

Take G to be the open subspace of metrics with conjugate points. No
residual assertion in a finite-regularity topology is used.
-/

@[expose] public section

open Set MeasureTheory Filter TopologicalSpace

namespace GrassmannianEquidistribution

variable {G M Y Z : Type*} [TopologicalSpace G] [TopologicalSpace M] [TopologicalSpace Y]
  [MeasurableSpace M] [BorelSpace M] [MeasurableSpace Y] [BorelSpace Y]
  [CompactSpace Y] [T2Space Y] [MetrizableSpace Y] [SeparableSpace Y]
  [T2Space (ProbabilityMeasure M)]
  {φ : G → Flow ℝ Y} {R : C(Y, Y)} {π : C(Y, M)} {area : G → ProbabilityMeasure M}
  {m : G → ProbabilityMeasure Y}

theorem uniqueness_isGδ
    (hφ : ∀ t, Continuous fun p : G × Y ↦ φ p.1 t p.2) (ha : Continuous area)
    (hm : Continuous m) (had : ∀ g, IsAdmissible (φ g) R π (area g) (m g)) :
    IsGδ {g | admissibleProbabilities (φ g) R π (area g) = {m g}} :=
  isGδ_singleton_of_closed_graph
    (F := fun g ↦ admissibleProbabilities (φ g) R π (area g))
    (admissible_closed_graph hφ ha R π) hm had

theorem rigidity_of_dense_uniqueness [CompactSpace M]
    [TopologicalSpace Z] [MeasurableSpace Z] [BorelSpace Z] [CompactSpace Z]
    (hφ : ∀ t, Continuous fun p : G × Y ↦ φ p.1 t p.2) (ha : Continuous area)
    (hm : Continuous m) (had : ∀ g, IsAdmissible (φ g) R π (area g) (m g))
    (hd : Dense {g | admissibleProbabilities (φ g) R π (area g) = {m g}})
    (hi : Function.Involutive R) (hr : ∀ g t y, φ g t (R y) = R (φ g (-t) y))
    (hp : ∀ y, π (R y) = π y) (q : C(Y, Z)) (hq : ∀ y, q (R y) = q y) :
    ∀ᶠ g in residual G, admissibleProbabilities (φ g) R π (area g) = {m g} ∧
      ∀ γ : ℕ → (φ g).PeriodicTrajectory, ProjectedEquidistributed γ π (area g) →
        ProjectedEquidistributed γ q ((m g).map q) := by
  filter_upwards [residual_of_dense_Gδ (uniqueness_isGδ hφ ha hm had) hd] with g hg
  exact ⟨hg, projectedEquidistributed_of_unique_admissible hg hi (hr g) hp hq⟩

end GrassmannianEquidistribution
