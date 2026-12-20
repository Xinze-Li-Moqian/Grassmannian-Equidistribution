#!/bin/sh
# Run from formalization. No project module or build artifact is written.
set -eu
W=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
{
  echo 'import Grassmannian.Paper.Preliminaries.ExtendTests'
  echo 'import Grassmannian.Paper.Theorem_1_3.Alternative.GenericRigidity'
  cat "$W/MarkedBlocks.lean"
  cat <<'LEAN'

namespace Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "G" => SmoothMetric B M

/-- The exact smooth-test input used by the original registry. -/
def SmoothBaseInput (B M : Type*) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] : Prop :=
  ∀ᶠ h : SmoothMetric B M in residual (SmoothMetric B M), ∃ a : ℕ → MarkedOrbit h,
    ∀ f : M → ℝ, ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ f →
      Tendsto (fun n : ℕ ↦
        (∑ j ∈ Finset.range (n+1), ∫ t in (0:ℝ)..(a j).period,
          f (baseProjection h (geodesicFlow h t (a j).point))) /
          (∑ j ∈ Finset.range (n+1), (a j).period)) atTop
        (𝓝 (∫ x, f x ∂(areaProbability h : Measure M)))

theorem positiveSums_of_smoothBaseInput (hb : SmoothBaseInput B M) :
    ∀ᶠ g : G in residual G, SmoothPositiveOrbitSums g := by
  unfold SmoothBaseInput at hb
  filter_upwards [hb, genericMarkedApproximation (B := B) (M := M)] with g hg ha
  obtain ⟨γ, he⟩ := hg
  exact ha.smoothPositiveOrbitSums γ (extendTests g γ he)

theorem target13_via_positiveSums (hb : SmoothBaseInput B M) : Target13 B M :=
  target_of_smooth_positive_sums (positiveSums_of_smoothBaseInput hb)

#print axioms positiveSums_of_smoothBaseInput
#print axioms target13_via_positiveSums

end Grassmannian.Surfaces.Alternative
LEAN
} | lake env lean --stdin
