import Grassmannian.Paper.Definitions.Theorem_1_1
import Grassmannian.Paper.Definitions.Theorem_1_2

/-! Check the stated conclusions against the manuscript's arclength averages
and its exact-vector closing assertions. These checks use only the definitions. -/

open Filter MeasureTheory Module Set
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [ConnectedSpace M]

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
private theorem oriented_prefix_iff (g : SmoothMetric B M) (γ : ℕ → g.flow.PeriodicTrajectory) :
    Tendsto (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ orbitProbability (γ j)))
      atTop (𝓝 g.liouville) ↔
    ∀ F : C(g.Sphere, ℝ), Tendsto (fun n : ℕ ↦
      (∑ j ∈ Finset.range (n + 1), ∫ t in (0 : ℝ)..(γ j).period, F (g.flow t (γ j).point)) /
      (∑ j ∈ Finset.range (n + 1), (γ j).period))
      atTop (𝓝 (∫ z, F z ∂(g.liouville : Measure g.Sphere))) := by
  rw [← lengthEquidistributed_iff]
  have harc (F : C(g.Sphere, ℝ)) (j : ℕ) :
      (γ j).period * (∫ z, F z ∂(orbitProbability (γ j) : Measure g.Sphere)) =
        (∫ t in (0 : ℝ)..(γ j).period, F (g.flow t (γ j).point)) := by
    rw [integral_orbitProbability, mul_div_cancel₀ _ (γ j).period_pos.ne']
  constructor
  · intro h F
    simpa only [harc] using h.2 F
  · intro h
    refine ⟨fun j ↦ (γ j).period_pos, fun F ↦ ?_⟩
    simpa only [harc] using h F

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
def replay11 : Prop :=
  ∃ R : Set (SmoothMetric B M), Dense R ∧ IsGδ R ∧
    (∀ g : SmoothMetric B M, let S : Set g.conformalClass := Subtype.val ⁻¹' R
     Dense S ∧ IsGδ S) ∧
    ∀ g ∈ R, ∃ γ : ℕ → g.flow.PeriodicTrajectory, (∀ j, (γ j).period = (γ j).primitive.period) ∧
      ∀ F : C(g.Sphere, ℝ), Tendsto (fun n : ℕ ↦
        (∑ j ∈ Finset.range (n + 1), ∫ t in (0 : ℝ)..(γ j).period, F (g.flow t (γ j).point)) /
        (∑ j ∈ Finset.range (n + 1), (γ j).period))
        atTop (𝓝 (∫ z, F z ∂(g.liouville : Measure g.Sphere)))

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
theorem replayEq11 : Target11 B M ↔ replay11 (B := B) (M := M) := by
  constructor
  · rintro ⟨R, hd, hG, hc, hw⟩
    refine ⟨R, hd, hG, hc, fun g hg ↦ ?_⟩
    obtain ⟨γ, hp, ht⟩ := hw g hg
    exact ⟨γ, hp, (oriented_prefix_iff g γ).mp ht⟩
  · rintro ⟨R, hd, hG, hc, hw⟩
    refine ⟨R, hd, hG, hc, fun g hg ↦ ?_⟩
    obtain ⟨γ, hp, ht⟩ := hw g hg
    exact ⟨γ, hp, (oriented_prefix_iff g γ).mpr ht⟩

def replay12 : Prop :=
  (∀ (g : SmoothMetric B M) (z : g.Sphere),
    ∃ (k : ℕ → SmoothMetric B M) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
      ∀ j, 0 < T j ∧ (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
        ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow (T j) u = u) ∧
  ∀ g₀ : SmoothMetric B M, ∃ D : Set g₀.Sphere, Dense D ∧ IsGδ D ∧
    ∀ g ∈ g₀.conformalClass, ∀ z : g.Sphere, g.radial g₀ z ∈ D →
      ∃ (k : ℕ → SmoothMetric B M) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
        ∀ j, k j ∈ g₀.conformalClass ∧ 0 < T j ∧
          (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
          ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow (T j) u = u

theorem replayEq12 : Target12 B M ↔ replay12 (B := B) (M := M) := Iff.rfl

#print axioms replayEq11
#print axioms replayEq12

end Grassmannian
