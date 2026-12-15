module

public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Paper.Definitions.ProjectedEquidistribution
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
import Mathlib.Geometry.Manifold.SmoothApprox
import Grassmannian.Paper.Definitions.Cumulative

/-!
# Smooth tests suffice on the base (`GE-S1-smooth`)

Uniform approximation by smooth real functions (`Mathlib.Geometry.Manifold.SmoothApprox`,
via smooth partitions of unity on a smooth manifold) extends convergence of the
cumulative projected geodesic averages from smooth tests to all continuous tests.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Finset
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

open Bundle Real TauCeti.Manifold

section Helpers

variable {M : Type*} [TopologicalSpace M] [CompactSpace M]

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

/-- Smooth tests determine convergence on any compact smooth manifold.
The constant sequence case gives equality of probabilities. -/
theorem extendSmoothTests {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
    [FiniteDimensional ℝ B] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [T2Space M] [MeasurableSpace M] [BorelSpace M]
    (η : ℕ → ProbabilityMeasure M) (ν : ProbabilityMeasure M)
    (h : ∀ u : M → ℝ, ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ u →
      Tendsto (fun n ↦ ∫ x, u x ∂(η n : Measure M)) atTop (𝓝 (∫ x, u x ∂(ν : Measure M))))
    (f : C(M, ℝ)) :
    Tendsto (fun n ↦ ∫ x, f x ∂(η n : Measure M)) atTop (𝓝 (∫ x, f x ∂(ν : Measure M))) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hδ : 0 < ε / 3 := by positivity
  obtain ⟨u, hu, _⟩ :=
    f.continuous.exists_contMDiff_approx 𝓘(ℝ, B) ⊤ continuous_const (fun _ ↦ hδ)
  let v : C(M, ℝ) := ⟨u, u.contMDiff.continuous⟩
  have hd (m : ProbabilityMeasure M) := probIntegral_dist_le m v f
    (δ := ε / 3) (fun x ↦ (hu x).le)
  have hv := h v (u.contMDiff.of_le (by simp))
  filter_upwards [Metric.tendsto_nhds.mp hv _ hδ] with n hn
  apply lt_of_le_of_lt (dist_triangle4 _ (∫ x, v x ∂(η n : Measure M))
    (∫ x, v x ∂(ν : Measure M)) _)
  rw [dist_comm (∫ x, f x ∂(η n : Measure M))]
  linarith [hd (η n), hd ν]

end Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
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
  let η := cumulative (fun j ↦ (a j).period_pos)
    (fun j ↦ (symmetrizedOrbit g.reverse (a j)).map g.base)
  have avg (f : C(M, ℝ)) (n : ℕ) :
      (∫ x, f x ∂(η n : Measure M)) =
        (∑ j ∈ range (n+1), ∫ t in (0:ℝ)..(a j).period,
          f (g.base (g.flow t (a j).point))) / (∑ j ∈ range (n+1), (a j).period) := by
    simp only [η, integral_cumulative, period_mul_integral_projection g.reverse _ g.base
      g.base_reverse]
  intro f
  change Tendsto (fun n ↦ (∑ j ∈ range (n+1), ∫ t in (0:ℝ)..(a j).period,
    f (g.base (g.flow t (a j).point))) / (∑ j ∈ range (n+1), (a j).period)) _ _
  simp_rw [← avg f]
  apply extendSmoothTests (B := B) η (areaProbability g) _ f
  intro u hu
  let v : C(M, ℝ) := ⟨u, hu.continuous⟩
  change Tendsto (fun n ↦ ∫ x, v x ∂(η n : Measure M)) _ _
  simp_rw [avg v]
  exact h u hu

end Grassmannian.Surfaces
