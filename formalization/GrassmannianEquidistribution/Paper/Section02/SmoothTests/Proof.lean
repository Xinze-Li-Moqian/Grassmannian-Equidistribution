module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Cumulative
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Projected
public import Mathlib.Geometry.Manifold.SmoothApprox

/-!
# From smooth base tests to continuous ones

The same sequence works for all continuous tests. In particular no
intersection of uncountably many residual sets is taken in `thm:main`.
-/

@[expose] public section

open MeasureTheory Filter Finset
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ B H)
  {M : Type*} [TopologicalSpace M] [CompactSpace M] [T2Space M]
  [MeasurableSpace M] [BorelSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

omit [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M] in
theorem dist_integrals_probability_le (μ : ProbabilityMeasure M) (F G : C(M, ℝ))
    {ε : ℝ} (h : ∀ x, dist (F x) (G x) ≤ ε) :
    dist (∫ x, F x ∂(μ : Measure M)) (∫ x, G x ∂(μ : Measure M)) ≤ ε := by
  rw [dist_eq_norm, ← integral_sub
    (F.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    (G.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))]
  simp_rw [dist_eq_norm] at h
  simpa using norm_integral_le_of_norm_le_const
    (μ := (μ : Measure M)) (f := fun x ↦ F x - G x) (Eventually.of_forall h)

theorem probability_tendsto_of_smooth_tests {μ : ℕ → ProbabilityMeasure M}
    {m : ProbabilityMeasure M}
    (h : ∀ F : C^∞⟮I, M; 𝓘(ℝ), ℝ⟯,
      Tendsto (fun n ↦ ∫ x, F x ∂(μ n : Measure M)) atTop (𝓝 (∫ x, F x ∂(m : Measure M)))) :
    Tendsto μ atTop (𝓝 m) := by
  apply ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mpr
  intro F
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hp : 0 < ε / 3 := by positivity
  obtain ⟨G, hg, _⟩ := F.continuous.exists_contMDiff_approx I ⊤ continuous_const (fun _ ↦ hp)
  have he (ν : ProbabilityMeasure M) :=
    dist_integrals_probability_le ν (⟨G, G.property.continuous⟩ : C(M, ℝ)) F.toContinuousMap
      (fun x ↦ (hg x).le)
  filter_upwards [Metric.tendsto_nhds.mp (h G) (ε / 3) hp] with n hn
  apply lt_of_le_of_lt (dist_triangle4 _ (∫ x, G x ∂(μ n : Measure M))
    (∫ x, G x ∂(m : Measure M)) _)
  exact (add_lt_add_of_lt_of_le (add_lt_add_of_le_of_lt
    ((dist_comm _ _).trans_le (he (μ n))) hn) (he m)).trans_eq (by ring)

variable {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
  {φ : Flow ℝ Y}

theorem baseEquidistributed_of_smooth_tests
    (γ : ℕ → φ.PeriodicTrajectory) (R : C(Y, Y)) (π : C(Y, M))
    (hp : ∀ y, π (R y) = π y) (area : ProbabilityMeasure M)
    (h : ∀ F : C^∞⟮I, M; 𝓘(ℝ), ℝ⟯, Tendsto (fun n ↦
      (∑ j ∈ range (n + 1), ∫ t in (0 : ℝ)..(γ j).period, F (π (φ t (γ j).point))) /
        (∑ j ∈ range (n + 1), (γ j).period)) atTop (𝓝 (∫ x, F x ∂(area : Measure M)))) :
    ProjectedEquidistributed γ π area := by
  rw [projectedEquidistributed_iff γ R π hp, lengthEquidistributed_iff
    (fun j ↦ (γ j).period_pos)]
  apply probability_tendsto_of_smooth_tests I
  intro F
  let H : C(M, ℝ) := ⟨F, F.property.continuous⟩
  change Tendsto (fun n ↦ ∫ x, H x ∂(cumulative (fun j ↦ (γ j).period_pos)
    (fun j ↦ (symmetrizedOrbit R (γ j)).map π) n : Measure M)) _ _
  simp_rw [integral_cumulative, period_mul_integral_projection R _ π hp H]
  exact h F

end GrassmannianEquidistribution
