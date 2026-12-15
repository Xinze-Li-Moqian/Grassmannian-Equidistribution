module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
import GrassmannianYangyang.Frozen.Hyperbolic.QuasiconvexThickening
import GrassmannianYangyang.Frozen.Hyperbolic.ProjectionBounds
import GrassmannianYangyang.Frozen.Hyperbolic.RadialContraction
import GrassmannianYangyang.Frozen.Hyperbolic.ThickProjection
import Mathlib.Tactic.Linarith

/-!
# Projection contraction for dyadic chains

This library module proves projection contraction for a chain of `2 ^ k` links along
a geodesic segment in a `δ`-hyperbolic geodesic metric space: if consecutive points
are separated by at most `10 * η + C` and every point stays at distance at least
`5 * η * k + 15 * η / 2 + C / 2` from its projection onto the segment, then the
endpoints of the projected chain are at distance at most `5 * δ`.

Adapted from local `Main` in `geodesic_projection_exp_contracting` of Sébastien
Gouëzel's AFP entry `Morse_Gromov_Theorem` (`Gromov_Hyperbolicity`,
`Morse_Gromov_Theorem.thy`, lines 659–720) and Gouëzel–Shchur,
*A quantitative Morse lemma*, arXiv:1810.04579.
-/

public noncomputable section

open Set
open GrassmannianYangyang.Hyperbolic
  (ProductBound HasSegments SegmentBetween IsProjection SegmentMap
    quasiconvexThickening projectionBounds radialContraction thickProjection)

namespace GrassmannianYangyang.Library.Hyperbolic

private lemma biUnion_closedBall_zero {X : Type*} [MetricSpace X] (G : Set X) :
    (⋃ q ∈ G, Metric.closedBall q 0) = G := by
  ext x
  constructor
  · intro hx
    obtain ⟨q, hq, hxq⟩ := mem_iUnion₂.mp hx
    rwa [dist_le_zero.mp (Metric.mem_closedBall.mp hxq)]
  · intro hx
    exact mem_iUnion₂_of_mem hx (Metric.mem_closedBall.mpr (by rw [dist_self]))

