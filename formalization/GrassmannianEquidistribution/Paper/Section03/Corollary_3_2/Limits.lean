module

public import GrassmannianEquidistribution.Paper.Section01.Theorem_1_3.WeakLimits
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Projected
public import Mathlib.MeasureTheory.Measure.Support
import Mathlib.Topology.UrysohnsLemma
import Mathlib.MeasureTheory.Measure.Prokhorov

/-!
# Support of an admissible cluster point in `cor:negative`

An open set missed by every forward and reversed lift is missed by
the support of any weak cluster point of the same cumulative averages.
-/

@[expose] public section

open MeasureTheory Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {Y M : Type*} [TopologicalSpace Y] [TopologicalSpace M]
  [MeasurableSpace Y] [BorelSpace Y] [MeasurableSpace M] [BorelSpace M]
  [CompactSpace Y] [T2Space Y] [CompactSpace M]
  {φ : Flow ℝ Y} {R : C(Y,Y)} {π : C(Y,M)} {area : ProbabilityMeasure M}
  {γ : ℕ → φ.PeriodicTrajectory}

omit [CompactSpace M] in
theorem orbit_hits_open_of_cluster_support
    {μ : ProbabilityMeasure Y}
    (hμ : MapClusterPt μ atTop (cumulative (fun j ↦ (γ j).period_pos)
      (fun j ↦ symmetrizedOrbit R (γ j))))
    {U : Set Y} (ho : IsOpen U) {z : Y} (hz : z ∈ U) (hs : z ∈ (μ : Measure Y).support) :
    ∃ j t, φ t (γ j).point ∈ U ∨ R (φ t (γ j).point) ∈ U := by
  obtain ⟨F,h₀,h₁,hI⟩ := exists_continuous_zero_one_of_isClosed ho.isClosed_compl
    (isClosed_singleton (x := z)) (by simpa using hz)
  have hp : 0 < ∫ y, F y ∂(μ : Measure Y) := by
    apply (integral_pos_iff_support_of_nonneg (fun y ↦ (hI y).1)
      (F.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))).mpr
    apply (Measure.mem_support_iff_forall _).mp hs
    exact F.continuous.continuousAt.eventually_ne
      ((show F z = 1 from h₁ (mem_singleton z)).trans_ne one_ne_zero)
  have hc : Continuous (fun ν : ProbabilityMeasure Y ↦ ∫ y, F y ∂(ν : Measure Y)) :=
    ProbabilityMeasure.continuous_iff_forall_continuous_integral.mp continuous_id
      (BoundedContinuousFunction.mkOfCompact F)
  obtain ⟨n,hn⟩ := (hμ.frequently (hc.continuousAt.eventually (lt_mem_nhds hp))).exists
  by_contra! hh
  have h1 (j : ℕ) (t : ℝ) : F (φ t (γ j).point) = 0 := h₀ (hh j t).1
  have h2 (j : ℕ) (t : ℝ) : F (R (φ t (γ j).point)) = 0 := h₀ (hh j t).2
  simp only [integral_cumulative, integral_symmetrizedOrbit, h1, h2,
    intervalIntegral.integral_zero, add_zero, zero_div, mul_zero, Finset.sum_const_zero,
    lt_self_iff_false] at hn

variable [T2Space (ProbabilityMeasure Y)] [T2Space (ProbabilityMeasure M)]

theorem exists_admissible_cluster
    (hi : Function.Involutive R) (hr : ∀ t y, φ t (R y) = R (φ (-t) y))
    (hp : ∀ y, π (R y) = π y) (hb : ProjectedEquidistributed γ π area) :
    ∃ μ, IsAdmissible φ R π area μ ∧
      MapClusterPt μ atTop (cumulative (fun j ↦ (γ j).period_pos)
        (fun j ↦ symmetrizedOrbit R (γ j))) := by
  let η := cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ symmetrizedOrbit R (γ j))
  obtain ⟨μ,hμ⟩ := exists_clusterPt_of_compactSpace (Filter.map η atTop)
  refine ⟨μ, admissible_of_mapClusterPt (η := η) hμ (fun t ↦ cumulative_invariant _ _
    (φ.continuous_toFun t).measurable (fun j ↦ symmetrizedOrbit_flow R (γ j) hr t))
    (cumulative_invariant _ _ R.continuous.measurable
      (fun j ↦ symmetrizedOrbit_reversal R (γ j) hi)) ?_, hμ⟩
  simp only [η, map_cumulative _ _ _ π.continuous.measurable]
  exact (lengthEquidistributed_iff _ _).mp ((projectedEquidistributed_iff γ R π hp area).mp hb)

end GrassmannianEquidistribution
