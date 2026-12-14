module

public import Mathlib.Dynamics.Flow
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Unshifted local product structure for expansive compact flows (`GE-S6-quotient`, Step 4)

Given a compact metric space `X`, a continuous flow `ψ : Flow ℝ X` with expansivity constant
`e > 0`, and the shifted local product structure from `GE-X-GR-model` (where for sufficiently small
`ε > 0`, nearby `x, y` admit a shift `|τ| ≤ ε` whose local center-stable/center-unstable
intersection is nonempty and contained in one `ψ`-orbit), we remove the shift `τ` to obtain the
unshifted local product assertion of `GE-S6-quotient`.
-/

@[expose] public noncomputable section

open Filter Metric Set
open scoped Topology

namespace GrassmannianYangyang.Provider.StripQuotient

/-- Step 4 of `GE-S6-quotient`: on a compact metric space, expansivity and shifted local product
structure imply the unshifted local product structure for all sufficiently small `ε > 0`. -/
theorem unshifted_local_product
    {X : Type*} [MetricSpace X] [CompactSpace X] (ψ : Flow ℝ X)
    (hexp : ∃ e > (0 : ℝ), ∀ x y : X, ∀ ρ : ℝ → ℝ, Continuous ρ →
      Function.Surjective ρ → ρ 0 = 0 →
      (∀ t : ℝ, dist (ψ t x) (ψ (ρ t) y) ≤ e) →
      ∃ s : ℝ, |s| < e ∧ ψ s x = y)
    (hlp : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∃ δ > (0 : ℝ), ∀ x y : X, dist x y ≤ δ →
      ∃ τ : ℝ, |τ| ≤ ε ∧
        let W := {z : X | (∀ t : ℝ, 0 ≤ t → dist (ψ t z) (ψ t (ψ τ x)) ≤ ε) ∧
          (∀ t : ℝ, t ≤ 0 → dist (ψ t z) (ψ t y) ≤ ε)}
        ∃ z : X, z ∈ W ∧ W ⊆ ψ.orbit z) :
    ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∃ δ > (0 : ℝ), ∀ x y : X, dist x y ≤ δ →
      let W := {z : X | (∀ t : ℝ, 0 ≤ t → dist (ψ t z) (ψ t x) ≤ ε) ∧
        (∀ t : ℝ, t ≤ 0 → dist (ψ t z) (ψ t y) ≤ ε)}
      ∃ z : X, z ∈ W ∧ W ⊆ ψ.orbit z := by
  obtain ⟨e, he_pos, hexp⟩ := hexp
  rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at hlp ⊢
  obtain ⟨r, hr_pos, hr⟩ := hlp
  refine ⟨e / 2, half_pos he_pos, fun ε hε_dist hε_pos ↦ ?_⟩
  have hε_lt : ε < e / 2 := by
    rw [mem_Ioi] at hε_pos
    simpa [Real.dist_eq, abs_of_pos hε_pos] using hε_dist
  -- Uniform continuity of `ψ` on `[-1, 1] × X` gives `η₁ > 0` with
  -- `|s| ≤ η₁ → dist (ψ s u) u ≤ ε / 2`.
  have huc : UniformContinuousOn (fun p : ℝ × X ↦ ψ p.1 p.2) (Icc (-1 : ℝ) 1 ×ˢ univ) :=
    IsCompact.uniformContinuousOn_of_continuous (isCompact_Icc.prod isCompact_univ)
      (ψ.continuous continuous_fst continuous_snd).continuousOn
  rw [Metric.uniformContinuousOn_iff] at huc
  obtain ⟨η₁, hη₁_pos, hη₁⟩ := huc (ε / 2) (half_pos hε_pos)
  let η : ℝ := min (min (r / 2) (ε / 2)) (min (η₁ / 2) (1 / 2))
  have hη_pos : 0 < η := lt_min (lt_min (half_pos hr_pos) (half_pos hε_pos))
    (lt_min (half_pos hη₁_pos) (by norm_num))
  have hη_r : η < r := lt_of_le_of_lt ((min_le_left _ _).trans (min_le_left _ _))
    (half_lt_self hr_pos)
  have hη_eps : η ≤ ε / 2 := (min_le_left _ _).trans (min_le_right _ _)
  have hη_eta1 : η < η₁ := lt_of_le_of_lt ((min_le_right _ _).trans (min_le_left _ _))
    (half_lt_self hη₁_pos)
  have hη_one : η ≤ 1 := ((min_le_right _ _).trans (min_le_right _ _)).trans (by norm_num)
  have hshift : ∀ s : ℝ, |s| ≤ η → ∀ u : X, dist (ψ s u) u ≤ ε / 2 := by
    intro s hs u
    have hs1 : s ∈ Icc (-1 : ℝ) 1 := abs_le.mp (hs.trans hη_one)
    have h01 : (0 : ℝ) ∈ Icc (-1 : ℝ) 1 := ⟨by norm_num, by norm_num⟩
    have hdist_pair : dist (s, u) (0, u) < η₁ := by
      rw [Prod.dist_eq, dist_self, Real.dist_eq, sub_zero]
      exact max_lt (hs.trans_lt hη_eta1) hη₁_pos
    have hlt := hη₁ (s, u) ⟨hs1, mem_univ _⟩ (0, u) ⟨h01, mem_univ _⟩ hdist_pair
    simpa [ψ.map_zero] using hlt.le
  obtain ⟨δ, hδ_pos, hδ⟩ := hr (by simpa [Real.dist_eq, abs_of_pos hη_pos] using hη_r) hη_pos
  refine ⟨δ, hδ_pos, fun x y hxy ↦ ?_⟩
  obtain ⟨τ, hτ, z, hzWη, _⟩ := hδ x y hxy
  have hzW : z ∈ {z : X | (∀ t : ℝ, 0 ≤ t → dist (ψ t z) (ψ t x) ≤ ε) ∧
      (∀ t : ℝ, t ≤ 0 → dist (ψ t z) (ψ t y) ≤ ε)} := by
    refine ⟨fun t ht ↦ ?_, fun t ht ↦ (hzWη.2 t ht).trans (by linarith)⟩
    have hcomm : ψ t (ψ τ x) = ψ τ (ψ t x) := by
      rw [← ψ.map_add, ← ψ.map_add, add_comm]
    calc dist (ψ t z) (ψ t x)
        ≤ dist (ψ t z) (ψ t (ψ τ x)) + dist (ψ t (ψ τ x)) (ψ t x) := dist_triangle _ _ _
      _ = dist (ψ t z) (ψ t (ψ τ x)) + dist (ψ τ (ψ t x)) (ψ t x) := by rw [hcomm]
      _ ≤ η + ε / 2 := add_le_add (hzWη.1 t ht) (hshift τ hτ (ψ t x))
      _ ≤ ε := by linarith
  refine ⟨z, hzW, fun w hw ↦ ?_⟩
  have h2eps : ∀ t : ℝ, dist (ψ t z) (ψ t w) ≤ e := fun t ↦ by
    rcases le_total 0 t with ht | ht
    · calc dist (ψ t z) (ψ t w)
          ≤ dist (ψ t z) (ψ t x) + dist (ψ t x) (ψ t w) := dist_triangle _ _ _
        _ = dist (ψ t z) (ψ t x) + dist (ψ t w) (ψ t x) := by rw [dist_comm (ψ t x)]
        _ ≤ ε + ε := add_le_add (hzW.1 t ht) (hw.1 t ht)
        _ ≤ e := by linarith
    · calc dist (ψ t z) (ψ t w)
          ≤ dist (ψ t z) (ψ t y) + dist (ψ t y) (ψ t w) := dist_triangle _ _ _
        _ = dist (ψ t z) (ψ t y) + dist (ψ t w) (ψ t y) := by rw [dist_comm (ψ t y)]
        _ ≤ ε + ε := add_le_add (hzW.2 t ht) (hw.2 t ht)
        _ ≤ e := by linarith
  obtain ⟨s, _, hs⟩ := hexp z w id continuous_id Function.surjective_id rfl h2eps
  exact ⟨s, hs⟩

end GrassmannianYangyang.Provider.StripQuotient
