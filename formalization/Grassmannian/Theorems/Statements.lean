module

public import Grassmannian.Foundations.Measures.Liouville
public import Grassmannian.Foundations.Measures.Cumulative
public import Grassmannian.Foundations.Measures.Projected
import Grassmannian.Equidistribution.Density
import Grassmannian.Uniqueness.WeakLimits
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Four statements from the introduction

The metric topology is the compact-open topology on derivatives of every order.
The model has dimension two and no boundary. Connectedness is required, with no
orientation chosen. A periodic trajectory records its full positive period.
The correspondence with closed unit-speed geodesics is proved in `Grassmannian.Measures.ClosedGeodesics`.

The normalized angular law over normalized area gives `g.liouville`. The measure
`symmetrizedOrbit` already divides by the period. Thus `cumulative` uses period
weights, counting indices from 0 through n, while the individual limit uses
`symmetrizedOrbit` directly. The comparison lemmas below keep each sequence fixed.
-/

@[expose] public section

open Filter MeasureTheory TopologicalSpace Module Set
open Grassmannian
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

variable (B M) in
/-- Theorem 1.1. The cumulative probabilities converge on the actual unit bundle. -/
def Target11 : Prop :=
  ∀ᶠ g in residual (SmoothMetric B M), ∃ γ : ℕ → g.flow.PeriodicTrajectory,
    Tendsto (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ symmetrizedOrbit g.reverse (γ j)))
      atTop (𝓝 g.liouville)

