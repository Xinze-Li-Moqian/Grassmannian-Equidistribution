module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Analysis.Convex.Integral
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Topology.Algebra.Order.Field

@[expose] public noncomputable section

open MeasureTheory Filter Set
open scoped Topology

namespace GrassmannianYangyang.Provider

/-- The error in rounding each nonnegative weight up is bounded by one count. -/
private theorem tendsto_ceil_mul_div (p : ℝ) (hp : 0 ≤ p) :
    Tendsto (fun m : ℕ ↦ (⌈(m : ℝ) * p⌉₊ : ℝ) / m) atTop (𝓝 p) := by
  let error (m : ℕ) : ℝ := (⌈(m : ℝ) * p⌉₊ : ℝ) - m * p
  have h₀ (m : ℕ) : 0 ≤ error m := sub_nonneg.mpr (Nat.le_ceil _)
  have h₁ (m : ℕ) : error m ≤ 1 := by
    dsimp [error]
    linarith [Nat.ceil_lt_add_one (mul_nonneg (Nat.cast_nonneg m) hp)]
  have hsmall : Tendsto (fun m : ℕ ↦ error m / m) atTop (𝓝 0) :=
    tendsto_bdd_div_atTop_nhds_zero (.of_forall h₀) (.of_forall h₁) tendsto_natCast_atTop_atTop
  have hlim := hsmall.const_add p
  rw [add_zero] at hlim
  apply hlim.congr'
  filter_upwards [eventually_ge_atTop (1 : ℕ)] with m hm
  have hm₀ : (m : ℝ) ≠ 0 := by positivity
  dsimp [error]
  field_simp
  ring

