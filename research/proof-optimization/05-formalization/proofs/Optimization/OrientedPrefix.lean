module
public import Optimization.Assembly
public import Optimization.Oriented
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Oriented cumulative approximation from symmetrized cumulative approximation
The sequence may be reselected. At each scalar test, one of the two
orientations does at least as well as the midpoint. Greedy selection
provides the all-prefix conclusion without an upper bound on periods.
-/
@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization

open Surfaces Surfaces.Alternative

theorem scalar_from_cumulative {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    [MeasurableSpace Y] [BorelSpace Y] {m : ProbabilityMeasure Y}
    {ℓ : ℕ → ℝ} (h : ∀ j, 0 < ℓ j) (η : ℕ → ProbabilityMeasure Y)
    (hc : Tendsto (cumulative h η) atTop (𝓝 m)) :
    Greedy.Oracle m η := by
  intro F ε hε
  have ht := ((lengthEquidistributed_iff h η).mpr hc).2 F
  let a := Greedy.evalLaw m F
  obtain ⟨n,hn⟩ := (ht.eventually (lt_mem_nhds (sub_lt_self a hε))).exists
  have hw : 0 < ∑ j ∈ Finset.range (n+1), ℓ j :=
    Finset.sum_pos (fun j _ ↦ h j) ⟨n,Finset.mem_range.mpr (Nat.lt_succ_self n)⟩
  apply (lt_div_iff₀ hw).mp at hn
  rw [Finset.mul_sum] at hn
  by_contra! he
  apply hn.not_ge
  refine Finset.sum_le_sum fun j _ ↦ ?_
  rw [mul_comm]
  exact mul_le_mul_of_nonneg_right (le_sub_iff_add_le.mpr (he j)) (h j).le

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "G" => SmoothMetric B M

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Fixed metric. The limit can be any probability approximated by the
given symmetrized averages. -/
theorem orient_cumulative (g : G) (m : ProbabilityMeasure g.Sphere)
    (γ : ℕ → g.flow.PeriodicTrajectory)
    (h : Tendsto (cumulative (fun j ↦ (γ j).period_pos)
      (fun j ↦ symmetrizedOrbit g.reverse (γ j))) atTop (𝓝 m)) :
    ∃ δ : ℕ → g.flow.PeriodicTrajectory,
      Tendsto (cumulative (fun j ↦ (δ j).period_pos)
        (fun j ↦ orbitProbability (δ j))) atTop (𝓝 m) := by
  let _ := g.sphereSecondCountable
  refine Greedy.cumulative_of_single_test m
    (fun z : g.flow.PeriodicTrajectory ↦ orbitProbability z)
    (fun z ↦ z.period) (fun z ↦ z.period_pos) (tendsto_sum_period g.exists_flow_ne) ?_
  intro F ε hε
  obtain ⟨j,hj⟩ := scalar_from_cumulative _ _ h F ε hε
  obtain ⟨β,hβ⟩ := reverse_orbit g (γ j)
  change Greedy.evalLaw m F <
    (∫ x, F x ∂(symmetrizedOrbit g.reverse (γ j)).toMeasure) + ε at hj
  rw [symmetrizedOrbit,integral_midpointProbability,← hβ] at hj
  by_contra! hn
  have h1 : (∫ x, F x ∂(orbitProbability (γ j)).toMeasure) + ε ≤ Greedy.evalLaw m F :=
    hn (γ j)
  have h2 : (∫ x, F x ∂(orbitProbability β).toMeasure) + ε ≤ Greedy.evalLaw m F :=
    hn β
  linarith only [h1,h2,hj]

/-- In each prescribed class the same set serves both conclusions, with a
possibly different sequence from the symmetrized statement. -/
theorem relative_oriented11 {W : ℕ → G → ℝ} (hmm : IsSurfaceMinmax W)
    (hreal : RealizedLengths W)
    (hweyl : ∃ c : ℝ, 0 < c ∧ ∀ g : G, Tendsto (fun n : ℕ ↦ W n g / √((n : ℝ) + 1))
      atTop (𝓝 (c * √(g.area.mass : ℝ)))) {S : Set G} (hS : Saturated S) :
    ∀ᶠ q : S in residual S, ∃ γ : ℕ → q.val.flow.PeriodicTrajectory,
      Tendsto (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ orbitProbability (γ j)))
        atTop (𝓝 q.val.liouville) := by
  filter_upwards [relative11 hmm hreal hweyl hS] with q hq
  obtain ⟨γ,hγ⟩ := hq
  exact orient_cumulative q.val _ γ hγ

end Grassmannian.Optimization