/-- For a chain of `2 ^ k` links at depth at least `5 * η * k + 15 * η / 2 + C / 2`
from a geodesic segment `G` with step size at most `10 * η + C`, the projections of
the endpoints onto `G` are at distance at most `5 * δ`. -/
theorem dyadicContraction {X : Type*} [MetricSpace X] {δ η C : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η) (hC : 0 ≤ C)
    {G : Set X} {g₀ g₁ : X} (hG : SegmentBetween G g₀ g₁)
    (k : ℕ) (g p : ℕ → X)
    (hp : ∀ i : ℕ, i ≤ 2 ^ k → IsProjection G (g i) (p i))
    (hfar : ∀ i : ℕ, i ≤ 2 ^ k → 5 * η * (k : ℝ) + 15 * η / 2 + C / 2 ≤ dist (p i) (g i))
    (hstep : ∀ i : ℕ, i < 2 ^ k → dist (g i) (g (i + 1)) ≤ 10 * η + C) :
    dist (p 0) (p (2 ^ k)) ≤ 5 * δ := by
  induction k generalizing C g p with
  | zero =>
    have hG0 := (quasiconvexThickening hδ hX).1 g₀ g₁ G hG
    have hpb := (projectionBounds hδ hG0 (hp 0 (by omega)) (hp 1 (by omega))).2.2
    have h0 := hfar 0 (by omega)
    have h1 := hfar 1 (by omega)
    have hs := hstep 0 (by omega)
    simp only [Nat.cast_zero] at h0 h1
    rw [dist_comm (g 0) (p 0), dist_comm (g 1) (p 1)] at hpb
    have hbranch : dist (g 0) (g 1) - dist (p 0) (g 0) - dist (p 1) (g 1) +
        10 * δ + 4 * 0 ≤ 5 * δ := by
      linarith
    exact hpb.trans (max_le (by linarith) hbranch)
  | succ k ih =>
    have hη0 : 0 < η := lt_of_le_of_lt hδ.1 hη
    let M : ℝ := 5 * η * (k : ℝ) + 15 * η / 2
    have hkη : 0 ≤ 5 * η * (k : ℝ) := mul_nonneg (by linarith) (Nat.cast_nonneg k)
    have hM_ge : 15 * η / 2 ≤ M := by dsimp only [M]; linarith
    have hM_nonneg : 0 ≤ M := by linarith
    let c : ℕ → ℝ → X := fun i => Classical.choose (hX (p i) (g i))
    have hc : ∀ i : ℕ, SegmentMap (c i) (p i) (g i) := fun i =>
      Classical.choose_spec (hX (p i) (g i))
    let h : ℕ → X := fun i => c i M
    have hMfar : ∀ i : ℕ, i ≤ 2 ^ (k + 1) → M + 5 * η + C / 2 ≤ dist (p i) (g i) := by
      intro i hi
      have hfi := hfar i hi
      push_cast at hfi
      dsimp only [M]
      linarith
    have hMle : ∀ i : ℕ, i ≤ 2 ^ (k + 1) → M ≤ dist (p i) (g i) := fun i hi => by
      linarith [hMfar i hi]
    have hhstep : ∀ i : ℕ, i < 2 ^ (k + 1) → dist (h i) (h (i + 1)) ≤ 5 * η := fun i hi =>
      radialContraction hδ hX hη.le hC hG (hp i (by omega)) (hp (i + 1) (by omega))
        (hc i) (hc (i + 1)) (hstep i hi) hM_ge (hMfar i (by omega)) (hMfar (i + 1) (by omega))
    have hproj : ∀ j : ℕ, j ≤ 2 ^ k → IsProjection G (h (2 * j)) (p (2 * j)) := by
      intro j hj
      have h2j : 2 * j ≤ 2 ^ (k + 1) := by rw [pow_succ]; omega
      have htp := (thickProjection (hp (2 * j) h2j) (hc (2 * j)) le_rfl hM_nonneg
        (hMle (2 * j) h2j)).1
      rwa [biUnion_closedBall_zero, (hc (2 * j)).1] at htp
    have hdist : ∀ j : ℕ, j ≤ 2 ^ k →
        5 * η * (k : ℝ) + 15 * η / 2 + 0 / 2 ≤ dist (p (2 * j)) (h (2 * j)) := by
      intro j hj
      have h2j : 2 * j ≤ 2 ^ (k + 1) := by rw [pow_succ]; omega
      have hseg := (hc (2 * j)).2.2 0 M ⟨le_rfl, dist_nonneg⟩ ⟨hM_nonneg, hMle (2 * j) h2j⟩
      rw [(hc (2 * j)).1, zero_sub, abs_neg, abs_of_nonneg hM_nonneg] at hseg
      dsimp only [h, M] at hseg ⊢
      linarith
    have hstep' : ∀ j : ℕ, j < 2 ^ k → dist (h (2 * j)) (h (2 * (j + 1))) ≤ 10 * η + 0 := by
      intro j hj
      have h1 : 2 * j < 2 ^ (k + 1) := by rw [pow_succ]; omega
      have h2 : 2 * j + 1 < 2 ^ (k + 1) := by rw [pow_succ]; omega
      have htri : dist (h (2 * j)) (h (2 * (j + 1))) ≤
          dist (h (2 * j)) (h (2 * j + 1)) + dist (h (2 * j + 1)) (h (2 * j + 1 + 1)) := by
        simpa only [show 2 * (j + 1) = 2 * j + 1 + 1 by omega] using
          dist_triangle (h (2 * j)) (h (2 * j + 1)) (h (2 * j + 1 + 1))
      linarith [hhstep (2 * j) h1, hhstep (2 * j + 1) h2]
    have hih := ih le_rfl (fun j => h (2 * j)) (fun j => p (2 * j)) hproj hdist hstep'
    have hend : 2 * 2 ^ k = 2 ^ (k + 1) := by rw [pow_succ]; omega
    simpa only [Nat.mul_zero, hend] using hih

end GrassmannianYangyang.Library.Hyperbolic
