module

public import GrassmannianEquidistribution.MeasureTheory.Measure.WeightedProbability
public import GrassmannianEquidistribution.Paper.Equidistribution

/-!
# The probability in `eq:averages` and the test formulation in `eq:grassmannian`

The last index in a nonempty average is n. The traversal lengths need
not be uniformly bounded above and the measures need not be distinct.
-/

@[expose] public noncomputable section

open Filter MeasureTheory Finset
open scoped Topology

namespace GrassmannianEquidistribution

variable {Y Z : Type*} [MeasurableSpace Y] [MeasurableSpace Z] {ℓ : ℕ → ℝ}
  (h : ∀ j, 0 < ℓ j) (η : ℕ → ProbabilityMeasure Y)

/-- The length-weighted cumulative orbital probability. -/
def cumulative (n : ℕ) : ProbabilityMeasure Y :=
  weightedProbability (range (n+1)) ℓ (fun j _ ↦ (h j).le)
    (sum_pos (fun j _ ↦ h j) (nonempty_range_iff.mpr (Nat.succ_ne_zero n))) η

theorem map_cumulative (n : ℕ) {q : Y → Z} (hq : Measurable q) :
    (cumulative h η n).map q = cumulative h (fun j ↦ (η j).map q) n :=
  map_weightedProbability _ _ _ _ _ hq

theorem cumulative_invariant {f : Y → Y} (hf : Measurable f) (he : ∀ j, (η j).map f = η j)
    (n : ℕ) : (cumulative h η n).map f = cumulative h η n := by
  rw [map_cumulative h η n hf, funext he]

variable [TopologicalSpace Y] [CompactSpace Y] [BorelSpace Y]

theorem integral_cumulative (H : C(Y, ℝ)) (n : ℕ) :
    ∫ y, H y ∂(cumulative h η n : Measure Y) =
      (∑ j ∈ range (n + 1), ℓ j * ∫ y, H y ∂(η j : Measure Y)) /
        (∑ j ∈ range (n + 1), ℓ j) :=
  integral_weightedProbability _ _ _ _ _ H

theorem lengthEquidistributed_iff {m : ProbabilityMeasure Y} :
    LengthEquidistributed ℓ η m ↔ Tendsto (cumulative h η) atTop (𝓝 m) := by
  constructor
  · intro hη
    apply ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mpr
    intro F
    have he := hη.2 F.toContinuousMap
    simp_rw [← integral_cumulative h η F.toContinuousMap] at he
    exact he
  · refine fun hη ↦ ⟨h, fun H ↦ ?_⟩
    simp_rw [← integral_cumulative h η H]
    exact ((ProbabilityMeasure.continuous_integral_continuousMap H).tendsto m).comp hη

end GrassmannianEquidistribution
