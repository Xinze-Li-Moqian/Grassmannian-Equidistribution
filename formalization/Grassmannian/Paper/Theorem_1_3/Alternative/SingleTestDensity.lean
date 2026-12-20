module

public import Grassmannian.Paper.Theorem_1_3.Alternative.MixtureSeparation
public import Grassmannian.Analysis.Calculus.ScalarSpectral
public import Mathlib.Topology.GDelta.Basic
import all Grassmannian.Paper.Preliminaries.ExtendTests
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# From one test in each metric neighbourhood to a residual assertion

No orbit is required to handle several tests, even at a single metric. Countably many
uniform approximants and a countable sequence of tolerances suffice. A separate
conditional criterion establishes the individual density assertion by a scalar
variation along one path of metrics.
-/

@[expose] public noncomputable section

open Filter MeasureTheory Set TopologicalSpace
open scoped ContDiff Manifold Topology Grassmannian.SmoothMetric TauCeti.MetricCInfty NNReal

namespace Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]

local notation "G" => SmoothMetric B M

/-- The strict estimate for a single test at a single metric. The marked period is
arbitrary and no nondegeneracy condition is imposed. -/
def TestAbove (g : G) (f : M → ℝ) (ε : ℝ) : Prop :=
  ∃ γ : g.flow.PeriodicTrajectory, (∫ x, f x ∂(g.areaProbability : Measure M)) <
    (∫ t in (0 : ℝ)..γ.period, f (g.base (g.flow t γ.point))) / γ.period + ε

variable (B M) in
/-- Each individual estimate holds on some open dense set of metrics. -/
def SingleTestOpenDense : Prop :=
  ∀ f : M → ℝ, ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ f → ∀ ε : ℝ, 0 < ε →
    Dense (interior {g : G | TestAbove g f ε})

omit [Nonempty M] in
private theorem projected_integral (g : G) (γ : g.flow.PeriodicTrajectory) (F : C(M, ℝ)) :
    (∫ t in (0 : ℝ)..γ.period, F (g.base (g.flow t γ.point))) / γ.period =
      ∫ x, F x ∂((symmetrizedOrbit g.reverse γ).map g.base).toMeasure :=
  (div_eq_iff γ.period_pos.ne').mpr ((period_mul_integral_projection g.reverse γ g.base
    g.base_reverse F).symm.trans (mul_comm _ _))

/-- The only countable intersection is taken after the individual open density
statements. Uniform approximation changes both probability integrals by at most
the approximation error. -/
theorem generic_singleTestUpper [SecondCountableTopology M] (h : SingleTestOpenDense B M) :
    ∀ᶠ g : G in residual G, SingleTestUpper g := by
  let A := {H : C(M, ℝ) | ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ H}
  have hA : Dense A := by
    intro F
    apply Metric.mem_closure_iff.mpr
    intro ε hε
    obtain ⟨u, hu, _⟩ := F.continuous.exists_contMDiff_approx 𝓘(ℝ,B) ⊤
      continuous_const (fun _ ↦ hε)
    refine ⟨⟨u, u.contMDiff.continuous⟩, u.contMDiff.of_le (by simp), ?_⟩
    rw [dist_comm]
    exact ContinuousMap.dist_lt_iff_of_nonempty.mpr hu
  obtain ⟨D, hDA, hD, hd⟩ := hA.exists_countable_dense_subset
  have hall : ∀ᶠ g : G in residual G, ∀ H ∈ D, ∀ n : ℕ, TestAbove g H (1 / ((n : ℝ) + 1)) := by
    refine (eventually_countable_ball hD).mpr fun H hH ↦ eventually_countable_forall.mpr fun n ↦ ?_
    exact mem_of_superset (residual_of_dense_open isOpen_interior
      (h H (hDA hH) (1 / ((n : ℝ) + 1)) (by positivity))) interior_subset
  filter_upwards [hall] with g hg f hf ε hε
  let F : C(M, ℝ) := ⟨f, hf.continuous⟩
  have hδ : 0 < ε / 3 := by positivity
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  obtain ⟨H, hH, hdist⟩ := Metric.mem_closure_iff.mp (hd F) _ hδ
  obtain ⟨γ, hγ⟩ := hg H hH n
  have hb : ∀ x, dist (F x) (H x) ≤ ε / 3 := fun x ↦
    (ContinuousMap.dist_apply_le_dist x).trans hdist.le
  have h₁ := probIntegral_dist_le g.areaProbability F H hb
  have h₂ := probIntegral_dist_le ((symmetrizedOrbit g.reverse γ).map g.base) F H hb
  refine ⟨γ, ?_⟩
  change (∫ x, F x ∂g.areaProbability.toMeasure) ≤
    (∫ t in (0 : ℝ)..γ.period, F (g.base (g.flow t γ.point))) / γ.period + ε
  rw [projected_integral g γ H] at hγ
  rw [projected_integral g γ F]
  rw [Real.dist_eq, abs_le] at h₁ h₂
  linarith only [h₁.2, h₂.1, hγ, hn]

variable (B) in
/-- A scalar spectral input for one test. The intended quantities are logarithms of
widths divided by their Weyl scale. Only the difference of endpoint values matters.
The allowed error accommodates paths approximating a conformal variation. -/
def ScalarTestPath (f : M → ℝ) : Prop :=
  ∀ U : Set G, IsOpen U → U.Nonempty → ∀ η : ℝ, 0 < η →
    ∃ (δ : ℝ) (τ : ℝ → G) (W : ℕ → ℝ → ℝ), 0 < δ ∧ MapsTo τ (Ioo 0 δ) U ∧
      (∀ n, ∃ C : ℝ≥0, LipschitzOnWith C (W n) (Icc 0 δ)) ∧
      Tendsto (fun n ↦ W n δ - W n 0) atTop (𝓝 0) ∧
      ∀ n, ∀ᵐ t ∂volume.restrict (Ioo 0 δ), DifferentiableAt ℝ (W n) t →
        ∃ γ : (τ t).flow.PeriodicTrajectory, deriv (W n) t ≤
          (∫ s in (0 : ℝ)..γ.period, f ((τ t).base ((τ t).flow s γ.point))) / γ.period -
            (∫ x, f x ∂((τ t).areaProbability : Measure M)) + η

/-- The scalar input gives individual density. Openness is a separate geometric issue. -/
theorem dense_testAbove_of_spectral {f : M → ℝ} (h : ScalarTestPath B f)
    {ε : ℝ} (hε : 0 < ε) : Dense {g : G | TestAbove g f ε} := by
  intro g
  rw [mem_closure_iff]
  intro U ho hu
  obtain ⟨δ, τ, W, hδ, hτ, hW, hw, hd⟩ := h U ho ⟨g, hu⟩ _ (half_pos hε)
  obtain ⟨n, t, ht, -, ⟨γ, hγ⟩, he⟩ :=
    (exists_derivative_gt_of_endpoint_limit hδ (half_pos hε) hW hw hd).exists
  refine ⟨τ t, hτ ht, γ, ?_⟩
  linarith only [hγ, he]

end Grassmannian.Surfaces.Alternative
