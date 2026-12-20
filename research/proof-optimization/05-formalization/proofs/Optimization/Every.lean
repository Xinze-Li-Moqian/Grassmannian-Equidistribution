module
public import Optimization.CommonPowers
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


include r in
/-- Same set simultaneously for all reference metrics, all admissible
closed subsets, and all countable sets of powers. Short-trace sparsity
and endpoint geometry are separate inputs for each admissible family. -/
theorem every_frozen
    {W : ℕ → G → ℝ} (hmm : IsSurfaceMinmax W) (hreal : RealizedLengths W)
    (hweyl : ∃ c : ℝ, 0 < c ∧ ∀ g : G, Tendsto (fun n : ℕ ↦ W n g / √((n : ℝ) + 1))
      atTop (𝓝 (c * √(g.area.mass : ℝ))))
    {I L Z : Type*} [MeasurableSpace Z]
    (dep : ∀ (g : G) (K : Set M), IsClosed K → ArcNull (B := B) K →
      Nonempty (EndpointData (RelativeInterior (Frozen g K) {g | g.noConjugatePoints}) g I L Z))
    (ds : ∀ (g : G) (K : Set M), IsClosed K → ArcNull (B := B) K →
      Dense {x : Frozen g K | Sparse x.val}) :
    ∃ R : Set G, IsGδ R ∧ Dense R ∧ (∀ g ∈ R, Powers g) ∧
      ∀ (g : G) (K : Set M), IsClosed K → ArcNull (B := B) K →
        IsGδ {x : Frozen g K | x.val ∈ R} ∧ Dense {x : Frozen g K | x.val ∈ R} := by
  obtain ⟨R,hR,hp,hd⟩ := common_all r
  have hf (g : G) (K : Set M) (hk : IsClosed K) (ha : ArcNull (B := B) K) :
      Dense {x : Frozen g K | x.val ∈ R} := by
    let _ := baire_frozen g K
    obtain ⟨D⟩ := dep g K hk ha
    exact dense_of_mem_residual (hd _ K
      (frozen_family g hk (fun g' _ ↦ arc_null_hits ha g'))
      (dense_of_mem_residual (frozen11 g hk ha hmm hreal hweyl D)) (ds g K hk ha))
  refine ⟨R,hR,?_,hp,fun g K hk ha ↦ ⟨hR.preimage continuous_subtypeVal,hf g K hk ha⟩⟩
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨g,hg⟩
  have ha : ArcNull (B := B) (∅ : Set M) := by intro γ _ _; simp
  obtain ⟨x,hx,hr⟩ := (hf g ∅ isClosed_empty ha).exists_mem_open
    (ho.preimage continuous_subtypeVal) ⟨⟨g,self_frozen g ∅⟩,hg⟩
  exact ⟨x.val,hr,hx⟩

theorem sparse_of_bounded_few {S : Set (SmoothMetric B M)} (hd : Dense {q : S | Few q.val}) :
    Dense {q : S | Sparse q.val} :=
  hd.mono fun _ h ↦ Few.sparse h

end Grassmannian.Optimization.Common
