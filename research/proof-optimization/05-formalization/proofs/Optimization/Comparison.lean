module
public import Grassmannian.MeasureTheory.Probability.WeightedProbability
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Two-sided conformal comparisons at moving probabilities
The geometric inequalities are separate inputs. The Taylor bound is
uniform over probabilities. In particular there is no exchange of an
unknown derivative with a weak limit or a limit of minimizers.
-/
@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace
open scoped Topology
namespace Grassmannian.Optimization.Comparison

variable {M : Type*} [TopologicalSpace M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
local notation "P" => ProbabilityMeasure M
local notation "A" => C(M, ℝ)

def avg (m : P) (F : A) : ℝ := ∫ x, F x ∂m.toMeasure

def momentExp (m : P) (F : A) (t : ℝ) : ℝ := ∫ x, Real.exp (t * F x) ∂m.toMeasure

omit [BorelSpace M] in
theorem avg_bound (m : P) (F : A) : |avg m F| ≤ ‖F‖ := by
  simpa [avg] using norm_integral_le_of_norm_le_const
    (μ := m.toMeasure) (Eventually.of_forall F.norm_coe_le_norm)

theorem exp_bound (m : P) (F : A) (t : ℝ) (ht : |t| * ‖F‖ ≤ 1) :
    momentExp m F t ≤ 1 + t * avg m F + (t * ‖F‖)^2 := by
  have hpt (x : M) : Real.exp (t * F x) ≤ 1 + t * F x + (t * ‖F‖)^2 := by
    have ha : |t * F x| ≤ |t| * ‖F‖ := by
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_left (F.norm_coe_le_norm x) (abs_nonneg _)
    have hp := (abs_le.mp (Real.abs_exp_sub_one_sub_id_le (ha.trans ht))).2
    have hsq : (t * F x)^2 ≤ (t * ‖F‖)^2 := by
      rw [← sq_abs (t * F x), mul_pow t ‖F‖, ← sq_abs t, ← mul_pow]
      exact pow_le_pow_left₀ (abs_nonneg _) ha _
    linarith
  have hc : Continuous (fun x ↦ Real.exp (t * F x)) := by fun_prop
  have hf : Integrable (fun x ↦ t * F x) m.toMeasure :=
    (F.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)).const_mul t
  have he := integral_mono (μ := m.toMeasure)
    (hc.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    (((integrable_const 1).add hf).add (integrable_const ((t * ‖F‖)^2))) hpt
  have hf' : Integrable (fun x ↦ 1 + t * F x) m.toMeasure := (integrable_const 1).add hf
  change _ ≤ ∫ x, 1 + t * F x + (t * ‖F‖)^2 ∂m.toMeasure at he
  rw [integral_add hf' (integrable_const _), integral_add (integrable_const 1) hf,
    integral_const_mul] at he
  simp only [integral_const,probReal_univ,one_smul] at he
  exact he

def majorant (F : A) (t : ℝ) : ℝ := 1 + t * ‖F‖ + (t * ‖F‖)^2

theorem compare_bounds (m p : P) (F : A) {t b : ℝ} (ht : 0 < t) (hs : t * ‖F‖ ≤ 1)
    (hb : 0 < b) (hm : b ≤ momentExp m F (-t)) (hp : 1 ≤ b * momentExp p F t) :
    (majorant F t)⁻¹ ≤ b ∧ b ≤ majorant F t ∧
    avg m F ≤ b * avg p F + t * (1+b) * ‖F‖^2 := by
  have hu := hm.trans (exp_bound m F (-t) (by rwa [abs_neg, abs_of_pos ht]))
  have hv := hp.trans (mul_le_mul_of_nonneg_left
    (exp_bound p F t (by rwa [abs_of_pos ht])) hb.le)
  have hhi : 0 < majorant F t := by unfold majorant; positivity
  refine ⟨?_,?_,?_⟩
  · rw [inv_le_iff_one_le_mul₀ hhi]
    apply hv.trans
    apply mul_le_mul_of_nonneg_left _ hb.le
    unfold majorant
    linarith only [mul_le_mul_of_nonneg_left (abs_le.mp (avg_bound p F)).2 ht.le]
  · unfold majorant
    linarith only [hu, mul_le_mul_of_nonneg_left (abs_le.mp (avg_bound m F)).1 ht.le]
  · apply le_of_mul_le_mul_left _ ht
    linarith only [hu,hv]

variable {t b : ℕ → ℝ} {m p : ℕ → ProbabilityMeasure M}

theorem scales (F : A) (ht : ∀ i, 0 < t i) (ht0 : Tendsto t atTop (𝓝 0))
    (hb : ∀ i, 0 < b i)
    (hm : ∀ i, b i ≤ momentExp (m i) F (-(t i)))
    (hp : ∀ i, 1 ≤ b i * momentExp (p i) F (t i)) :
    Tendsto b atTop (𝓝 1) := by
  have hc : Continuous (majorant F) := by unfold majorant; fun_prop
  have hh : Tendsto (fun i ↦ majorant F (t i)) atTop (𝓝 1) := by
    simpa [majorant,Function.comp_def] using (hc.tendsto 0).comp ht0
  have he : ∀ᶠ i in atTop, t i * ‖F‖ ≤ 1 :=
    (ht0.mul_const ‖F‖).eventually_le_const (by simp)
  have hi : Tendsto (fun i ↦ (majorant F (t i))⁻¹) atTop (𝓝 1) := by
    simpa using hh.inv₀ one_ne_zero
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' hi hh
  · exact he.mono fun i hs ↦ (compare_bounds _ _ F (ht i) hs (hb i) (hm i) (hp i)).1
  · exact he.mono fun i hs ↦ (compare_bounds _ _ F (ht i) hs (hb i) (hm i) (hp i)).2.1

theorem compare_limit (F : A) (ht : ∀ i, 0 < t i) (ht0 : Tendsto t atTop (𝓝 0))
    (hb : ∀ i, 0 < b i)
    (hm : ∀ i, b i ≤ momentExp (m i) F (-(t i)))
    (hp : ∀ i, 1 ≤ b i * momentExp (p i) F (t i))
    {m₀ p₀ : P} (hm0 : Tendsto m atTop (𝓝 m₀)) (hp0 : Tendsto p atTop (𝓝 p₀)) :
    avg m₀ F ≤ avg p₀ F := by
  have hb0 := scales F ht ht0 hb hm hp
  have hc : Continuous (fun v : P ↦ avg v F) :=
    ProbabilityMeasure.continuous_integral_continuousMap F
  have hu : Tendsto (fun i ↦ avg (m i) F) atTop (𝓝 (avg m₀ F)) := (hc.tendsto _).comp hm0
  have hv : Tendsto (fun i ↦ b i * avg (p i) F + t i * (1+b i) * ‖F‖^2)
      atTop (𝓝 (avg p₀ F)) := by
    simpa [Function.comp_def] using (hb0.mul ((hc.tendsto _).comp hp0)).add
      ((ht0.mul (hb0.const_add 1)).mul_const (‖F‖^2))
  apply le_of_tendsto_of_tendsto hu hv
  have he : ∀ᶠ i in atTop, t i * ‖F‖ ≤ 1 :=
    (ht0.mul_const ‖F‖).eventually_le_const (by simp)
  exact he.mono fun i hs ↦ (compare_bounds _ _ F (ht i) hs (hb i) (hm i) (hp i)).2.2

end Grassmannian.Optimization.Comparison

