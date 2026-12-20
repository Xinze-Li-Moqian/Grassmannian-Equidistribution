module

public import Grassmannian.Analysis.Calculus.CriticalSelection.Segments
public import Grassmannian.Analysis.Calculus.CriticalSelection.Minmax
public import Grassmannian.Paper.Theorem_1_3.Alternative.ScalarCriterion
public import Grassmannian.Geometry.Liouville.ConformalAreaRay
public import Grassmannian.Paper.Theorem_1_3.Alternative.GeodesicSegments

/-!
# From continuous spectral values to the generic rigidity target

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
    0 < k ∧ (∀ i, 0 < m i) ∧ (∑ i, (m i : ℝ) * (γ i).period) = W n g

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
theorem RealizedLengths.pos (h : RealizedLengths W) (n) (g : G) : 0 < W n g := by
  obtain ⟨k, m, γ, hk, hm, he⟩ := h n g
  rw [← he]
  exact Finset.sum_pos (fun i _ ↦ mul_pos (by exact_mod_cast hm i) (γ i).period_pos)
    ⟨⟨0, hk⟩, Finset.mem_univ _⟩

/-- A strict test estimate can be witnessed in every metric neighbourhood. -/
theorem dense_testAbove_of_critical (f : Tests) (ε : ℝ) (hε : 0 < ε)
    (hc : 0 < c) (hscale : ∀ n, 0 < scale n)
    (hreal : RealizedLengths W)
    (hW : ∀ n (g : G), Continuous (fun t : ℝ ↦ W n (g.conformal (t • f))))
    (hlim : ∀ g : G, Tendsto (fun n ↦ W n g / scale n) atTop (𝓝 (c * √(g.area.mass : ℝ)))) :
    Dense {g : G | TestAbove g f ε} := by
  intro g
  rw [mem_closure_iff]
  intro U hU hg
  let σ := fun t : ℝ ↦ g.conformal (t • f)
  have hu : σ ⁻¹' U ∈ 𝓝 (0 : ℝ) :=
    (g.continuous_conformal_ray f).continuousAt.preimage_mem_nhds
      (hU.mem_nhds (by simpa [σ] using hg))
  obtain ⟨δ, hδ, hδU⟩ := Metric.mem_nhds_iff.mp hu
  let R := fun (t a : ℝ) ↦ ∃ γ : (σ t).flow.PeriodicTrajectory,
    (∫ s in (0 : ℝ)..γ.period, f ((σ t).base ((σ t).flow s γ.point))) / γ.period = a
  let avg := fun t ↦ ∫ x, f x ∂((σ t).areaProbability : Measure M)
  obtain ⟨L, hL⟩ := exists_segment_models g f
  have h := exists_above_of_segments (R := R) (A := g.rayArea f) (mean := avg)
    (W := fun n t ↦ W n (σ t)) L hδ hε hc hscale (fun t _ ↦ g.rayArea_pos f t)
    (fun _ _ ↦ (g.contDiff_rayArea f).contDiffAt) (fun t _ ↦ g.hasDerivAt_rayArea f t)
    (fun n ↦ (hW n g).continuousOn) (fun n t _ ↦ hreal.pos n (σ t)) (hlim _) (hlim _) (by
      intro n t ht
      obtain ⟨k, m, γ, -, hm, he⟩ := hreal n (σ t)
      refine ⟨k, m, fun i ↦ (γ i).period, fun i ↦
        (∫ s in (0 : ℝ)..(γ i).period, f ((σ t).base ((σ t).flow s (γ i).point))) /
        (γ i).period, he, fun i ↦ ?_⟩
      exact ⟨hm i, (γ i).period_pos, ⟨γ i, rfl⟩, hL t (γ i)⟩)
  obtain ⟨t, ht, a, ⟨γ, rfl⟩, ha⟩ := h
  have htU : σ t ∈ U := hδU (by simpa [Real.dist_eq, abs_of_pos ht.1] using ht.2)
  exact ⟨σ t, htU, γ, ha⟩

end Surfaces.Alternative

/-- This proof needs only a positive common scale, realization by finite lists
of marked lengths, continuity, and the asymptotic limit. -/
theorem theorem13_of_continuous_spectrum [SecondCountableTopology M]
    {W : ℕ → SmoothMetric B M → ℝ} {scale : ℕ → ℝ} {c : ℝ}
    (hc : 0 < c) (hscale : ∀ n, 0 < scale n)
    (hreal : RealizedLengths W)
    (hW : ∀ n (g : G) (f : Tests), Continuous (fun t : ℝ ↦ W n (g.conformal (t • f))))
    (hlim : ∀ g : G, Tendsto (fun n ↦ W n g / scale n) atTop (𝓝 (c * √(g.area.mass : ℝ)))) :
    Target13 B M := by
  refine theorem13_of_dense_tests (fun f hf ε hε ↦ ?_)
  let F : Tests := ⟨f, hf⟩
  exact dense_testAbove_of_critical F ε hε hc hscale hreal
    (fun n g ↦ hW n g F) hlim

/-- A min-max formula for each spectral value. Each family in S is the set
of mass measures at g of its slices. A change of conformal parameter simply
inserts the length factor exp(tf) in each integral. -/
def Surfaces.Alternative.IsSurfaceMinmax (W : ℕ → G → ℝ) : Prop :=
  ∀ n (g : G), ∃ S : Set (Set (FiniteMeasure M)), ∀ f : Tests,
    RayMinmax f S (fun t : ℝ ↦ W n (g.conformal (t • f)))

/-- The common sweepout families supply continuity by conformal comparison. -/
theorem theorem13_of_ray_minmax [SecondCountableTopology M]
    {W : ℕ → SmoothMetric B M → ℝ} {scale : ℕ → ℝ} {c : ℝ}
    (hc : 0 < c) (hscale : ∀ n, 0 < scale n)
    (hreal : RealizedLengths W)
    (hmm : IsSurfaceMinmax W)
    (hlim : ∀ g : G, Tendsto (fun n ↦ W n g / scale n) atTop (𝓝 (c * √(g.area.mass : ℝ)))) :
    Target13 B M := by
  refine theorem13_of_continuous_spectrum hc hscale hreal ?_ hlim
  intro n g f
  obtain ⟨S, hS⟩ := hmm n g
  exact (hS f).continuous f.contMDiff.continuous

/-- The two-dimensional Weyl scale for the positive widths indexed by n + 1.
The min-max description, closed-geodesic realization and Weyl law are explicit
mathematical inputs. -/
theorem theorem13_of_surface_widths [SecondCountableTopology M]
    {W : ℕ → SmoothMetric B M → ℝ}
    (hmm : IsSurfaceMinmax W) (hreal : RealizedLengths W)
    (hweyl : ∃ c : ℝ, 0 < c ∧ ∀ g : G, Tendsto (fun n : ℕ ↦ W n g / √((n : ℝ) + 1))
      atTop (𝓝 (c * √(g.area.mass : ℝ)))) : Target13 B M := by
  obtain ⟨c, hc, hlim⟩ := hweyl
  exact theorem13_of_ray_minmax (scale := fun n : ℕ ↦ √((n : ℝ) + 1)) hc
    (fun _ ↦ by positivity) hreal hmm hlim

end Grassmannian
