module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Orbital
public import GrassmannianEquidistribution.Paper.Equidistribution

/-!
# Arclength tests in `eq:grassmannian`

Take q to be the base projection for base equidistribution, and the
map forgetting orientation for Grassmannian equidistribution.
-/

@[expose] public noncomputable section

open Filter MeasureTheory Finset
open scoped Topology

namespace GrassmannianEquidistribution

variable {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
  [MeasurableSpace Z] [BorelSpace Z] {φ : Flow ℝ Y}

def ProjectedEquidistributed (γ : ℕ → φ.PeriodicTrajectory) (q : C(Y, Z))
    (target : ProbabilityMeasure Z) : Prop :=
  ∀ H : C(Z, ℝ), Tendsto (fun n ↦
    (∑ j ∈ range (n + 1), ∫ t in (0 : ℝ)..(γ j).period, H (q (φ t (γ j).point))) /
      (∑ j ∈ range (n + 1), (γ j).period)) atTop (𝓝 (∫ z, H z ∂(target : Measure Z)))

theorem projectedEquidistributed_iff [CompactSpace Z] [MeasurableSpace Y] [BorelSpace Y]
    (γ : ℕ → φ.PeriodicTrajectory) (R : C(Y, Y)) (q : C(Y, Z))
    (hq : ∀ y, q (R y) = q y) (target : ProbabilityMeasure Z) :
    ProjectedEquidistributed γ q target ↔
      LengthEquidistributed (fun j ↦ (γ j).period)
        (fun j ↦ (symmetrizedOrbit R (γ j)).map q) target := by
  unfold LengthEquidistributed ProjectedEquidistributed
  simp only [period_mul_integral_projection R _ q hq, (γ _).period_pos, implies_true, true_and]

end GrassmannianEquidistribution
