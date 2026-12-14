module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import Mathlib.Geometry.Manifold.SmoothApprox

/-!
# Smooth tests suffice on the base (`GE-S1-smooth`)

Uniform approximation by smooth real functions (`Mathlib.Geometry.Manifold.SmoothApprox`,
via smooth partitions of unity on a smooth manifold) extends convergence of the
cumulative projected geodesic averages from smooth tests to all continuous tests.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Finset
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open Bundle Real TauCeti.Manifold

section Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

/-- Step 1 helper: for two continuous real tests within uniform distance `δ`, each
cumulative period-weighted orbit average differs by at most `δ`. -/
private theorem cumulativeAvg_dist_le (g : SmoothMetric B M) (a : ℕ → MarkedOrbit g)
    (f h : C(M, ℝ)) {δ : ℝ} (hfh : ∀ x : M, dist (f x) (h x) ≤ δ) (n : ℕ) :
    dist
      ((∑ j ∈ Finset.range (n + 1), ∫ t in (0 : ℝ)..(a j).period,
        f (baseProjection g (geodesicFlow g t (a j).point))) /
        (∑ j ∈ Finset.range (n + 1), (a j).period))
      ((∑ j ∈ Finset.range (n + 1), ∫ t in (0 : ℝ)..(a j).period,
        h (baseProjection g (geodesicFlow g t (a j).point))) /
        (∑ j ∈ Finset.range (n + 1), (a j).period)) ≤ δ := by
  let D : ℝ := ∑ j ∈ Finset.range (n + 1), (a j).period
  have hD_pos : 0 < D :=
    Finset.sum_pos (fun j _ ↦ (a j).period_pos) ⟨0, Finset.mem_range.mpr (Nat.succ_pos n)⟩
  have hterm (j : ℕ) :
      |(∫ t in (0 : ℝ)..(a j).period, f (baseProjection g (geodesicFlow g t (a j).point))) -
       (∫ t in (0 : ℝ)..(a j).period, h (baseProjection g (geodesicFlow g t (a j).point)))| ≤
        δ * (a j).period := by
    have hcont_orb : Continuous (fun t : ℝ ↦ baseProjection g (geodesicFlow g t (a j).point)) :=
      (baseProjection g).continuous.comp
        ((geodesicFlow g).continuous continuous_id continuous_const)
    have hf_int : IntervalIntegrable
        (fun t : ℝ ↦ f (baseProjection g (geodesicFlow g t (a j).point))) volume 0 (a j).period :=
      (f.continuous.comp hcont_orb).intervalIntegrable _ _
    have hh_int : IntervalIntegrable
        (fun t : ℝ ↦ h (baseProjection g (geodesicFlow g t (a j).point))) volume 0 (a j).period :=
      (h.continuous.comp hcont_orb).intervalIntegrable _ _
    rw [← intervalIntegral.integral_sub hf_int hh_int, ← Real.norm_eq_abs]
    have hle := intervalIntegral.norm_integral_le_of_norm_le_const
      (a := (0 : ℝ)) (b := (a j).period)
      (f := fun t : ℝ ↦
        f (baseProjection g (geodesicFlow g t (a j).point)) -
        h (baseProjection g (geodesicFlow g t (a j).point)))
      (C := δ) (fun t _ ↦ by
        rw [Real.norm_eq_abs, ← Real.dist_eq]
        exact hfh _)
    simpa only [sub_zero, abs_of_pos (a j).period_pos] using hle
  rw [Real.dist_eq, ← sub_div, ← Finset.sum_sub_distrib, abs_div, abs_of_pos hD_pos,
    div_le_iff₀ hD_pos]
  calc
    |∑ j ∈ Finset.range (n + 1),
        ((∫ t in (0 : ℝ)..(a j).period, f (baseProjection g (geodesicFlow g t (a j).point))) -
         (∫ t in (0 : ℝ)..(a j).period, h (baseProjection g (geodesicFlow g t (a j).point))))|
      ≤ ∑ j ∈ Finset.range (n + 1),
          |(∫ t in (0 : ℝ)..(a j).period, f (baseProjection g (geodesicFlow g t (a j).point))) -
           (∫ t in (0 : ℝ)..(a j).period, h (baseProjection g (geodesicFlow g t (a j).point)))| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j ∈ Finset.range (n + 1), δ * (a j).period :=
        Finset.sum_le_sum fun j _ ↦ hterm j
    _ = δ * D := by rw [← Finset.mul_sum]

