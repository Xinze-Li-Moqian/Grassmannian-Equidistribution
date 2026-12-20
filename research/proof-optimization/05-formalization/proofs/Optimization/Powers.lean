module
public import Optimization.Dominant
public import Optimization.Greedy
import Optimization.Comparison
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous all-prefix convergence for countably many real exponents
-/
@[expose] public noncomputable section
open Filter Finset TopologicalSpace MeasureTheory
open scoped Topology
namespace Grassmannian.Optimization.Drift
open Greedy
variable {U M : Type*} [TopologicalSpace M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
local notation "P" => ProbabilityMeasure M
local notation "A" => C(M,ℝ)

/-- It suffices to find one sufficiently long observation for each
continuous linear test. No coherence across the tests is required. -/
def Tail (a : P) (ν : U → P) (L : U → ℝ) : Prop :=
  ∀ T : ℝ, ∀ H : A, ∀ ε : ℝ, 0 < ε →
    ∃ u, T < L u ∧ evalLaw (ν u) H < evalLaw a H + ε

variable {a : ProbabilityMeasure M} {ν : U → ProbabilityMeasure M} {L : U → ℝ}

/-- The strict margins come from adding the tolerances before applying
the one-test property to the linear combination. -/
theorem Tail.margin (ha : Tail a ν L) (F : ℕ → A) (r : ℕ → ℝ) (hr : ∀ i, 0 < r i) :
    Margin L (fun i u ↦ (evalLaw (ν u) (F i) - evalLaw a (F i)) - r i) := by
  intro s hs b hb
  let H := ∑ i ∈ s, b i • F i
  let S := ∑ i ∈ s, b i * r i
  have hp : 0 < S := sum_pos (fun i hi ↦ mul_pos (hb i hi) (hr i)) hs
  refine ⟨S / 2,half_pos hp,fun T ↦ ?_⟩
  obtain ⟨u,hL,h⟩ := ha T H (S/2) (half_pos hp)
  refine ⟨u,hL,?_⟩
  have he : ∑ i ∈ s, b i * ((evalLaw (ν u) (F i) - evalLaw a (F i)) - r i) =
      (evalLaw (ν u) H - evalLaw a H) - S := by
    simp only [H,S,map_sum,map_smul,smul_eq_mul,mul_sub,sum_sub_distrib]
  rw [he]
  linarith

def prefixLaw (ν : U → P) (L : U → ℝ) (hL : ∀ u, 0 < L u)
    (u : ℕ → U) (q : ℝ) : ℕ → P :=
  cumulative (fun j ↦ Real.rpow_pos_of_pos (hL (u j)) q) (fun j ↦ ν (u j))

omit [TopologicalSpace M] [CompactSpace M] [BorelSpace M] in
theorem prefix_one (hL : ∀ u, 0 < L u) (u : ℕ → U) :
    prefixLaw ν L hL u 1 = cumulative (fun j ↦ hL (u j)) (fun j ↦ ν (u j)) := by
  unfold prefixLaw
  congr 1
  funext i
  exact Real.rpow_one _

private theorem avg_le (hL : ∀ u, 0 < L u) (u : ℕ → U) (q : ℝ)
    (F : A) (r ε : ℝ) {n : ℕ}
    (h : ∑ j ∈ range (n+1), L (u j)^q * ((evalLaw (ν (u j)) F - evalLaw a F) - r) ≤
      ε * ∑ j ∈ range (n+1), L (u j)^q) :
    evalLaw (prefixLaw ν L hL u q n) F ≤ evalLaw a F + r + ε := by
  have hp : 0 < ∑ j ∈ range (n+1), L (u j)^q :=
    sum_pos (fun j _ ↦ Real.rpow_pos_of_pos (hL (u j)) q) (by simp)
  change (∫ x, F x ∂(cumulative (fun j ↦ Real.rpow_pos_of_pos (hL (u j)) q)
    (fun j ↦ ν (u j)) n).toMeasure) ≤ _
  rw [integral_cumulative,div_le_iff₀ hp]
  change (∑ j ∈ range (n+1), L (u j)^q * evalLaw (ν (u j)) F) ≤ _
  simp only [mul_sub,sum_sub_distrib,←sum_mul] at h
  linarith

variable [T2Space M] [SecondCountableTopology M]

theorem simultaneous_list (hL : ∀ u, 0 < L u) (ha : Tail a ν L) (q : ℕ → ℝ) :
    ∃ u : ℕ → U, Tendsto (fun n ↦ L (u n)) atTop atTop ∧ ∀ j : ℕ,
      Tendsto (fun n ↦ ∑ m ∈ range n, L (u m)^q j) atTop atTop ∧
        Tendsto (prefixLaw ν L hL u (q j)) atTop (𝓝 a) := by
  obtain ⟨F,hF⟩ := exists_dense_seq C(M,ℝ)
  obtain ⟨t,ht⟩ := exists_surjective_nat (ℕ × ℕ × ℕ)
  let r := fun i ↦ 1 / ((t i).2.2 + 1 : ℝ)
  let G := fun i ↦ F (t i).2.1
  let R := fun i ↦ q (t i).1
  let d := fun i u ↦ (evalLaw (ν u) (G i) - evalLaw a (G i)) - r i
  have hb (i : ℕ) : ∃ b, ∀ u, d i u ≤ b := by
    refine ⟨(‖G i‖ - evalLaw a (G i)) - r i,fun u ↦ ?_⟩
    dsimp only [d]
    gcongr
    exact (abs_le.mp (Comparison.avg_bound (ν u) (G i))).2
  have hf := powers_feasible hL R hb (ha.margin G r (fun i ↦ by dsimp [r]; positivity))
  obtain ⟨u,hu,he⟩ := all_constraints
    (fun i u ↦ Real.rpow_pos_of_pos (hL u) (R i)) hf
  refine ⟨u,hu,fun j ↦ ?_⟩
  constructor
  · obtain ⟨i,hi⟩ := ht (j,0,0)
    simpa [R,hi] using (he i).1
  apply tendsto_nhds_of_unique_mapClusterPt
  intro m hm
  have htest (l : ℕ) : evalLaw m (F l) ≤ evalLaw a (F l) := by
    apply le_of_forall_pos_le_add
    intro ε hε
    obtain ⟨k,hk⟩ :=
      (tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (half_pos hε))).exists
    obtain ⟨i,hi⟩ := ht (j,l,k)
    have hri : r i < ε/2 := by simpa [r,hi] using hk
    have hgi : G i = F l := by simp [G,hi]
    have hqi : R i = q j := by simp [R,hi]
    have hprev : ∀ᶠ n in atTop, evalLaw (prefixLaw ν L hL u (q j) n) (F l) ≤
        evalLaw a (F l) + ε := by
      filter_upwards [(tendsto_add_atTop_nat 1).eventually ((he i).2 (ε/2) (half_pos hε))]
        with n hn
      simp only [d,hgi,hqi] at hn
      exact (avg_le hL u (q j) (F l) (r i) (ε/2) hn).trans (by linarith)
    by_contra! h
    have hc : Continuous (fun p : P ↦ evalLaw p (F l)) :=
      ProbabilityMeasure.continuous_integral_continuousMap _
    exact hm.frequently ((hc.tendsto m).eventually (lt_mem_nhds h)) (hprev.mono fun _ he ↦ not_lt.mpr he)
  have hfull (H : A) : evalLaw m H ≤ evalLaw a H :=
    closure_minimal (s := Set.range F) (fun _ ⟨l,hl⟩ ↦ hl ▸ htest l)
      (isClosed_le (evalLaw m).continuous (evalLaw a).continuous) (hF H)
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro H
  have h := hfull (-H.toContinuousMap)
  rw [map_neg,map_neg] at h
  exact le_antisymm (hfull H.toContinuousMap) (neg_le_neg_iff.mp h)

/-- All powers in a prescribed countable set along a single sequence.
The weight-one and unweighted cases can always be included. -/
theorem simultaneous (hL : ∀ u, 0 < L u) (ha : Tail a ν L)
    {Q : Set ℝ} (hQ : Q.Countable) :
    ∃ u : ℕ → U, Tendsto (fun n ↦ L (u n)) atTop atTop ∧
      ∀ q ∈ insert (1 : ℝ) (insert 0 Q),
        Tendsto (fun n ↦ ∑ m ∈ range n, L (u m)^q) atTop atTop ∧
        Tendsto (prefixLaw ν L hL u q) atTop (𝓝 a) := by
  obtain ⟨q,hq⟩ := ((hQ.insert 0).insert 1).exists_eq_range (Set.insert_nonempty _ _)
  obtain ⟨u,hu,he⟩ := simultaneous_list hL ha q
  refine ⟨u,hu,?_⟩
  rw [hq]
  rintro _ ⟨j,rfl⟩
  exact he j

end Grassmannian.Optimization.Drift

