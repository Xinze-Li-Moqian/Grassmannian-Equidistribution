module
public import Optimization.Small
public import Optimization.Frozen
import all Optimization.Count
import Optimization.Comparison
import Grassmannian.Paper.Theorem_1_3.Alternative.MarkedApproximation
import Grassmannian.Geometry.Liouville.SegmentAverage
import Grassmannian.Geometry.Liouville.RadialFlow
import Grassmannian.Geometry.Liouville.Area
import Grassmannian.MeasureTheory.Probability.Borel
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A single ambient set for all parameter families
-/
@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization.Common
open Surfaces Surfaces.Alternative Greedy Away

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  (r : SmoothMetric B M)
local notation "G" => SmoothMetric B M

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]


def Avoid : Set G := ⋂ n : ℕ, Small r n

omit [SecondCountableTopology M] [Fact (finrank ℝ B = 2)] in
theorem avoid_Gδ : IsGδ (Avoid r) := IsGδ.iInter fun _ ↦ (open_small r _).isGδ

omit [SecondCountableTopology M] [Fact (finrank ℝ B = 2)] in
theorem avoid_residual {S : Set (SmoothMetric B M)} (hd : Dense {q : S | Sparse q.val}) :
    {q : S | q.val ∈ Avoid r} ∈ residual S := by
  have h : ∀ᶠ q : S in residual S, ∀ n, q.val ∈ Small r n :=
    eventually_countable_forall.mpr fun n ↦
      residual_of_dense_open ((open_small r n).preimage continuous_subtypeVal)
        (hd.mono fun q hq ↦ Sparse.small r hq n)
  exact h.mono fun _ h ↦ mem_iInter.mpr h

omit [SecondCountableTopology M] [Fact (finrank ℝ B = 2)] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem lower (g : G) (γ : g.flow.PeriodicTrajectory) (F : C(M,ℝ))
    (h : ∀ z : r.Sphere, r.radialFlow g γ.period z = z → 1 < F (r.base z)) :
    1 ≤ evalLaw (orbitProbability γ) (F.comp g.base) := by
  let H := F.comp g.base
  have hh (t : ℝ) : 1 ≤ H (g.flow t γ.point) := by
    let z := g.flow t γ.point
    have he : g.flow γ.period z = z := by
      unfold z
      rw [←g.flow.map_add,add_comm,g.flow.map_add,γ.apply_period]
    have hz : r.radialFlow g γ.period (g.radial r z) = g.radial r z := by
      have hi : r.radial g (g.radial r z) = z := g.radialMap_inverse r z
      rw [r.radialFlow_apply,hi,he]
    exact (h _ hz).le
  have hc : Continuous (fun t : ℝ ↦ H (g.flow t γ.point)) :=
    H.continuous.comp (g.flow.continuous continuous_id continuous_const)
  change 1 ≤ ∫ x, H x ∂(orbitProbability γ).toMeasure
  rw [integral_orbitProbability,le_div_iff₀ γ.period_pos,one_mul]
  have hm := intervalIntegral.integral_mono_on (μ := volume) (f := fun _ ↦ (1:ℝ))
    (g := fun t ↦ H (g.flow t γ.point)) γ.period_pos.le intervalIntegrable_const
    (hc.intervalIntegrable _ _) (fun t _ ↦ hh t)
  simpa using hm

theorem tail {g : SmoothMetric B M} (h : Scalar g) (hd : g ∈ Avoid r) :
    Drift.Tail g.liouville
      (fun γ : g.flow.PeriodicTrajectory ↦ orbitProbability γ.primitive)
      (fun γ ↦ γ.primitive.period) := by
  intro T H ε hε
  let _ := g.sphereSecondCountable
  obtain ⟨s,hs⟩ := Windows.short_exists g
  let C := 2 * ‖H‖ + 1 + ε
  have hp : 0 < C := by unfold C; positivity
  have hsmall : 0 < min s (ε / 2 / C) := lt_min hs.1 (by positivity)
  obtain ⟨n,hn,hn'⟩ :=
    ((tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop T)).and
      (tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hsmall))).exists
  obtain ⟨F,hF,ha,hz⟩ := mem_iInter.mp hd n
  let G' := F.comp g.base
  have hpr : evalLaw g.liouville G' = evalLaw g.areaProbability F := by
    have hq := integral_map_probability g.liouville g.base F
    rw [g.liouville_base] at hq
    exact hq.symm
  have hmean : C * evalLaw g.liouville G' < ε / 2 := by
    rw [hpr,mul_comm]
    exact (lt_div_iff₀ hp).mp (ha.trans (lt_min_iff.mp hn').2)
  obtain ⟨γ,hγ⟩ := h (H + C • G') (ε/2) (by positivity)
  rw [←primitive_probability γ,map_add,map_smul,map_add,map_smul,smul_eq_mul,smul_eq_mul] at hγ
  have hcost : evalLaw (orbitProbability γ.primitive) H +
      C * evalLaw (orbitProbability γ.primitive) G' < evalLaw g.liouville H + ε :=
    hγ.trans (by linarith only [hmean])
  refine ⟨γ,?_,?_⟩
  · by_contra! hle
    have hlo : 1 ≤ evalLaw (orbitProbability γ.primitive) G' := lower r g γ.primitive F
      (fun z ↦ hz z _ ⟨((lt_min_iff.mp hn').1.trans
        (Windows.short_period g γ.primitive hs)).le,hle.trans hn⟩)
    have h₁ : -‖H‖ ≤ evalLaw (orbitProbability γ.primitive) H :=
      (abs_le.mp (Comparison.avg_bound _ H)).1
    have h₂ : evalLaw g.liouville H ≤ ‖H‖ := (abs_le.mp (Comparison.avg_bound _ H)).2
    have hc := mul_le_mul_of_nonneg_left hlo hp.le
    unfold C at hc hcost
    linarith only [hcost,hc,h₁,h₂]
  · have hn : 0 ≤ evalLaw (orbitProbability γ.primitive) G' := integral_nonneg (fun x ↦ hF _)
    exact lt_of_le_of_lt (le_add_of_nonneg_right (mul_nonneg hp.le hn)) hcost

end Grassmannian.Optimization.Common
