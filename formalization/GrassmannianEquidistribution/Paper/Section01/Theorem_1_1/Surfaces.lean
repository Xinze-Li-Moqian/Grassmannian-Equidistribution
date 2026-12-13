module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Liouville
public import GrassmannianEquidistribution.Paper.External.LiStaffa
public import GrassmannianEquidistribution.Paper.Section01.Theorem_1_1.Proof
public import GrassmannianEquidistribution.Paper.Section01.Corollary_1_2.Directions
import Mathlib.Topology.Metrizable.Urysohn

/-!
# `thm:main` on smooth Riemannian surfaces

These are reductions with explicit internal premises. The only literature
premise of the Section 6 deduction is the original smooth-test statement.
-/

@[expose] public section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

open SmoothMetric

local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

theorem surface_main_reduction (hl : External.LiStaffa B M) (hN : IsClosed N)
    (hu : ∀ᶠ g : ↥Nᶜ in residual (↥Nᶜ), g.val.admissible = {g.val.liouville})
    (ha : ∀ᶠ g : interior N in residual (interior N),
      ∃ γ : ℕ → g.val.flow.PeriodicTrajectory,
        Function.Injective (fun j ↦ g.val.base '' g.val.flow.orbit (γ j).point) ∧
        Tendsto (fun j ↦ symmetrizedOrbit g.val.reverse (γ j)) atTop (𝓝 g.val.liouville)) :
    ∀ᶠ g in residual (SmoothMetric B M), ∃ γ : ℕ → g.flow.PeriodicTrajectory,
      ProjectedEquidistributed γ g.line g.grassmannianProbability ∧
      Dense (⋃ j, g.line '' g.flow.orbit (γ j).point) :=
  main_of_base_rigidity_individual (Y := fun g : SmoothMetric B M ↦ g.Sphere)
    (Z := fun g : SmoothMetric B M ↦ g.Grassmannian) N hN
    (fun g ↦ g.flow) (fun g ↦ g.reverse) (fun g ↦ g.base) (fun g ↦ g.line)
    (fun g ↦ g.areaProbability) (fun g ↦ g.liouville)
    (fun g ↦ g.exists_flow_ne) (fun g ↦ g.reverse_involutive) (fun g ↦ g.flow_reverse)
    (fun g ↦ g.base_reverse) (fun g ↦ g.line_reverse) (fun g ↦ g.line_surjective)
    (fun g ↦ g.liouville_open_pos) (generic_base_of_liStaffa Fact.out hl) hu ha

/-- The test limit and density in the original arclength formulation. -/
theorem arclength_conclusion (g : SmoothMetric B M)
    (γ : ℕ → g.flow.PeriodicTrajectory)
    (h : ProjectedEquidistributed γ g.line g.grassmannianProbability) :
    ∃ (c : ℕ → ℝ → M) (ℓ : ℕ → ℝ) (hc : ∀ j, g.IsClosedGeodesic (c j) (ℓ j)),
      (∀ H : C(g.Grassmannian, ℝ), Tendsto (fun n ↦
        (∑ j ∈ Finset.range (n + 1), ∫ t in (0 : ℝ)..ℓ j, H (g.line ((hc j).lift t))) /
          (∑ j ∈ Finset.range (n + 1), ℓ j)) atTop
          (𝓝 (∫ z, H z ∂(g.grassmannianProbability : Measure g.Grassmannian)))) ∧
      Dense (⋃ j, range fun t ↦ g.line ((hc j).lift t)) := by
  refine ⟨fun j t ↦ g.base (g.flow t (γ j).point), fun j ↦ (γ j).period,
    fun j ↦ g.trajectory_isClosedGeodesic (γ j), ?_, ?_⟩
  · intro H
    simp_rw [lift_trajectory]
    exact h H
  · have := g.grassmannian_open_pos
    apply h.dense.mono
    intro z hz
    obtain ⟨j, y, hy, rfl⟩ := mem_iUnion.mp hz
    obtain ⟨t, rfl⟩ := g.flow.mem_orbit_iff.mp hy
    exact mem_iUnion.mpr ⟨j, t, congrArg g.line (g.lift_trajectory (γ j) t)⟩

theorem periodic_directions_of_grassmannian (g : SmoothMetric B M)
    (γ : ℕ → g.flow.PeriodicTrajectory)
    (h : ProjectedEquidistributed γ g.line g.grassmannianProbability) :
    Dense {z | ∃ T : ℝ, 0 < T ∧ g.flow T z = z} := by
  have := g.grassmannian_open_pos
  exact dense_periodic_of_dense_lines g.line_surjective g.line_eq_iff g.flow_reverse h.dense

end GrassmannianEquidistribution
