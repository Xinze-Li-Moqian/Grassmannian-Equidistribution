module

public import GrassmannianEquidistribution.Paper.Section01.Theorem_1_4.Residual
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Orbital
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Liouville
import Mathlib.MeasureTheory.Measure.Portmanteau
import TauCeti.Geometry.Manifold.Sard.Basic

/-! # Geometrically distinct representatives for `thm:individual`

A fixed trace misses an open subset of the base of positive area.
This excludes every repetition and every reversal in one step.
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

local notation "IB" => 𝓘(ℝ, B)
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

namespace SmoothMetric

variable (g : SmoothMetric B M)

omit [MeasurableSpace M] [BorelSpace M] [SecondCountableTopology M] in
theorem trace_ne_univ (γ : g.flow.PeriodicTrajectory) :
    g.base '' g.flow.orbit γ.point ≠ univ := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have h : MDifferentiable 𝓘(ℝ) IB (fun t ↦ g.base (g.flow t γ.point)) :=
    mdifferentiableOn_univ.mp
      (UnitTangent.geodesic γ.point).isGeodesicCurveOn.mdifferentiableOn
  intro he
  have hs : Function.Surjective (fun t ↦ g.base (g.flow t γ.point)) := by
    intro x
    obtain ⟨_,⟨t,rfl⟩,hx⟩ := (he.symm ▸ mem_univ x :
      x ∈ g.base '' g.flow.orbit γ.point)
    exact ⟨t,hx⟩
  have hle := h.finrank_le_finrank_of_surjective hs
  rw [finrank_self,(Fact.out : finrank ℝ B = 2)] at hle
  omega

omit [Fact (finrank ℝ B = 2)] [Nonempty M] [SecondCountableTopology M] in
theorem base_orbit_zero (γ : g.flow.PeriodicTrajectory)
    {U : Set M} (hU : MeasurableSet U) (hs : Disjoint U (g.base '' g.flow.orbit γ.point)) :
    (((symmetrizedOrbit g.reverse γ).map g.base : ProbabilityMeasure M) : Measure M) U = 0 := by
  rw [symmetrizedOrbit_map g.reverse γ g.base g.base_reverse,
    ProbabilityMeasure.map_apply' _ g.base.continuous.measurable.aemeasurable hU,
    orbitProbability,ProbabilityMeasure.map_apply' _
      γ.continuous_circleMap.measurable.aemeasurable (g.base.continuous.measurable hU)]
  have he : γ.circleMap ⁻¹' (g.base ⁻¹' U) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro t ht
    exact Set.disjoint_left.mp hs ht ⟨γ.circleMap t,by rw [← γ.range_circleMap]; exact ⟨t,rfl⟩,rfl⟩
  rw [he,measure_empty]

theorem distinct_subsequence (γ : ℕ → g.flow.PeriodicTrajectory)
    (h : Tendsto (fun n ↦ symmetrizedOrbit g.reverse (γ n)) atTop (𝓝 g.liouville)) :
    ∃ δ : ℕ → g.flow.PeriodicTrajectory,
      Function.Injective (fun n ↦ g.base '' g.flow.orbit (δ n).point) ∧
        Tendsto (fun n ↦ symmetrizedOrbit g.reverse (δ n)) atTop (𝓝 g.liouville) := by
  let A := fun n ↦ g.base '' g.flow.orbit (γ n).point
  have ht := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ h g.base.continuous
  rw [g.liouville_base] at ht
  have he (i : ℕ) : ∀ᶠ n in atTop, A n ≠ A i := by
    have hcl : IsClosed (A i) := by
      unfold A
      rw [← (γ i).range_circleMap]
      exact ((isCompact_range (γ i).continuous_circleMap).image g.base.continuous).isClosed
    have hne : (A i)ᶜ.Nonempty := Set.nonempty_compl.mpr (g.trace_ne_univ (γ i))
    have := g.areaProbability_open_pos
    have hp := hcl.isOpen_compl.measure_pos (g.areaProbability : Measure M) hne
    have hl := ProbabilityMeasure.le_liminf_measure_open_of_tendsto ht hcl.isOpen_compl
    filter_upwards [eventually_lt_of_lt_liminf (hp.trans_le hl)] with n hn hni
    have hdis : Disjoint (A i)ᶜ (A n) := by rw [hni]; exact disjoint_compl_left
    exact hn.ne' (g.base_orbit_zero (γ n) hcl.isOpen_compl.measurableSet hdis)
  obtain ⟨k,hk,h'⟩ := injective_subsequence_of_escape A he
  exact ⟨γ ∘ k,h',h.comp hk.tendsto_atTop⟩

end SmoothMetric
end GrassmannianEquidistribution
