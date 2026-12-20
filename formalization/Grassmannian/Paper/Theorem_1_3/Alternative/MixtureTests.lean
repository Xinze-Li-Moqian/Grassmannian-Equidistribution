module

public import Grassmannian.Paper.Theorem_1_3.Alternative.MixtureDensity
import all Grassmannian.Paper.Preliminaries.ExtendTests
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.Topology.ContinuousMap.Compact

/-! # Normalization and passage from dense to continuous base tests

Liu–Liu, arXiv:2206.15152v3, Theorem 1.2 and Proposition 2.5(3)–(8),
gives an unnormalized limit with the contact volume factor 2π. Evaluating
at the constant function one determines the limiting total weight. All
further approximation is between probability measures on the base.
-/

@[expose] public noncomputable section

open Filter MeasureTheory Set Module Real
open scoped ContDiff Manifold Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]

section Approximation

variable (g : SmoothMetric B M) (N : ℕ → ℕ)
  (γ : ∀ n, Fin (N n + 1) → g.flow.PeriodicTrajectory)
  (w : ∀ n, Fin (N n + 1) → ℝ) (hw : ∀ n i, 0 < w n i)
  (hnd : ∀ n i, g.NondegenerateReturn (γ n i).point (γ n i).period)
  {A : Set C(M, ℝ)} (hA : Dense A)

include hw hnd hA

/-- Any uniformly dense set of tests suffices for the normalized averages.
The same nondegenerate marks and the same coefficients work for all tests. -/
theorem projectedRegularMixtures_of_dense
    (he : ∀ H ∈ A, Tendsto (fun n ↦
      (∑ i, w n i * ∫ t in (0 : ℝ)..(γ n i).period,
        H (g.base (g.flow t (γ n i).point))) / (∑ i, w n i * (γ n i).period))
      atTop (𝓝 (∫ x, H x ∂(g.areaProbability : Measure M)))) :
    ProjectedRegularMixtures g := by
  refine ⟨N, γ, w, hw, hnd, fun F ↦ ?_⟩
  let μ := fun n ↦ (orbitBlock g (γ n) (w n) (hw n)).map g.base
  let I := fun (m : ProbabilityMeasure M) (H : C(M, ℝ)) ↦ ∫ x, H x ∂m.toMeasure
  simp_rw [← orbitBlock_integral_base g (γ _) (w _) (hw _) F]
  change Tendsto (fun n ↦ I (μ n) F) atTop (𝓝 (I g.areaProbability F))
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have hδ : 0 < ε / 3 := by positivity
  obtain ⟨H, hH, hdist⟩ := Metric.mem_closure_iff.mp (hA F) _ hδ
  have hu : ∀ x : M, dist (F x) (H x) ≤ ε / 3 := fun x ↦
    (ContinuousMap.dist_apply_le_dist x).trans hdist.le
  have hv : ∀ x : M, dist (H x) (F x) ≤ ε / 3 := fun x ↦
    (dist_comm _ _).trans_le (hu x)
  have ht : Tendsto (fun n ↦ I (μ n) H) atTop (𝓝 (I g.areaProbability H)) :=
    (he H hH).congr fun n ↦ (orbitBlock_integral_base g (γ n) (w n) (hw n) H).symm
  filter_upwards [Metric.tendsto_nhds.mp ht _ hδ] with n hn
  have h₁ : dist (I (μ n) F) (I (μ n) H) ≤ ε / 3 := probIntegral_dist_le _ _ _ hu
  have h₂ : dist (I g.areaProbability H) (I g.areaProbability F) ≤ ε / 3 :=
    probIntegral_dist_le _ _ _ hv
  apply (dist_triangle4 _ (I (μ n) H) (I g.areaProbability H) _).trans_lt
  linarith

/-- The constant test is used before dividing by the total weighted length.
No a priori uniform mass bound is assumed. -/
theorem projectedRegularMixtures_of_unnormalized_dense (h1 : 1 ∈ A)
    (he : ∀ H ∈ A, Tendsto (fun n ↦
      ∑ i, w n i * ∫ t in (0 : ℝ)..(γ n i).period, H (g.base (g.flow t (γ n i).point)))
      atTop (𝓝 (2 * π * ∫ x, H x ∂(g.area : Measure M)))) :
    ProjectedRegularMixtures g := by
  have hmass : Tendsto (fun n ↦ ∑ i, w n i * (γ n i).period) atTop
      (𝓝 (2 * π * (g.area : Measure M).real univ)) := by
    simpa only [one_apply, intervalIntegral.integral_const, sub_zero, integral_const,
      smul_eq_mul, mul_one] using he 1 h1
  have ha : (g.area : Measure M).real univ ≠ 0 := by
    have := g.area_open_pos
    exact ENNReal.toReal_ne_zero.mpr
      ⟨isOpen_univ.measure_ne_zero (g.area : Measure M) univ_nonempty, measure_ne_top _ _⟩
  refine projectedRegularMixtures_of_dense g N γ w hw hnd hA (fun F hF ↦ ?_)
  have hπ : 2 * π ≠ 0 := by positivity
  have ht := (he F hF).div hmass (mul_ne_zero hπ ha)
  rw [mul_div_mul_left _ _ hπ] at ht
  rw [g.integral_areaProbability, average_eq, smul_eq_mul, ← div_eq_inv_mul]
  exact ht

end Approximation

/-- The Riemannian assertion of Liu–Liu, Theorem 1.2, at a single metric,
written in arclength and base area by their Proposition 2.5. -/
def SmoothPositiveOrbitSums (g : SmoothMetric B M) : Prop :=
  ∃ (N : ℕ → ℕ) (γ : ∀ n, Fin (N n + 1) → g.flow.PeriodicTrajectory)
      (w : ∀ n, Fin (N n + 1) → ℝ),
    (∀ n i, 0 < w n i) ∧
    (∀ n i, g.NondegenerateReturn (γ n i).point (γ n i).period) ∧
    ∀ f : M → ℝ, ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ f →
      Tendsto (fun n ↦ ∑ i, w n i * ∫ t in (0 : ℝ)..(γ n i).period,
        f (g.base (g.flow t (γ n i).point))) atTop (𝓝 (2 * π * ∫ x, f x ∂(g.area : Measure M)))

theorem SmoothPositiveOrbitSums.projectedRegularMixtures {g : SmoothMetric B M}
    (h : SmoothPositiveOrbitSums g) : ProjectedRegularMixtures g := by
  obtain ⟨N, γ, w, hw, hnd, he⟩ := h
  let A := {H : C(M, ℝ) | ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ H}
  have hA : Dense A := by
    intro F
    apply Metric.mem_closure_iff.mpr
    intro ε hε
    obtain ⟨u, hu, _⟩ := F.continuous.exists_contMDiff_approx 𝓘(ℝ,B) ⊤
      continuous_const (fun _ ↦ hε)
    refine ⟨⟨u, u.contMDiff.continuous⟩, u.contMDiff.of_le (by simp), ?_⟩
    rw [dist_comm]
    exact ContinuousMap.dist_lt_iff_of_nonempty.mpr hu
  exact projectedRegularMixtures_of_unnormalized_dense g N γ w hw hnd hA
    contMDiff_const (fun H hH ↦ he H hH)

theorem SmoothPositiveOrbitSums.exists_admissible [SecondCountableTopology M]
    {g : SmoothMetric B M} (h : SmoothPositiveOrbitSums g) :
    ∃ μ ∈ g.admissible, μ.toMeasure.support ⊆ closure (NondegenerateVectors g) :=
  h.projectedRegularMixtures.exists_admissible

end Grassmannian.Surfaces.Alternative
