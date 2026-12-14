module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
import GrassmannianYangyang.Frozen.Paper.Proposition35
import GrassmannianYangyang.Frozen.Paper.UniquenessGdelta
import GrassmannianYangyang.Frozen.Paper.ProjectUnique
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Theorem 1.3: Generic rigidity and base-to-line equidistribution (`GE-T1.3`)

Assembles `GE-P3.5` (`proposition35`), `GE-S3-Gdelta` (`uniquenessGdelta`), and
`GE-S3-project` (`projectUnique`) on the conjugate-point locus `C`, using a
continuous weak-convergence metric on probability measures over a compact
metrizable reference unit sphere.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology BoundedContinuousFunction
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

/-- Integration against a probability measure is continuous on `C(Y, ℝ)` for compact `Y`. -/
private theorem continuous_integral_continuousMap {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    [MeasurableSpace Y] [BorelSpace Y] (μ : ProbabilityMeasure Y) :
    Continuous (fun f : C(Y, ℝ) ↦ ∫ x, f x ∂(μ : Measure Y)) := by
  rw [Metric.continuous_iff]
  intro f ε hε
  refine ⟨ε, hε, fun f' hf' ↦ ?_⟩
  rw [Real.dist_eq, ← integral_sub
    (f'.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    (f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))]
  have h1 : ‖∫ x, (f' x - f x) ∂(μ : Measure Y)‖ ≤ ‖f' - f‖ := by
    simpa [Measure.real, measure_univ] using
      norm_integral_le_of_norm_le_const (μ := (μ : Measure Y)) (C := ‖f' - f‖)
        (ae_of_all _ fun x ↦ ContinuousMap.norm_coe_le_norm (f' - f) x)
  rw [Real.norm_eq_abs] at h1
  exact h1.trans_lt (by simpa [dist_eq_norm] using hf')

/-- Step 1: any compact second-countable Hausdorff space admits a continuous metric on its
probability measures constructed from a countable dense sequence of continuous functions. -/
private theorem exists_weak_metric {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    [T2Space Y] [SecondCountableTopology Y] [MeasurableSpace Y] [BorelSpace Y] :
    ∃ d : ProbabilityMeasure Y → ProbabilityMeasure Y → ℝ,
      Continuous (Function.uncurry d) ∧
      (∀ u v, 0 ≤ d u v ∧ (d u v = 0 ↔ u = v)) ∧
      (∀ u v, d u v = d v u) ∧
      (∀ u v w, d u w ≤ d u v + d v w) := by
  let _ : TopologicalSpace.MetrizableSpace Y :=
    TopologicalSpace.metrizableSpace_of_t3_secondCountable Y
  let _ : MetricSpace Y := TopologicalSpace.metrizableSpaceMetric Y
  obtain ⟨h, hh⟩ := TopologicalSpace.exists_dense_seq C(Y, ℝ)
  let g : ℕ → Y →ᵇ ℝ := fun j ↦
    BoundedContinuousFunction.mkOfCompact ((1 / (1 + ‖h j‖)) • h j)
  have hg_norm (j : ℕ) : ‖g j‖ ≤ 1 := by
    refine (BoundedContinuousFunction.norm_le zero_le_one).mpr fun x ↦ ?_
    change |(1 / (1 + ‖h j‖)) * h j x| ≤ 1
    rw [abs_mul, abs_of_nonneg (by positivity), one_div, inv_mul_le_iff₀ (by positivity)]
    have hx : |h j x| ≤ ‖h j‖ := by simpa using ContinuousMap.norm_coe_le_norm (h j) x
    linarith [norm_nonneg (h j)]
  have hterm_le (j : ℕ) (u v : ProbabilityMeasure Y) :
      |∫ x, g j x ∂(u : Measure Y) - ∫ x, g j x ∂(v : Measure Y)| ≤ 2 := by
    have hbd (μ : ProbabilityMeasure Y) : |∫ x, g j x ∂(μ : Measure Y)| ≤ 1 := by
      have h1 : ‖∫ x, g j x ∂(μ : Measure Y)‖ ≤ ‖g j‖ := by
        simpa [Measure.real, measure_univ] using
          norm_integral_le_of_norm_le_const (μ := (μ : Measure Y)) (C := ‖g j‖)
            (ae_of_all _ fun x ↦ (g j).norm_coe_le_norm x)
      exact (Real.norm_eq_abs _ ▸ h1).trans (hg_norm j)
    have htri := abs_sub (∫ x, g j x ∂(u : Measure Y)) (∫ x, g j x ∂(v : Measure Y))
    linarith [hbd u, hbd v]
  let w : ℕ → ℝ := fun j ↦ (1 / 2 : ℝ) ^ (j + 1)
  have hw_pos (j : ℕ) : 0 < w j := by dsimp only [w]; positivity
  have hw_sum : Summable (fun j ↦ w j * 2) := by
    have h1 : Summable (fun j : ℕ ↦ (1 / 2 : ℝ) ^ j) :=
      summable_geometric_of_lt_one (by norm_num) (by norm_num)
    exact ((h1.mul_left (1 / 2 : ℝ)).mul_right 2).congr fun j ↦ by
      simp [w, pow_succ', mul_assoc]
  let d : ProbabilityMeasure Y → ProbabilityMeasure Y → ℝ := fun u v ↦
    ∑' j : ℕ, w j * |∫ x, g j x ∂(u : Measure Y) - ∫ x, g j x ∂(v : Measure Y)|
  have hd_sum (u v : ProbabilityMeasure Y) :
      Summable (fun j ↦ w j * |∫ x, g j x ∂(u : Measure Y) - ∫ x, g j x ∂(v : Measure Y)|) :=
    Summable.of_nonneg_of_le (fun j ↦ mul_nonneg (hw_pos j).le (abs_nonneg _))
      (fun j ↦ mul_le_mul_of_nonneg_left (hterm_le j u v) (hw_pos j).le) hw_sum
  refine ⟨d, ?_, ?_, ?_, ?_⟩
  · refine continuous_tsum (fun j ↦ ?_) hw_sum fun j p ↦ ?_
    · have hI : Continuous (fun μ : ProbabilityMeasure Y ↦ ∫ x, g j x ∂(μ : Measure Y)) :=
        ProbabilityMeasure.continuous_integral_boundedContinuousFunction (g j)
      exact continuous_const.mul ((hI.comp continuous_fst).sub (hI.comp continuous_snd)).abs
    · rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (hw_pos j).le (abs_nonneg _))]
      exact mul_le_mul_of_nonneg_left (hterm_le j p.1 p.2) (hw_pos j).le
  · intro u v
    refine ⟨tsum_nonneg fun j ↦ mul_nonneg (hw_pos j).le (abs_nonneg _),
      ⟨fun h0 ↦ ?_, fun heq ↦ ?_⟩⟩
    · have hall : ∀ j : ℕ, ∫ x, g j x ∂(u : Measure Y) = ∫ x, g j x ∂(v : Measure Y) := by
        intro j
        have hle : w j * |∫ x, g j x ∂(u : Measure Y) - ∫ x, g j x ∂(v : Measure Y)| ≤ 0 :=
          ((hd_sum u v).le_tsum j (fun k _ ↦ mul_nonneg (hw_pos k).le (abs_nonneg _))).trans_eq h0
        have hj : w j * |∫ x, g j x ∂(u : Measure Y) - ∫ x, g j x ∂(v : Measure Y)| = 0 :=
          le_antisymm hle (mul_nonneg (hw_pos j).le (abs_nonneg _))
        have habs : |∫ x, g j x ∂(u : Measure Y) - ∫ x, g j x ∂(v : Measure Y)| = 0 :=
          (mul_eq_zero.mp hj).resolve_left (hw_pos j).ne'
        exact sub_eq_zero.mp (abs_eq_zero.mp habs)
      have hh_eq : ∀ j : ℕ, ∫ x, h j x ∂(u : Measure Y) = ∫ x, h j x ∂(v : Measure Y) := by
        intro j
        have hj := hall j
        have hc : (1 / (1 + ‖h j‖) : ℝ) ≠ 0 := by positivity
        have hu' : ∫ x, g j x ∂(u : Measure Y) =
            (1 / (1 + ‖h j‖)) * ∫ x, h j x ∂(u : Measure Y) := by
          simpa [g, smul_eq_mul] using
            integral_const_mul (1 / (1 + ‖h j‖)) (fun x ↦ h j x) (μ := (u : Measure Y))
        have hv' : ∫ x, g j x ∂(v : Measure Y) =
            (1 / (1 + ‖h j‖)) * ∫ x, h j x ∂(v : Measure Y) := by
          simpa [g, smul_eq_mul] using
            integral_const_mul (1 / (1 + ‖h j‖)) (fun x ↦ h j x) (μ := (v : Measure Y))
        rw [hu', hv'] at hj
        exact mul_left_cancel₀ hc hj
      have hall_C : ∀ f : C(Y, ℝ), ∫ x, f x ∂(u : Measure Y) = ∫ x, f x ∂(v : Measure Y) := by
        have hEq := hh.equalizer (continuous_integral_continuousMap u)
          (continuous_integral_continuousMap v) (funext hh_eq)
        exact fun f ↦ congrFun hEq f
      have hfm : u.toFiniteMeasure = v.toFiniteMeasure :=
        FiniteMeasure.ext_of_forall_integral_eq fun f ↦ hall_C f.toContinuousMap
      exact ProbabilityMeasure.toMeasure_injective (congrArg FiniteMeasure.toMeasure hfm)
    · subst heq; simp [d]
  · intro u v
    exact tsum_congr fun j ↦ by rw [abs_sub_comm]
  · intro u v w'
    calc d u w'
        ≤ ∑' j : ℕ, (w j * |∫ x, g j x ∂(u : Measure Y) - ∫ x, g j x ∂(v : Measure Y)| +
            w j * |∫ x, g j x ∂(v : Measure Y) - ∫ x, g j x ∂(w' : Measure Y)|) :=
          Summable.tsum_le_tsum (fun j ↦ by
            rw [← mul_add]
            exact mul_le_mul_of_nonneg_left (abs_sub_le _ _ _) (hw_pos j).le)
            (hd_sum u w') ((hd_sum u v).add (hd_sum v w'))
      _ = d u v + d v w' := Summable.tsum_add (hd_sum u v) (hd_sum v w')

/-- Theorem 1.3, §1, lines 97–102, rigidity and the base-to-line implication.
Proved by assembling `GE-P3.5` (`proposition35`), `GE-S3-Gdelta` (`uniquenessGdelta`),
and `GE-S3-project` (`projectUnique`). -/
public theorem theorem13
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    ∀ᶠ g : ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ in
      residual (↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ),
      admissible g.val = {liouville g.val} ∧
        ∀ γ : ℕ → MarkedOrbit g.val,
          ProjectedEquidistributed γ (baseProjection g.val) (areaProbability g.val) →
          ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val) := by
  by_cases hne : Nonempty ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ
  · obtain ⟨r⟩ := hne
    let _ : CompactSpace (UnitSphere r.val) := r.val.sphere_compact
    obtain ⟨d, hc, hz, hs, ht⟩ := exists_weak_metric (Y := UnitSphere r.val)
    have hG : IsGδ {h : SmoothMetric B M | admissible h = {liouville h}} :=
      (uniquenessGdelta r.val d hc hz hs ht).2.2
    have hG_sub : IsGδ {g : ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ |
        admissible g.val = {liouville g.val}} :=
      hG.preimage continuous_subtypeVal
    have hres : ∀ᶠ g : ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ in
        residual (↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ),
        admissible g.val = {liouville g.val} := by
      obtain ⟨T, hTopen, hTcnt, hTeq⟩ := hG_sub
      change {g : ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ |
        admissible g.val = {liouville g.val}} ∈ residual _
      rw [hTeq]
      exact (countable_sInter_mem hTcnt).mpr fun t ht ↦
        residual_of_dense_open (hTopen t ht)
          (proposition35.mono (hTeq ▸ sInter_subset_of_mem ht))
    filter_upwards [hres] with g hg
    exact ⟨hg, fun γ hγ ↦ (projectUnique g.val hg γ hγ).2⟩
  · exact Filter.Eventually.of_forall fun g ↦ (hne ⟨g⟩).elim

end GrassmannianYangyang.Provider