/-- Round the coefficients of a finite convex sum and repeat each point by its count. -/
private theorem approximate_convex_sum {X E ι : Type*} [Fintype ι] [NormedAddCommGroup E]
    [NormedSpace ℝ E] (u : X → E) (x : ι → X) (p : ι → ℝ)
    (hp : ∀ i, 0 ≤ p i) (hsum : ∑ i, p i = 1) (ε : ℝ) (he : 0 < ε) :
    ∃ k : ℕ, 3 ≤ k ∧ ∃ a : Fin k → X,
      dist ((k : ℝ)⁻¹ • ∑ j, u (a j)) (∑ i, p i • u (x i)) < ε := by
  classical
  let count (m : ℕ) (i : ι) := ⌈(m : ℝ) * p i⌉₊
  let total (m : ℕ) := ∑ i, count m i
  let weight (m : ℕ) (i : ι) : ℝ := (count m i : ℝ) / m
  have hweight (i : ι) : Tendsto (fun m ↦ weight m i) atTop (𝓝 (p i)) :=
    tendsto_ceil_mul_div (p i) (hp i)
  have hden : Tendsto (fun m ↦ ∑ i, weight m i) atTop (𝓝 (1 : ℝ)) := by
    rw [← hsum]
    exact tendsto_finsetSum _ fun i _ ↦ hweight i
  have hnum : Tendsto (fun m ↦ ∑ i, weight m i • u (x i)) atTop
      (𝓝 (∑ i, p i • u (x i))) :=
    tendsto_finsetSum _ fun i _ ↦ (hweight i).smul_const _
  have havg : Tendsto (fun m ↦ (∑ i, weight m i)⁻¹ • ∑ i, weight m i • u (x i)) atTop
      (𝓝 (∑ i, p i • u (x i))) := by
    simpa using (hden.inv₀ one_ne_zero).smul hnum
  have hnear := (Metric.tendsto_nhds.mp havg) ε he
  obtain ⟨m, hm⟩ := (hnear.and (eventually_ge_atTop (3 : ℕ))).exists
  have hm_le : m ≤ total m := by
    exact_mod_cast (calc
      (m : ℝ) = ∑ i, (m : ℝ) * p i := by rw [← Finset.mul_sum, hsum, mul_one]
      _ ≤ ∑ i, (count m i : ℝ) := Finset.sum_le_sum fun i _ ↦ Nat.le_ceil _
      _ = (total m : ℝ) := by simp [total])
  have hm₀ : (m : ℝ) ≠ 0 := by have := hm.2; positivity
  have ht₀ : (total m : ℝ) ≠ 0 := by have := hm.2.trans hm_le; positivity
  let e : (Σ i, Fin (count m i)) ≃ Fin (total m) :=
    Fintype.equivFinOfCardEq (by simp [total])
  let a (j : Fin (total m)) := x (e.symm j).1
  have hsample : ∑ j, u (a j) = ∑ i, (count m i : ℝ) • u (x i) := by
    rw [← e.sum_comp fun j ↦ u (a j), Fintype.sum_sigma]
    simp [a, ← Nat.cast_smul_eq_nsmul ℝ]
  refine ⟨total m, hm.2.trans hm_le, a, ?_⟩
  rw [hsample]
  convert hm.1 using 2
  have hsum' : ∑ i, weight m i = (total m : ℝ) / m := by
    simp [weight, total, Finset.sum_div]
  have hsum'' : (∑ i, weight m i • u (x i)) =
      (m : ℝ)⁻¹ • ∑ i, (count m i : ℝ) • u (x i) := by
    simp only [weight, Finset.smul_sum, smul_smul, div_eq_mul_inv]
    simp only [mul_comm]
  rw [hsum', hsum'', smul_smul]
  congr 1
  field_simp

/-- Approximate a vector integral in the closed convex hull of the integrand's range. -/
private theorem approximate_integral {X E : Type*} [MeasurableSpace X] {μ : Measure X}
    [IsProbabilityMeasure μ] [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {u : X → E} (hu : Integrable u μ) (ε : ℝ) (he : 0 < ε) :
    ∃ k : ℕ, 3 ≤ k ∧ ∃ a : Fin k → X,
      dist ((k : ℝ)⁻¹ • ∑ j, u (a j)) (∫ x, u x ∂μ) < ε := by
  have hmem : (∫ x, u x ∂μ) ∈ closure (convexHull ℝ (range u)) :=
    (convex_convexHull ℝ _).closure.integral_mem isClosed_closure
      (.of_forall fun x ↦ subset_closure (subset_convexHull ℝ _ (mem_range_self x))) hu
  obtain ⟨z, hz, hdist⟩ := Metric.mem_closure_iff.mp hmem (ε / 2) (by positivity)
  obtain ⟨ι, _, p, v, hp, hsum, hv, hvz⟩ := mem_convexHull_iff_exists_fintype.mp hz
  choose x hx using hv
  rw [← hvz, ← show u ∘ x = v from funext hx] at hdist
  obtain ⟨k, hk, a, ha⟩ := approximate_convex_sum u x p hp hsum (ε / 2) (by positivity)
  refine ⟨k, hk, a, (dist_triangle _ (∑ i, p i • u (x i)) _).trans_lt ?_⟩
  rw [dist_comm] at hdist
  change dist (∑ i, p i • u (x i)) (∫ x, u x ∂μ) < ε / 2 at hdist
  linarith

section BlockIntegrals

variable {X : Type*} [MetricSpace X] [CompactSpace X]

private theorem continuous_block (ψ : Flow ℝ X) (f : C(X, ℝ)) (L : ℝ) (hL : 0 < L) :
    Continuous (fun x ↦ (∫ t in (0 : ℝ)..L, f (ψ t x)) / L) := by
  simp_rw [intervalIntegral.integral_of_le hL.le, ← integral_Icc_eq_integral_Ioc]
  apply Continuous.div_const
  exact continuous_parametric_integral_of_continuous (f := fun x t ↦ f (ψ t x))
    (f.continuous.comp (ψ.continuous continuous_snd continuous_fst)) isCompact_Icc

variable [MeasurableSpace X] [BorelSpace X]

private theorem integral_block (ψ : Flow ℝ X) (ν : ProbabilityMeasure X)
    (hinv : ∀ t : ℝ, ν.map (ψ t) = ν) (f : C(X, ℝ)) (L : ℝ) (hL : 0 < L) :
    (∫ x, (∫ t in (0 : ℝ)..L, f (ψ t x)) / L ∂(ν : Measure X)) =
      ∫ x, f x ∂(ν : Measure X) := by
  have hmap (t : ℝ) : Measure.map (ψ t) (ν : Measure X) = (ν : Measure X) := by
    rw [← ν.toMeasure_map, hinv t]
  have htime (t : ℝ) :
      (∫ x, f (ψ t x) ∂(ν : Measure X)) = ∫ x, f x ∂(ν : Measure X) := by
    rw [← integral_map (ψ.continuous_toFun t).measurable.aemeasurable
      f.continuous.aestronglyMeasurable, hmap t]
  have hcts : Continuous (fun z : ℝ × X ↦ f (ψ z.1 z.2)) :=
    f.continuous.comp (ψ.continuous continuous_fst continuous_snd)
  let _ : IsFiniteMeasure (volume.restrict (uIoc (0 : ℝ) L)) :=
    isFiniteMeasure_restrict.mpr (by simp [Real.volume_uIoc])
  have hprod : Integrable (fun z : ℝ × X ↦ f (ψ z.1 z.2))
      ((volume.restrict (uIoc (0 : ℝ) L)).prod (ν : Measure X)) :=
    Integrable.of_bound hcts.aestronglyMeasurable ‖f‖
      (.of_forall fun z ↦ f.norm_coe_le_norm (ψ z.1 z.2))
  rw [integral_div, ← intervalIntegral_integral_swap hprod]
  simp_rw [htime]
  rw [intervalIntegral.integral_const, sub_zero, smul_eq_mul]
  field_simp

end BlockIntegrals

variable {X : Type*} [MetricSpace X] [CompactSpace X] (ψ : Flow ℝ X)
variable [MeasurableSpace X] [BorelSpace X]

/-- Approximate invariant integrals by one common empirical family of orbit blocks. -/
theorem orbitBlocks
    (ν : ProbabilityMeasure X) (hinv : ∀ t : ℝ, ν.map (ψ t) = ν)
    {n : ℕ} (f : Fin n → C(X, ℝ)) (L ε : ℝ) (hl : 0 < L) (he : 0 < ε) :
    ∃ k : ℕ, 3 ≤ k ∧ ∃ a : Fin k → X,
      ∀ i : Fin n, |(∑ j, (∫ t in (0 : ℝ)..L, f i (ψ t (a j))) / L) / k -
        ∫ x, f i x ∂(ν : Measure X)| < ε := by
  let u (x : X) (i : Fin n) := (∫ t in (0 : ℝ)..L, f i (ψ t x)) / L
  have hc : Continuous u := continuous_pi fun i ↦ continuous_block ψ (f i) L hl
  have hi : Integrable u (ν : Measure X) := hc.integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace u)
  obtain ⟨k, hk, a, ha⟩ := approximate_integral hi ε he
  refine ⟨k, hk, a, fun i ↦ ?_⟩
  let ev : (Fin n → ℝ) →L[ℝ] ℝ := ContinuousLinearMap.proj i
  have hev : (∫ x, u x ∂(ν : Measure X)) i = ∫ x, f i x ∂(ν : Measure X) := by
    change ev (∫ x, u x ∂(ν : Measure X)) = _
    rw [← ev.integral_comp_comm hi]
    exact integral_block ψ ν hinv (f i) L hl
  have hcoord := norm_le_pi_norm
    ((k : ℝ)⁻¹ • ∑ j, u (a j) - ∫ x, u x ∂(ν : Measure X)) i
  simp only [Pi.sub_apply, Pi.smul_apply, Finset.sum_apply, smul_eq_mul, hev] at hcoord
  rw [dist_eq_norm] at ha
  apply lt_of_le_of_lt _ ha
  simpa [u, hev, Pi.smul_apply, Finset.sum_apply, div_eq_mul_inv, mul_comm] using hcoord

end GrassmannianYangyang.Provider
