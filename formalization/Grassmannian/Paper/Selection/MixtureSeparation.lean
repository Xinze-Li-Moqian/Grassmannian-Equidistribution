module

public import Grassmannian.MeasureTheory.InvariantMeasures.Separation
public import Grassmannian.MeasureTheory.OrbitalMeasures.Orbital
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
import all Grassmannian.Paper.Preliminaries.ExtendTests
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.MeasureTheory.Measure.Prokhorov

/-!
# A single scalar test at a time

A different periodic trajectory may be used for every test and tolerance. The candidate
invariant law is supported in the closure of the periodic vectors, with no condition on
its ergodic decomposition or the degeneracy of the trajectories.
-/

@[expose] public noncomputable section

open Filter MeasureTheory Set
open scoped ContDiff Manifold Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]

/-- One upper estimate per smooth real test. Negating the test reverses the estimate. -/
def SingleTestUpper (g : SmoothMetric B M) : Prop :=
  ∀ f : M → ℝ, ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ f → ∀ ε : ℝ, 0 < ε →
    ∃ γ : g.flow.PeriodicTrajectory, (∫ x, f x ∂(g.areaProbability : Measure M)) ≤
      (∫ t in (0 : ℝ)..γ.period, f (g.base (g.flow t γ.point))) / γ.period + ε

/-- A cumulative arclength limit supplies the estimate by one of its summands. -/
theorem singleTestUpper_of_sequence (g : SmoothMetric B M)
    (h : ∃ γ : ℕ → g.flow.PeriodicTrajectory,
      ∀ f : M → ℝ, ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ f →
        Tendsto (fun n ↦ (∑ j ∈ Finset.range (n + 1), ∫ t in (0 : ℝ)..(γ j).period,
          f (g.base (g.flow t (γ j).point))) / (∑ j ∈ Finset.range (n + 1), (γ j).period))
          atTop (𝓝 (∫ x, f x ∂(g.areaProbability : Measure M)))) :
    SingleTestUpper g := by
  obtain ⟨γ, hγ⟩ := h
  intro f hf ε hε
  let a := ∫ x, f x ∂(g.areaProbability : Measure M)
  obtain ⟨n, hn⟩ := ((hγ f hf).eventually (lt_mem_nhds (sub_lt_self a hε))).exists
  have hd : 0 < ∑ j ∈ Finset.range (n + 1), (γ j).period :=
    Finset.sum_pos (fun j _ ↦ (γ j).period_pos) ⟨n, Finset.mem_range.mpr (Nat.lt_succ_self n)⟩
  apply (lt_div_iff₀ hd).mp at hn
  rw [Finset.mul_sum] at hn
  by_contra! hnot
  apply hn.not_ge
  apply Finset.sum_le_sum
  intro j _
  exact (div_le_iff₀ (γ j).period_pos).mp (le_sub_iff_add_le.mpr (hnot (γ j)).le)

variable [SecondCountableTopology M]

omit [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
private theorem supported_periodic_orbit (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory) :
    symmetrizedOrbit g.reverse γ ∈ invariantSupported g.flow g.reverse
      (closure {p | ∃ T : ℝ, 0 < T ∧ g.flow T p = p}) := by
  refine ⟨symmetrizedOrbit_flow g.reverse γ g.flow_reverse,
    symmetrizedOrbit_reversal g.reverse γ g.reverse_involutive, ?_⟩
  apply (support_subset_iff_integrals_vanish isClosed_closure _).mpr
  intro F hF
  have hp (t : ℝ) : g.flow γ.period (g.flow t γ.point) = g.flow t γ.point := by
    rw [← g.flow.map_add, add_comm, g.flow.map_add, γ.apply_period]
  have hn (t : ℝ) : g.flow (-γ.period) (g.flow t γ.point) = g.flow t γ.point :=
    (congrArg (g.flow (-γ.period)) (hp t).symm).trans (by
      rw [← g.flow.map_add, neg_add_cancel, Flow.map_zero_apply])
  have h₁ (t : ℝ) : F (g.flow t γ.point) = 0 :=
    hF (subset_closure ⟨γ.period, γ.period_pos, hp t⟩)
  have h₂ (t : ℝ) : F (g.reverse (g.flow t γ.point)) = 0 :=
    hF (subset_closure ⟨γ.period, γ.period_pos, by rw [g.flow_reverse, hn]⟩)
  simp only [integral_symmetrizedOrbit, h₁, h₂, intervalIntegral.integral_zero, add_zero, zero_div]

/-- Separation is applied to continuous tests after a uniform approximation by smooth
ones. Symmetrization leaves the projected averages unchanged. -/
theorem SingleTestUpper.exists_admissible {g : SmoothMetric B M} (h : SingleTestUpper g) :
    ∃ μ ∈ g.admissible, μ.toMeasure.support ⊆ closure {p | ∃ T : ℝ, 0 < T ∧ g.flow T p = p} := by
  apply exists_admissible_of_single_test (φ := g.flow) (R := g.reverse) (π := g.base)
    (area := g.areaProbability) isClosed_closure
  intro H ε hε
  have hδ : 0 < ε / 3 := by positivity
  obtain ⟨f, hdist, -⟩ := H.continuous.exists_contMDiff_approx 𝓘(ℝ,B) ⊤
    continuous_const (fun _ ↦ hδ)
  obtain ⟨γ, hγ⟩ := h f (f.contMDiff.of_le (by simp)) _ hδ
  let μ := symmetrizedOrbit g.reverse γ
  let F : C(M, ℝ) := ⟨f, f.contMDiff.continuous⟩
  refine ⟨μ, supported_periodic_orbit g γ, ?_⟩
  have hbound : ∀ x, dist (F x) (H x) ≤ ε / 3 := fun x ↦ (hdist x).le
  have h₁ := probIntegral_dist_le g.areaProbability F H hbound
  have h₂ := probIntegral_dist_le (μ.map g.base) F H hbound
  have he : (∫ t in (0 : ℝ)..γ.period, F (g.base (g.flow t γ.point))) / γ.period =
      ∫ x, F x ∂(μ.map g.base).toMeasure :=
    (div_eq_iff γ.period_pos.ne').mpr ((period_mul_integral_projection g.reverse γ g.base
      g.base_reverse F).symm.trans (mul_comm _ _))
  change (∫ x, F x ∂g.areaProbability.toMeasure) ≤
    (∫ t in (0 : ℝ)..γ.period, F (g.base (g.flow t γ.point))) / γ.period + ε / 3 at hγ
  rw [he] at hγ
  rw [Real.dist_eq, abs_le] at h₁ h₂
  linarith only [h₁.1, h₂.2, hγ]

end Grassmannian.Surfaces.Alternative
