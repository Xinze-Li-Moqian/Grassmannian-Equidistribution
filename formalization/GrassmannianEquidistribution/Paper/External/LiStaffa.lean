module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianEquidistribution.Paper.Section02.ClosedGeodesics.Proof
public import GrassmannianEquidistribution.Paper.Section02.SmoothTests.Proof
public import Mathlib.Topology.Baire.Lemmas

/-!
# The base equidistribution input to `thm:main`

Li and Staffa, *On the equidistribution of closed geodesics and geodesic nets*,
arXiv:2205.13694v3, Theorem 1.1, pp. 1–2. The original tests are smooth.
Each curve is written in periodic arclength coordinates on its parameter
circle. The passage to marked trajectories and continuous tests is internal.
-/

@[expose] public section

open Finset
open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [MeasurableSpace M] [BorelSpace M]

namespace External

variable (B M) in
def LiStaffa : Prop :=
  finrank ℝ B = 2 →
  ∀ᶠ g in residual (SmoothMetric B M),
    ∃ (c : ℕ → ℝ → M) (ℓ : ℕ → ℝ), (∀ j, g.IsClosedGeodesic (c j) (ℓ j)) ∧
      ∀ F : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯,
        Tendsto (fun n ↦ (∑ j ∈ range (n+1), ∫ t in (0 : ℝ)..ℓ j, F (c j t)) /
          (∑ j ∈ range (n+1), ℓ j)) atTop (𝓝 (⨍ x, F x ∂(g.area : Measure M)))

end External

open SmoothMetric

theorem generic_base_of_liStaffa [Nonempty M] (hB : finrank ℝ B = 2)
    (hl : External.LiStaffa B M) :
    ∀ᶠ g in residual (SmoothMetric B M),
      ∃ γ : ℕ → g.flow.PeriodicTrajectory,
        ProjectedEquidistributed γ g.base g.areaProbability := by
  filter_upwards [hl hB] with g hg
  obtain ⟨c, ℓ, hc, ht⟩ := hg
  choose γ hℓ he using fun j ↦ g.exists_trajectory_of_closed (hc j)
  refine ⟨γ, baseEquidistributed_of_smooth_tests 𝓘(ℝ, B) γ g.reverse
    g.base g.base_reverse g.areaProbability ?_⟩
  intro F
  simp_rw [he, hℓ, integral_areaProbability]
  exact ht F

end GrassmannianEquidistribution
