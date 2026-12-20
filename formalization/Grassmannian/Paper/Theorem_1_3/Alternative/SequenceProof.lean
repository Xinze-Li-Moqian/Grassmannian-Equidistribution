module

public import Grassmannian.Paper.Theorem_1_3.Alternative.GenericApproximation
public import Grassmannian.Paper.Theorem_1_3.Alternative.GenericRigidity
import Grassmannian.Paper.Preliminaries.ExtendTests
import Grassmannian.External.LiStaffa

/-!
# Theorem 1.3 from an equidistributed sequence on the base

The proof is factored at the literal smooth-test assertion of the base
equidistribution theorem. The last declaration instantiates this one
input from the existing project registry.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian

open Surfaces Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- Only the base sequence is required. The periodic approximation theorem
is proved for the original smooth topology on the whole space of metrics. -/
theorem theorem13_of_projected_sequence
    (h : ∀ᶠ g : SmoothMetric B M in residual (SmoothMetric B M),
      ∃ γ : ℕ → g.flow.PeriodicTrajectory,
        ProjectedEquidistributed γ g.base g.areaProbability) :
    Target13 B M :=
  target_of_base_and_approximation h genericPeriodicApproximation

/-- The one input in exactly the form registered for Li–Staffa. -/
theorem theorem13_of_liStaffa
    (hb : ∀ᶠ h : SmoothMetric B M in residual (SmoothMetric B M), ∃ a : ℕ → MarkedOrbit h,
      ∀ f : M → ℝ, ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ f →
        Tendsto (fun n : ℕ ↦
          (∑ j ∈ Finset.range (n+1), ∫ t in (0:ℝ)..(a j).period,
            f (baseProjection h (geodesicFlow h t (a j).point))) /
            (∑ j ∈ Finset.range (n+1), (a j).period)) atTop
          (𝓝 (∫ x, f x ∂(areaProbability h : Measure M)))) :
    Target13 B M := by
  apply theorem13_of_projected_sequence
  filter_upwards [hb] with h hh
  obtain ⟨γ,hγ⟩ := hh
  exact ⟨γ,extendTests h γ hγ⟩

/-- Same target as the original proof. The only registered external
declaration used is the base equidistribution theorem. -/
theorem theorem13_via_liStaffa : Target13 B M :=
  theorem13_of_liStaffa externalLiStaffa

end Grassmannian
