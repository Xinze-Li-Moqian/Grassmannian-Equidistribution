module

public import Grassmannian.Analysis.Calculus.CriticalSelection.Segments
public import Grassmannian.Analysis.Calculus.CriticalSelection.Minmax
public import Grassmannian.Paper.Selection.ScalarCriterion
public import Grassmannian.Geometry.Liouville.ConformalAreaRay
public import Grassmannian.Paper.Selection.GeodesicSegments

/-!
# Strict single-test approximation along a conformal ray

The first variation gives a countable family of smooth segment charts
accounting for each marked geodesic. Spectrum realization, continuity along
conformal rays, and the Weyl limit are separate inputs.
-/

@[expose] public noncomputable section

open Filter MeasureTheory Set Module
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian

open CriticalSelection Surfaces Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M]

local notation "G" => SmoothMetric B M
local notation "Tests" => C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯

namespace Surfaces.Alternative

variable {W : ℕ → SmoothMetric B M → ℝ} {scale : ℕ → ℝ} {c : ℝ}

/-- The width is realized by a nonempty finite sum with positive multiplicities. -/
def RealizedLengths (W : ℕ → G → ℝ) : Prop :=
  ∀ (n : ℕ) (g : G), ∃ (k : ℕ) (m : Fin k → ℕ) (γ : Fin k → g.flow.PeriodicTrajectory),
    0 < k ∧ (∀ i, 0 < m i) ∧ (∀ i, (γ i).period = (γ i).primitive.period) ∧
      (∑ i, (m i : ℝ) * (γ i).period) = W n g

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
theorem RealizedLengths.pos (h : RealizedLengths W) (n) (g : G) : 0 < W n g := by
  obtain ⟨k, m, γ, hk, hm, -, he⟩ := h n g
  rw [← he]
  exact Finset.sum_pos (fun i _ ↦ mul_pos (by exact_mod_cast hm i) (γ i).period_pos)
    ⟨⟨0, hk⟩, Finset.mem_univ _⟩

/-- The strict test estimate with a primitive witness, allowing degeneracy. -/
def PrimitiveTestAbove (g : G) (f : Tests) (ε : ℝ) : Prop :=
  ∃ γ : g.flow.PeriodicTrajectory, γ.period = γ.primitive.period ∧
    (∫ x, f x ∂(g.areaProbability : Measure M)) <
      (∫ t in (0 : ℝ)..γ.period, f (g.base (g.flow t γ.point))) / γ.period + ε

/-- A strict test estimate can be witnessed in every relatively open metric
neighbourhood of a conformal class. -/
theorem dense_conformal_testAbove_of_critical (g₀ : G) (f : Tests) (ε : ℝ) (hε : 0 < ε)
    (hc : 0 < c) (hscale : ∀ n, 0 < scale n)
    (hreal : RealizedLengths W)
    (hW : ∀ n (g : G), Continuous (fun t : ℝ ↦ W n (g.conformal (t • f))))
    (hlim : ∀ g : G, Tendsto (fun n ↦ W n g / scale n) atTop (𝓝 (c * √(g.area.mass : ℝ)))) :
    Dense {g : g₀.conformalClass | PrimitiveTestAbove g.val f ε} := by
  intro g
  rw [mem_closure_iff]
  intro U hU hg
  let σ := fun t : ℝ ↦ g.val.conformal (t • f)
  have hmem (t : ℝ) : σ t ∈ g₀.conformalClass := by
    rw [← g₀.conformalClass_eq g.property]
    change σ t ∈ Set.range g.val.conformal
    exact Set.mem_range_self _
  let τ : ℝ → g₀.conformalClass := fun t ↦ ⟨σ t, hmem t⟩
  have hτ : Continuous τ := (g.val.continuous_conformal_ray f).subtype_mk hmem
  have hτ0 : τ 0 = g := Subtype.ext (by simp [τ, σ])
  have hu : τ ⁻¹' U ∈ 𝓝 (0 : ℝ) :=
    hτ.continuousAt.preimage_mem_nhds (hU.mem_nhds (hτ0.symm ▸ hg))
  obtain ⟨δ, hδ, hδU⟩ := Metric.mem_nhds_iff.mp hu
  let R := fun (t a : ℝ) ↦ ∃ γ : (σ t).flow.PeriodicTrajectory,
    γ.period = γ.primitive.period ∧
      (∫ s in (0 : ℝ)..γ.period, f ((σ t).base ((σ t).flow s γ.point))) / γ.period = a
  let avg := fun t ↦ ∫ x, f x ∂((σ t).areaProbability : Measure M)
  obtain ⟨L, hL⟩ := exists_segment_models g.val f
  have h := exists_above_of_segments (R := R) (A := g.val.rayArea f) (mean := avg)
    (W := fun n t ↦ W n (σ t)) L hδ hε hc hscale (fun t _ ↦ g.val.rayArea_pos f t)
    (fun _ _ ↦ (g.val.contDiff_rayArea f).contDiffAt) (fun t _ ↦ g.val.hasDerivAt_rayArea f t)
    (fun n ↦ (hW n g.val).continuousOn) (fun n t _ ↦ hreal.pos n (σ t)) (hlim _) (hlim _) (by
      intro n t ht
      obtain ⟨k, m, γ, -, hm, hp, he⟩ := hreal n (σ t)
      refine ⟨k, m, fun i ↦ (γ i).period, fun i ↦
        (∫ s in (0 : ℝ)..(γ i).period, f ((σ t).base ((σ t).flow s (γ i).point))) /
        (γ i).period, he, fun i ↦ ?_⟩
      exact ⟨hm i, (γ i).period_pos, ⟨γ i, hp i, rfl⟩, hL t (γ i)⟩)
  obtain ⟨t, ht, a, ⟨γ, hp, rfl⟩, ha⟩ := h
  have htU : τ t ∈ U := hδU (by simpa [Real.dist_eq, abs_of_pos ht.1] using ht.2)
  exact ⟨τ t, htU, γ, hp, ha⟩

end Surfaces.Alternative

end Grassmannian