omit [T2Space M] in
/-- Step 1 helper: integrating against a probability measure is 1-Lipschitz for the
uniform norm on `C(M, ℝ)`. -/
private theorem probIntegral_dist_le [MeasurableSpace M] [BorelSpace M]
    (m : ProbabilityMeasure M) (f h : C(M, ℝ)) {δ : ℝ}
    (hfh : ∀ x : M, dist (f x) (h x) ≤ δ) :
    dist (∫ x, f x ∂(m : Measure M)) (∫ x, h x ∂(m : Measure M)) ≤ δ := by
  have hf_int : Integrable f (m : Measure M) :=
    f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hh_int : Integrable h (m : Measure M) :=
    h.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  rw [dist_eq_norm, ← integral_sub hf_int hh_int]
  have hbound : ∀ᵐ x ∂(m : Measure M), ‖f x - h x‖ ≤ δ :=
    Eventually.of_forall fun x ↦ by simpa only [dist_eq_norm] using hfh x
  simpa only [probReal_univ, mul_one] using norm_integral_le_of_norm_le_const hbound

end Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M) (a : ℕ → MarkedOrbit g)
local notation "IB" => 𝓘(ℝ, B)

/-- GE-S1-smooth. Preserve the sequence under uniform approximation. -/
theorem extendTests
    (h : ∀ f : M → ℝ, ContMDiff IB 𝓘(ℝ) ∞ f →
      Tendsto (fun n : ℕ ↦
        (∑ j ∈ Finset.range (n+1), ∫ t in (0:ℝ)..(a j).period,
          f (baseProjection g (geodesicFlow g t (a j).point))) /
          (∑ j ∈ Finset.range (n+1), (a j).period)) atTop
        (𝓝 (∫ x, f x ∂(areaProbability g : Measure M)))) :
    ProjectedEquidistributed a (baseProjection g) (areaProbability g) := by
  have _ : Fact (finrank ℝ B = 2) := inferInstance
  have _ : SecondCountableTopology M := inferInstance
  intro f
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hδ : 0 < ε / 3 := by positivity
  obtain ⟨u, hu_dist, _⟩ :=
    f.continuous.exists_contMDiff_approx IB ⊤ continuous_const (fun _ ↦ hδ)
  have hu_smooth : ContMDiff IB 𝓘(ℝ) ∞ (u : M → ℝ) := u.contMDiff.of_le (by simp)
  let uC : C(M, ℝ) := ⟨u, hu_smooth.continuous⟩
  have hfu : ∀ x : M, dist (f x) (uC x) ≤ ε / 3 := fun x ↦
    (dist_comm (f x) (u x)).trans_le (hu_dist x).le
  have huf : ∀ x : M, dist (uC x) (f x) ≤ ε / 3 := fun x ↦ (hu_dist x).le
  have hlim := Metric.tendsto_nhds.mp (h u hu_smooth) (ε / 3) hδ
  filter_upwards [hlim] with n hn
  have h1 := cumulativeAvg_dist_le g a f uC hfu n
  have h2 := probIntegral_dist_le (areaProbability g) uC f huf
  have hn' : dist
      ((∑ j ∈ Finset.range (n + 1), ∫ t in (0 : ℝ)..(a j).period,
        uC (baseProjection g (geodesicFlow g t (a j).point))) /
        (∑ j ∈ Finset.range (n + 1), (a j).period))
      (∫ x, uC x ∂(areaProbability g : Measure M)) < ε / 3 := hn
  have htri := dist_triangle4
    ((∑ j ∈ Finset.range (n + 1), ∫ t in (0 : ℝ)..(a j).period,
      f (baseProjection g (geodesicFlow g t (a j).point))) /
      (∑ j ∈ Finset.range (n + 1), (a j).period))
    ((∑ j ∈ Finset.range (n + 1), ∫ t in (0 : ℝ)..(a j).period,
      uC (baseProjection g (geodesicFlow g t (a j).point))) /
      (∑ j ∈ Finset.range (n + 1), (a j).period))
    (∫ x, uC x ∂(areaProbability g : Measure M))
    (∫ x, f x ∂(areaProbability g : Measure M))
  linarith

end GrassmannianYangyang.Provider
