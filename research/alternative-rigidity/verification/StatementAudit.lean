import Grassmannian.Paper.Theorem_1_3.Alternative.Proof
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible

/-! Expand the existing target back into the manuscript's three pushforward
identities and its length-weighted integrals. This file is a downstream audit.
The original Prop and the new root are used verbatim. -/

open Grassmannian Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace RigidityCheck
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
theorem open_class (g : SmoothMetric B M) :
    ¬g.noConjugatePoints ↔ ∃ z : g.Sphere, g.conjugateDirection z := by
  rw [g.noConjugatePoints_iff, not_forall]
  simp only [not_not]

theorem firstClause (g : SmoothMetric B M) :
    g.admissible = {g.liouville} ↔
    ∀ μ : ProbabilityMeasure g.Sphere, (∀ t : ℝ, μ.map (g.flow t) = μ) →
      μ.map g.reverse = μ → μ.map g.base = g.areaProbability → μ = g.liouville := by
  constructor
  · intro h μ hf hr hb
    have hm : μ ∈ g.admissible := ⟨hf,hr,hb⟩
    rwa [h, mem_singleton_iff] at hm
  · intro h
    ext μ
    rw [mem_singleton_iff]
    constructor
    · intro ha
      exact h μ ha.flowInvariant ha.reversalInvariant ha.areaProjection
    · rintro rfl
      exact Surfaces.liouvilleMemAdmissible g

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] in
theorem projectedClause (g : SmoothMetric B M) (γ : ℕ → g.flow.PeriodicTrajectory) :
    ProjectedEquidistributed γ g.base g.areaProbability ↔
      Tendsto (fun n ↦ (cumulative (fun j ↦ (γ j).period_pos)
        (fun j ↦ symmetrizedOrbit g.reverse (γ j)) n).map g.base)
          atTop (𝓝 g.areaProbability) := by
  rw [projectedEquidistributed_iff γ g.reverse g.base g.base_reverse]
  simp_rw [map_cumulative _ _ _ g.base.continuous.measurable]
  exact lengthEquidistributed_iff _ _

theorem secondClause (g : SmoothMetric B M) (γ : ℕ → g.flow.PeriodicTrajectory) :
    Tendsto (cumulative (fun j ↦ (γ j).period_pos)
        (fun j ↦ symmetrizedOrbit g.reverse (γ j))) atTop (𝓝 g.liouville) ↔
      ∀ H : C(g.Sphere, ℝ), Tendsto (fun n : ℕ ↦
        (∑ j ∈ Finset.range (n+1), ((∫ t in (0:ℝ)..(γ j).period, H (g.flow t (γ j).point)) +
          ∫ t in (0:ℝ)..(γ j).period, H (g.reverse (g.flow t (γ j).point)))) /
        (2 * ∑ j ∈ Finset.range (n+1), (γ j).period))
        atTop (𝓝 (∫ z, H z ∂(g.liouville : Measure g.Sphere))) := by
  rw [← lengthEquidistributed_iff]
  unfold LengthEquidistributed
  simp only [(γ _).period_pos, implies_true, true_and, integral_symmetrizedOrbit]
  have aux (j : ℕ) (x : ℝ) : (γ j).period * (x / (2 * (γ j).period)) = x / 2 := by
    rw [← div_div]
    exact mul_div_cancel₀ _ (γ j).period_pos.ne'
  simp_rw [aux, ← Finset.sum_div, div_div]

/-- Explicit conclusion using the original open subtype and full quantifiers. -/
theorem expanded :
    ∀ᶠ g : {g : SmoothMetric B M // ¬ g.noConjugatePoints} in
      residual {g : SmoothMetric B M // ¬ g.noConjugatePoints},
    (∀ μ : ProbabilityMeasure g.val.Sphere, (∀ t : ℝ, μ.map (g.val.flow t) = μ) →
      μ.map g.val.reverse = μ → μ.map g.val.base = g.val.areaProbability → μ = g.val.liouville) ∧
    ∀ γ : ℕ → g.val.flow.PeriodicTrajectory,
      (Tendsto (fun n ↦ (cumulative (fun j ↦ (γ j).period_pos)
        (fun j ↦ symmetrizedOrbit g.val.reverse (γ j)) n).map g.val.base)
          atTop (𝓝 g.val.areaProbability)) →
      ∀ H : C(g.val.Sphere, ℝ), Tendsto (fun n : ℕ ↦
        (∑ j ∈ Finset.range (n+1), ((∫ t in (0:ℝ)..(γ j).period, H (g.val.flow t (γ j).point)) +
          ∫ t in (0:ℝ)..(γ j).period, H (g.val.reverse (g.val.flow t (γ j).point)))) /
        (2 * ∑ j ∈ Finset.range (n+1), (γ j).period))
        atTop (𝓝 (∫ z, H z ∂(g.val.liouville : Measure g.val.Sphere))) := by
  have h := theorem13_alternative (B := B) (M := M)
  unfold Target13 at h
  filter_upwards [h] with g hg
  exact ⟨(firstClause _).mp hg.1, fun γ hs =>
    (secondClause _ _).mp (hg.2 γ ((projectedClause _ _).mpr hs))⟩

end RigidityCheck
#print RigidityCheck.expanded
#print axioms RigidityCheck.open_class
#print axioms RigidityCheck.firstClause
#print axioms RigidityCheck.projectedClause
#print axioms RigidityCheck.secondClause
#print axioms RigidityCheck.expanded
