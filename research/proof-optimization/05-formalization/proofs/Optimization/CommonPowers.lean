module
public import Optimization.Tail
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
public import Optimization.Frozen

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


/-- Each q uses every prefix of the same list of primitive trajectories.
Only the list may depend on the prescribed countable set. -/
def Powers (g : G) : Prop :=
  ∀ Q : Set ℝ, Q.Countable → ∃ γ : ℕ → g.flow.PeriodicTrajectory,
    (∀ n, (γ n).period = g.flow.minimalPeriod (γ n).point) ∧
    Tendsto (fun n ↦ (γ n).period) atTop atTop ∧
    ∀ q ∈ insert (1 : ℝ) (insert 0 Q),
      Tendsto (fun n ↦ ∑ i ∈ Finset.range n, (γ i).period ^ q) atTop atTop ∧
      Tendsto (cumulative (fun i ↦ Real.rpow_pos_of_pos (γ i).period_pos q)
        (fun i ↦ orbitProbability (γ i))) atTop (𝓝 g.liouville) ∧
      Tendsto (cumulative (fun i ↦ Real.rpow_pos_of_pos (γ i).period_pos q)
        (fun i ↦ symmetrizedOrbit g.reverse (γ i))) atTop (𝓝 g.liouville)

private theorem even (g : G) (γ : ℕ → g.flow.PeriodicTrajectory)
    {w : ℕ → ℝ} (hw : ∀ i, 0 < w i)
    (hc : Tendsto (cumulative hw (fun i ↦ orbitProbability (γ i))) atTop (𝓝 g.liouville)) :
    Tendsto (cumulative hw (fun i ↦ symmetrizedOrbit g.reverse (γ i))) atTop (𝓝 g.liouville) := by
  refine (lengthEquidistributed_iff _ _).mp ⟨hw,?_⟩
  intro H
  let R := H.comp g.reverse
  let F : C(g.Sphere,ℝ) := ⟨fun x ↦ (H x + R x) / 2,
    (H.continuous.add R.continuous).div_const 2⟩
  have hmid (ν : ProbabilityMeasure g.Sphere) :
      (∫ x, H x ∂(midpointProbability ν (ν.map g.reverse)).toMeasure) =
      ∫ x, F x ∂ν.toMeasure := by
    rw [integral_midpointProbability,integral_map_probability]
    change ((∫ x, H x ∂ν.toMeasure) + ∫ x, R x ∂ν.toMeasure) / 2 =
      ∫ x, (H x + R x) / 2 ∂ν.toMeasure
    rw [integral_div,integral_add
      (H.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      (R.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))]
  have h : g.liouville ∈ g.admissible := liouvilleMemAdmissible g
  have hm := hmid g.liouville
  rw [h.reversalInvariant,midpointProbability_self] at hm
  simp only [symmetrizedOrbit,hmid,hm]
  exact ((lengthEquidistributed_iff _ _).mpr hc).2 F


theorem powers {g : SmoothMetric B M} (h : Scalar g) (hd : g ∈ Avoid r) :
    Powers g := by
  intro Q hQ
  let _ := g.sphereSecondCountable
  obtain ⟨u,hu,he⟩ := Drift.simultaneous (fun γ ↦ γ.primitive.period_pos) (tail r h hd) hQ
  let γ := fun i ↦ (u i).primitive
  refine ⟨γ,fun i ↦ ?_,hu,fun q hq ↦ ⟨(he q hq).1,(he q hq).2,?_⟩⟩
  · unfold γ
    rw [Flow.PeriodicTrajectory.period_primitive,Flow.PeriodicTrajectory.point_primitive]
  · exact even g γ _ (he q hq).2

include r in
/-- The Gδ is chosen before both the family and the set of exponents. -/
theorem common_all :
    ∃ R : Set G, IsGδ R ∧ (∀ g ∈ R, Powers g) ∧
      ∀ (S : Set G) (K : Set M), AdmissibleFamily S K → Dense {q : S | Both q.val} →
        Dense {q : S | Sparse q.val} → {q : S | q.val ∈ R} ∈ residual S := by
  obtain ⟨R,hR,hS,hd⟩ := scalar_set r
  refine ⟨R ∩ Avoid r,hR.inter (avoid_Gδ r),fun g h ↦ powers r (hS g h.1) h.2,?_⟩
  intro S K hA hb hs
  exact inter_mem (hd S K hA hb) (avoid_residual r hs)

end Grassmannian.Optimization.Common