/-- Theorem 1.2. Equality in the fixed tangent bundle keeps both x and v unchanged. -/
def Target12 (B : Type*) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] (M : Type*) [TopologicalSpace M]
    [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [ConnectedSpace M] : Prop :=
  ∀ (g : SmoothMetric B M) (z : g.Sphere),
    ∃ (k : ℕ → SmoothMetric B M) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
      ∀ j, 0 < T j ∧ (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
        ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow (T j) u = u

variable (B M) in
/-- Theorem 1.3. Both conclusions hold on the same residual set in the
subspace of metrics admitting conjugate points on a complete geodesic. -/
def Target13 : Prop :=
  ∀ᶠ g : ↥Nᶜ in residual (↥Nᶜ), g.val.admissible = {g.val.liouville} ∧
    ∀ γ : ℕ → g.val.flow.PeriodicTrajectory,
      ProjectedEquidistributed γ g.val.base g.val.areaProbability →
      Tendsto (cumulative (fun j ↦ (γ j).period_pos)
        (fun j ↦ symmetrizedOrbit g.val.reverse (γ j))) atTop (𝓝 g.val.liouville)

variable (B M) in
/-- Theorem 1.4. Distinct images on M rule out repetitions and iterates. -/
def Target14 : Prop :=
  ∀ᶠ g : interior N in residual (interior N), ∃ γ : ℕ → g.val.flow.PeriodicTrajectory,
    Function.Injective (fun j ↦ g.val.base '' g.val.flow.orbit (γ j).point) ∧
    Tendsto (fun j ↦ symmetrizedOrbit g.val.reverse (γ j)) atTop (𝓝 g.val.liouville)

/-- Uniqueness upgrades every base-equidistributed sequence at that metric. -/
theorem target13_iff_uniqueness :
    Target13 B M ↔ ∀ᶠ g : ↥Nᶜ in residual (↥Nᶜ), g.val.admissible = {g.val.liouville} := by
  constructor
  · intro h
    exact h.mono fun _ hg ↦ hg.1
  · intro h
    filter_upwards [h] with g hg
    refine ⟨hg, fun γ hb ↦ ?_⟩
    exact cumulative_tendsto_of_unique_admissible hg g.val.reverse_involutive g.val.flow_reverse γ
      ((projectedEquidistributed_iff γ g.val.reverse g.val.base g.val.base_reverse _).mp hb)

/-- On reversal-invariant probabilities, testing on the space of pairs
`{z, R z}` detects weak convergence. The descended test depends only on the
original test and the quotient map, so it serves for the whole sequence. -/
theorem symmetric_tendsto_iff {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [MeasurableSpace Y] [BorelSpace Y] [CompactSpace Y]
    [MeasurableSpace Z] [BorelSpace Z] [CompactSpace Z] [T2Space Z]
    {R : C(Y, Y)} {q : C(Y, Z)} (hi : Function.Involutive R) (hs : Function.Surjective q)
    (he : ∀ u v, q u = q v ↔ v = u ∨ v = R u)
    {η : ℕ → ProbabilityMeasure Y} {m : ProbabilityMeasure Y}
    (hη : ∀ n, (η n).map R = η n) (hm : m.map R = m) :
    Tendsto η atTop (𝓝 m) ↔ Tendsto (fun n ↦ (η n).map q) atTop (𝓝 (m.map q)) := by
  refine ⟨fun h ↦ ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ h q.continuous, ?_⟩
  intro h
  apply ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mpr
  intro f
  let H : C(Y, ℝ) := ⟨fun z ↦ (f z + f (R z)) / 2,
    (f.continuous.add (f.continuous.comp R.continuous)).div_const 2⟩
  have hf : Function.FactorsThrough H q := by
    intro u v huv
    rcases (he u v).mp huv with rfl | rfl
    · rfl
    · change (f u + f (R u)) / 2 = (f (R u) + f (R (R u))) / 2
      rw [hi u, add_comm]
  have hq := q.continuous.isClosedMap.isQuotientMap q.continuous hs
  let F := hq.lift H hf
  have hF (z : Y) : F (q z) = (f z + f (R z)) / 2 :=
    DFunLike.congr_fun (hq.lift_comp H hf) z
  have hInt (μ : ProbabilityMeasure Y) (hμ : μ.map R = μ) :
      (∫ z, f z ∂(μ : Measure Y)) = ∫ y, F y ∂(μ.map q : Measure Z) := by
    rw [integral_map_probability]
    simp_rw [hF]
    have hR : (∫ z, f (R z) ∂(μ : Measure Y)) = ∫ z, f z ∂(μ : Measure Y) := by
      change (∫ z, f.toContinuousMap (R z) ∂(μ : Measure Y)) = _
      rw [← integral_map_probability, hμ]
      rfl
    have hiR : Integrable (fun z ↦ f (R z)) (μ : Measure Y) :=
      (f.continuous.comp R.continuous).integrable_of_hasCompactSupport
        (HasCompactSupport.of_compactSpace _)
    rw [integral_div, integral_add
      (f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)) hiR,
      hR, add_self_div_two]
  simp_rw [hInt m hm, fun n ↦ hInt (η n) (hη n)]
  exact ((ProbabilityMeasure.continuous_integral_continuousMap F).tendsto _).comp h

/-- For any reversal-invariant projection, the arclength tests are precisely
weak convergence of the projected cumulative probabilities. -/
theorem projected_iff_map_cumulative {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [MeasurableSpace Y] [BorelSpace Y] [MeasurableSpace Z] [BorelSpace Z] [CompactSpace Z]
    {φ : Flow ℝ Y} (γ : ℕ → φ.PeriodicTrajectory) (R : C(Y, Y)) (q : C(Y, Z))
    (hq : ∀ z, q (R z) = q z) (m : ProbabilityMeasure Z) :
    ProjectedEquidistributed γ q m ↔ Tendsto (fun n ↦
      (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ symmetrizedOrbit R (γ j)) n).map q)
      atTop (𝓝 m) := by
  rw [projectedEquidistributed_iff γ R q hq, lengthEquidistributed_iff
    (fun j ↦ (γ j).period_pos)]
  simp_rw [map_cumulative _ _ _ q.continuous.measurable]

/-- The normalized limit on tangent lines is equivalent to the symmetrized
unit tangent limit for the same geodesics in the same order. -/
theorem tangent_iff_projected (g : SmoothMetric B M) (γ : ℕ → g.flow.PeriodicTrajectory) :
    Tendsto (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ symmetrizedOrbit g.reverse (γ j)))
      atTop (𝓝 g.liouville) ↔ ProjectedEquidistributed γ g.line g.grassmannianProbability := by
  rw [projected_iff_map_cumulative γ g.reverse g.line g.line_reverse]
  exact symmetric_tendsto_iff g.reverse_involutive g.line_surjective g.line_eq_iff
    (cumulative_invariant _ _ g.reverse.continuous.measurable
      (fun j ↦ symmetrizedOrbit_reversal g.reverse (γ j) g.reverse_involutive)) g.liouville_reverse

theorem target11_iff_projected :
    Target11 B M ↔ ∀ᶠ g in residual (SmoothMetric B M), ∃ γ : ℕ → g.flow.PeriodicTrajectory,
      ProjectedEquidistributed γ g.line g.grassmannianProbability := by
  unfold Target11
  simp_rw [tangent_iff_projected]

/-- Comparison with the earlier conclusion including density of tangent lines. -/
theorem target11_iff_lines_dense :
    Target11 B M ↔ ∀ᶠ g in residual (SmoothMetric B M), ∃ γ : ℕ → g.flow.PeriodicTrajectory,
      ProjectedEquidistributed γ g.line g.grassmannianProbability ∧
      Dense (⋃ j, g.line '' g.flow.orbit (γ j).point) := by
  rw [target11_iff_projected]
  constructor
  · intro h
    filter_upwards [h] with g hg
    obtain ⟨γ, hγ⟩ := hg
    have := g.grassmannian_open_pos
    exact ⟨γ, hγ, hγ.dense⟩
  · intro h
    filter_upwards [h] with g hg
    obtain ⟨γ, hγ, _⟩ := hg
    exact ⟨γ, hγ⟩

theorem target13_iff_lines :
    Target13 B M ↔ ∀ᶠ g : ↥Nᶜ in residual (↥Nᶜ), g.val.admissible = {g.val.liouville} ∧
      ∀ γ : ℕ → g.val.flow.PeriodicTrajectory,
        ProjectedEquidistributed γ g.val.base g.val.areaProbability →
        ProjectedEquidistributed γ g.val.line g.val.grassmannianProbability := by
  unfold Target13
  simp_rw [tangent_iff_projected]

end Grassmannian
