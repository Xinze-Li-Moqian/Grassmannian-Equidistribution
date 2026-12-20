module

public import Grassmannian.Paper.Definitions.Cumulative
import Grassmannian.MeasureTheory.InvariantMeasures.Separation
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecificLimits.Basic


@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace
open scoped Topology
namespace Grassmannian.Optimization.Greedy

variable {M : Type*} [TopologicalSpace M] [CompactSpace M] [MeasurableSpace M]
  [BorelSpace M]
local notation "P" => ProbabilityMeasure M
local notation "A" => C(M, ℝ)

/-!
# A quadratic discrepancy on probabilities
For a fixed target a and a dense family F of continuous tests, the diagonal
of the bilinear discrepancy vanishes just at a. Each row is integration of
one continuous test against the centered measure. This will turn a one-test
oracle into a single sequence with control at every prefix.
-/

/-- Integration as a continuous linear functional on the sup-norm space. -/
def evalLaw (ν : P) : A →L[ℝ] ℝ :=
  let L : A →ₗ[ℝ] ℝ :=
    { toFun := fun H ↦ ∫ x, H x ∂ν.toMeasure
      map_add' := fun H J ↦ integral_add
        (H.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
        (J.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      map_smul' := fun c H ↦ integral_smul (μ := ν.toMeasure) c (H : M → ℝ) }
  L.mkContinuous 1 fun H ↦ by
    simpa [L] using norm_integral_le_of_norm_le_const
      (μ := ν.toMeasure) (Filter.Eventually.of_forall H.norm_coe_le_norm)

variable (a : ProbabilityMeasure M) (F : ℕ → C(M, ℝ))

/-- Centered, normalized moment. -/
def moment (m : P) (H : A) : ℝ :=
  (evalLaw m H - evalLaw a H) / (2 * (‖H‖ + 1))

theorem moment_bound (m : P) (H : A) : ‖moment a m H‖ ≤ 1 := by
  have h (v : P) : ‖evalLaw v H‖ ≤ ‖H‖ := by
    change ‖∫ x, H x ∂v.toMeasure‖ ≤ ‖H‖
    simpa using norm_integral_le_of_norm_le_const
      (μ := v.toMeasure) (Eventually.of_forall H.norm_coe_le_norm)
  unfold moment
  rw [norm_div, Real.norm_of_nonneg (by positivity : (0:ℝ) ≤ 2 * (‖H‖ + 1)),
    div_le_iff₀ (by positivity)]
  linarith [norm_sub_le (evalLaw m H) (evalLaw a H), h m, h a]

theorem continuous_moment (H : A) : Continuous (fun m : P ↦ moment a m H) :=
  ((ProbabilityMeasure.continuous_integral_continuousMap H).sub continuous_const).div_const _

def weight (i : ℕ) : ℝ := (1 / 2 : ℝ)^i

theorem weight_pos (i : ℕ) : 0 < weight i := by unfold weight; positivity

theorem sum_weight : Summable weight :=
  summable_geometric_of_lt_one (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)

def pair (m n : P) : ℝ :=
  ∑' i, weight i * moment a m (F i) * moment a n (F i)

theorem pair_bound (m n : P) (i : ℕ) :
    ‖weight i * moment a m (F i) * moment a n (F i)‖ ≤ weight i := by
  rw [norm_mul, norm_mul, Real.norm_of_nonneg (weight_pos _).le]
  have hi := weight_pos i
  rw [mul_assoc]
  simpa using mul_le_mul_of_nonneg_left
    (mul_le_mul (moment_bound a m (F i)) (moment_bound a n (F i)) (norm_nonneg _)
      zero_le_one) hi.le

theorem pair_continuous : Continuous (fun p : P × P ↦ pair a F p.1 p.2) :=
  continuous_tsum (fun i ↦ (continuous_const.mul
    ((continuous_moment a (F i)).comp continuous_fst)).mul
    ((continuous_moment a (F i)).comp continuous_snd)) sum_weight
    (fun i p ↦ pair_bound a F p.1 p.2 i)

theorem pair_comm (m n : P) : pair a F m n = pair a F n m :=
  tsum_congr (fun _ ↦ mul_right_comm _ _ _)

theorem pair_nonneg (m : P) : 0 ≤ pair a F m m := by
  apply tsum_nonneg
  intro i
  rw [mul_assoc]
  exact mul_nonneg (weight_pos _).le (mul_self_nonneg _)

theorem pair_zero [HasOuterApproxClosed M] (hd : DenseRange F) (m : P)
    (h : pair a F m m = 0) : m = a := by
  have he : (fun H ↦ evalLaw m H) = (fun H ↦ evalLaw a H) := by
    apply Continuous.ext_on hd (evalLaw m).continuous (evalLaw a).continuous
    rintro _ ⟨i,rfl⟩
    have hp : weight i * moment a m (F i) * moment a m (F i) ≤ pair a F m m :=
      (sum_weight.of_norm_bounded (pair_bound a F m m)).le_tsum i
        (fun j _ ↦ by rw [mul_assoc]; exact mul_nonneg (weight_pos _).le (mul_self_nonneg _))
    rw [h,mul_assoc] at hp
    have hzero : moment a m (F i) = 0 := by
      by_contra hn
      exact (mul_pos (weight_pos i) (mul_self_pos.mpr hn)).not_ge hp
    exact sub_eq_zero.mp ((div_eq_zero_iff.mp hzero).resolve_right (by positivity))
  apply ProbabilityMeasure.toMeasure_injective
  exact ext_of_forall_integral_eq_of_IsFiniteMeasure fun H ↦ congrFun he H.toContinuousMap

/-- The row is encoded by a single continuous test, independent of n. -/
theorem pair_test (m : P) : ∃ H : A, ∀ n : P,
    pair a F m n = evalLaw n H - evalLaw a H := by
  let c := fun i ↦ weight i * moment a m (F i) / (2 * (‖F i‖ + 1))
  let f := fun i ↦ c i • F i
  have hf : Summable f := by
    refine sum_weight.of_norm_bounded (fun i ↦ ?_)
    dsimp [f,c]
    rw [norm_smul, norm_div, norm_mul, Real.norm_of_nonneg (weight_pos _).le,
      Real.norm_of_nonneg (by positivity : (0:ℝ) ≤ 2 * (‖F i‖ + 1)), div_mul_eq_mul_div,
      div_le_iff₀ (by positivity)]
    have h := mul_le_mul_of_nonneg_left (moment_bound a m (F i)) (weight_pos i).le
    have h' := mul_le_mul_of_nonneg_right h (norm_nonneg (F i))
    nlinarith [weight_pos i, mul_nonneg (weight_pos i).le (norm_nonneg (F i))]
  refine ⟨∑' i, f i, fun n ↦ ?_⟩
  let L : A →L[ℝ] ℝ := evalLaw n - evalLaw a
  change pair a F m n = L (∑' i, f i)
  rw [L.map_tsum hf]
  apply tsum_congr
  intro i
  dsimp [f]
  rw [map_smul, smul_eq_mul]
  change _ = c i * (evalLaw n (F i) - evalLaw a (F i))
  simp only [c, moment, div_eq_mul_inv]
  ring

end Grassmannian.Optimization.Greedy

