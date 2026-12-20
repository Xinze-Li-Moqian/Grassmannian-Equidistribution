module
public import Optimization.DenseMarks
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


def PrimitiveRegular (g : G) : Prop :=
  ∀ γ : g.flow.PeriodicTrajectory, γ.period = g.flow.minimalPeriod γ.point →
    g.NondegenerateReturn γ.point γ.period

include r in
/-- A common ambient Gδ with dense Gδ trace in every frozen conformal
family. Primitive-only regularity is sufficient for the short-orbit input.
No assumption is made on arbitrary repetitions. -/
theorem common_frozen
    {W : ℕ → G → ℝ} (hmm : IsSurfaceMinmax W) (hreal : RealizedLengths W)
    (hweyl : ∃ c : ℝ, 0 < c ∧ ∀ g : G, Tendsto (fun n : ℕ ↦ W n g / √((n : ℝ) + 1))
      atTop (𝓝 (c * √(g.area.mass : ℝ))))
    {I L Z : Type*} [MeasurableSpace Z]
    (dep : ∀ (g : G) (K : Set M), IsClosed K → ArcNull (B := B) K →
      Nonempty (EndpointData (RelativeInterior (Frozen g K) {g | g.noConjugatePoints}) g I L Z))
    (dpr : ∀ (g : G) (K : Set M), IsClosed K → ArcNull (B := B) K →
      Dense {x : Frozen g K | PrimitiveRegular x.val}) :
    ∃ R : Set G, IsGδ R ∧ Dense R ∧
      (∀ g ∈ R, Powers g ∧ Dense (NondegenerateVectors g) ∧ ConjugateProbability g) ∧
      ∀ (g : G) (K : Set M), IsClosed K → ArcNull (B := B) K →
        IsGδ {x : Frozen g K | x.val ∈ R} ∧ Dense {x : Frozen g K | x.val ∈ R} := by
  have ds (g : G) (K : Set M) (hk : IsClosed K) (ha : ArcNull (B := B) K) :
      Dense {x : Frozen g K | Sparse x.val} :=
    sparse_of_some ((dpr g K hk ha).mono (fun _ h ↦ some_of_primitive h))
  obtain ⟨R,hR,_,hp,hd⟩ := every_frozen r hmm hreal hweyl dep ds
  let A := R ∩ {g : G | Dense (NondegenerateVectors g)}
  have hG : IsGδ A := hR.inter (dense_marks_Gδ r)
  have hf (g : G) (K : Set M) (hk : IsClosed K) (ha : ArcNull (B := B) K) :
      Dense {x : Frozen g K | x.val ∈ A} := by
    let _ := baire_frozen g K
    obtain ⟨D⟩ := dep g K hk ha
    obtain ⟨h₁,h₂⟩ := hd g K hk ha
    exact dense_of_mem_residual (inter_mem (residual_of_dense_Gδ h₁ h₂)
      (frozen_dense g hk ha hmm hreal hweyl D))
  refine ⟨A,hG,?_,fun g h ↦ ⟨hp g h.1,h.2,conjugate_probability h.2⟩,
    fun g K hk ha ↦ ⟨hG.preimage continuous_subtypeVal,hf g K hk ha⟩⟩
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨g,hg⟩
  have ha : ArcNull (B := B) (∅ : Set M) := by intro γ _ _; simp
  obtain ⟨x,hx,hr⟩ := (hf g ∅ isClosed_empty ha).exists_mem_open
    (ho.preimage continuous_subtypeVal) ⟨⟨g,self_frozen g ∅⟩,hg⟩
  exact ⟨x.val,hr,hx⟩

end Grassmannian.Optimization.Common
