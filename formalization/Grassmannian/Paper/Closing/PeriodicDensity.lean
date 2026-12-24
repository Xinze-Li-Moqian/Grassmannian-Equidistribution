module

public import Grassmannian.Paper.Closing.ExactVector
public import Grassmannian.Paper.Definitions.Theorem_1_1
public import Grassmannian.Paper.Definitions.Theorem_1_2
import Grassmannian.MeasureTheory.Probability.Borel
import Mathlib.Topology.UrysohnsLemma
import Mathlib.MeasureTheory.Measure.Support

/-! The Liouville measure has full support, so oriented orbit equidistribution
implies density of periodic vectors and the unrestricted closing assertion. -/

@[expose] public section

open Filter MeasureTheory Module Set
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian

theorem support_le_periodicClosure_of_oriented {Y : Type*} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] [MeasurableSpace Y] [BorelSpace Y]
    {φ : Flow ℝ Y} (γ : ℕ → φ.PeriodicTrajectory) {μ : ProbabilityMeasure Y}
    (h : Tendsto (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ orbitProbability (γ j)))
      atTop (𝓝 μ)) :
    (μ : Measure Y).support ⊆ closure {y | ∃ t : ℝ, 0 < t ∧ φ t y = y} := by
  intro z hz
  rw [mem_closure_iff]
  intro U ho hu
  obtain ⟨F, h₀, h₁, hI⟩ := exists_continuous_zero_one_of_isClosed ho.isClosed_compl
    (isClosed_singleton (x := z)) (by simpa using hu)
  have hp : 0 < ∫ y, F y ∂(μ : Measure Y) := by
    apply (integral_pos_iff_support_of_nonneg (fun y ↦ (hI y).1)
      (F.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))).mpr
    apply (Measure.mem_support_iff_forall _).mp hz
    exact F.continuous.continuousAt.eventually_ne
      ((show F z = 1 from h₁ (mem_singleton z)).trans_ne one_ne_zero)
  have hc := (ProbabilityMeasure.continuous_integral_continuousMap F).tendsto μ
  obtain ⟨n, hn⟩ := ((hc.comp h).eventually (lt_mem_nhds hp)).exists
  by_contra hU
  have hzero (j : ℕ) (t : ℝ) : F (φ t (γ j).point) = 0 := by
    apply h₀
    exact fun hmem ↦ hU ⟨_, hmem, (γ j).period, (γ j).period_pos, by
      rw [← φ.map_add, add_comm, φ.map_add, (γ j).apply_period]⟩
  simp only [Function.comp_apply, integral_cumulative, integral_orbitProbability, hzero,
    intervalIntegral.integral_zero, zero_div, mul_zero, Finset.sum_const_zero,
    lt_self_iff_false] at hn

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- The dense Gδ from Theorem 1.1 also has dense periodic directions at each metric. -/
theorem periodic_density_on_common_residual (h : Target11 B M) :
    ∃ R : Set (SmoothMetric B M), Dense R ∧ IsGδ R ∧
      (∀ g : SmoothMetric B M,
        let S : Set g.conformalClass := Subtype.val ⁻¹' R
        Dense S ∧ IsGδ S) ∧ ∀ g ∈ R,
          Dense {z : g.Sphere | ∃ T : ℝ, 0 < T ∧ g.flow T z = z} := by
  obtain ⟨R, hd, hGδ, hclass, hseq⟩ := h
  refine ⟨R, hd, hGδ, hclass, fun g hg ↦ ?_⟩
  obtain ⟨γ, -, hγ⟩ := hseq g hg
  have := g.liouville_open_pos
  have hs := support_le_periodicClosure_of_oriented γ hγ
  rw [Measure.support_eq_univ] at hs
  exact fun z ↦ hs (mem_univ z)

/-- The unrestricted clause of Theorem 1.2 follows from Theorem 1.1. -/
theorem unrestricted_closing_of_equidistribution (h : Target11 B M) :
    ∀ (g : SmoothMetric B M) (z : g.Sphere),
      ∃ (k : ℕ → SmoothMetric B M) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
        ∀ j, 0 < T j ∧ (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
          ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow (T j) u = u := by
  obtain ⟨R, hd, -, -, hper⟩ := periodic_density_on_common_residual h
  exact closing_of_dense_periodic_metrics (hd.mono hper)

end Grassmannian
