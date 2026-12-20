module
public import Optimization.Witness
import Optimization.Comparison
public import Optimization.Frozen
public import Optimization.Count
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

def Scalar (g : G) : Prop :=
  ∀ H : C(g.Sphere,ℝ), ∀ ε : ℝ, 0 < ε →
    ∃ γ : g.flow.PeriodicTrajectory, evalLaw (orbitProbability γ) H <
      evalLaw g.liouville H + ε

private theorem all_tests (D : ℕ → C(r.Sphere,ℝ)) (hd : DenseRange D)
    (g : G) (h : ∀ i n : ℕ, g ∈ Witness r (D i) (1 / (n+1:ℝ))) : Scalar g := by
  intro H ε hε
  let F := H.comp (r.radial g).toContinuousMap
  have he (m : ProbabilityMeasure g.Sphere) :
      evalLaw (m.map (g.radial r)) F = evalLaw m H := by
    have hh := integral_map_probability (m.map (g.radial r)) (r.radial g).toContinuousMap H
    change evalLaw ((m.map (g.radial r)).map (r.radial g)) H = evalLaw (m.map (g.radial r)) F at hh
    rw [SmoothMetric.radial_probability_inverse] at hh
    exact hh.symm
  obtain ⟨i,hi⟩ := Metric.denseRange_iff.mp hd F (ε/3) (by positivity)
  obtain ⟨n,hn⟩ :=
    (tendsto_one_div_add_atTop_nhds_zero_nat.eventually
      (gt_mem_nhds (by positivity : 0 < ε/3))).exists
  obtain ⟨γ,hγ⟩ := h i n
  refine ⟨γ,?_⟩
  rw [←he,←he g.liouville]
  have hb (p : ProbabilityMeasure r.Sphere) :
      |evalLaw p F - evalLaw p (D i)| < ε/3 := by
    rw [← map_sub]
    exact (Comparison.avg_bound p (F-D i)).trans_lt (by rwa [← dist_eq_norm])
  have h1 := (abs_lt.mp (hb ((orbitProbability γ).map (g.radial r)))).2
  have h2 := (abs_lt.mp (hb (g.liouville.map (g.radial r)))).1
  linarith only [hγ,h1,h2,hn]

include r in
/-- One Gδ in the ambient space, fixed before the choice of any family.
Neither the closed set nor the base conformal metric enters its definition. -/
theorem scalar_set :
    ∃ R : Set G, IsGδ R ∧ (∀ g ∈ R, Scalar g) ∧
      ∀ (S : Set G) (K : Set M), AdmissibleFamily S K → Dense {q : S | Both q.val} →
        {q : S | q.val ∈ R} ∈ residual S := by
  let _ := r.sphereSecondCountable
  obtain ⟨D,hd⟩ := exists_dense_seq C(r.Sphere,ℝ)
  let V := fun (i n : ℕ) ↦ interior (Witness r (D i) (1 / (n+1:ℝ)))
  refine ⟨⋂ i, ⋂ n, V i n,IsGδ.iInter fun _ ↦
    IsGδ.iInter fun _ ↦ isOpen_interior.isGδ,?_,?_⟩
  · intro g hg
    exact all_tests r D hd g (fun i n ↦ interior_subset (mem_iInter₂.mp hg i n))
  · intro S K hS hD
    have he : ∀ᶠ q : S in residual S, ∀ i n, q.val ∈ V i n :=
      eventually_countable_forall.mpr fun i ↦ eventually_countable_forall.mpr fun n ↦
        residual_of_dense_open (isOpen_interior.preimage continuous_subtypeVal)
          (dense_open_witness r hS hD (D i) (by positivity))
    exact he.mono fun _ h ↦ mem_iInter₂.mpr h

end Grassmannian.Optimization.Common

