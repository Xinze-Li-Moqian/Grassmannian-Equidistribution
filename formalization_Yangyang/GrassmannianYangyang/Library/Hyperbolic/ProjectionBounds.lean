module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasiconvex
import GrassmannianYangyang.Frozen.Hyperbolic.FourPoint
import GrassmannianYangyang.Frozen.Hyperbolic.TriangleSide
import Mathlib.Tactic.Linarith

/-!
# Distance bounds for projections onto a quasiconvex set

These estimates follow `dist_along_quasiconvex` and both
`proj_along_quasiconvex_contraction` lemmas in Sébastien Gouëzel's AFP theory
`Morse_Gromov_Theorem` and Gouëzel–Shchur, arXiv:1810.04579.
-/

public section

open GrassmannianYangyang.Hyperbolic (IsProjection IsQuasiconvex ProductBound)
open Set

namespace GrassmannianYangyang.Library.Hyperbolic

/-- The route through an attained projection differs from the direct distance by
at most `4 * δ + 2 * K`. -/
private lemma dist_via_projection {X : Type*} [MetricSpace X] {δ K : ℝ}
    (hδ : ProductBound X δ) {G : Set X} (hG : IsQuasiconvex K G)
    {x p q : X} (hp : IsProjection G x p) (hq : q ∈ G) :
    dist x p + dist p q ≤ dist x q + 4 * δ + 2 * K := by
  obtain ⟨H, ⟨c, hc, rfl⟩, hnear⟩ := hG.2 p q hp.1 hq
  let m := c (Metric.gromovProduct p x q)
  have hm : m ∈ c '' Icc 0 (dist p q) :=
    ⟨Metric.gromovProduct p x q,
      ⟨Metric.gromovProduct_nonneg p x q, Metric.gromovProduct_le_dist_right p x q⟩, rfl⟩
  have hcenter : dist x m ≤ Metric.gromovProduct x p q + 2 * δ :=
    (_root_.GrassmannianYangyang.Hyperbolic.triangleSideBounds (z := x) hδ hc).1
  have hdepth : dist x p ≤ Metric.infDist m G + dist x m := by
    rw [hp.2]
    exact Metric.infDist_le_infDist_add_dist
  rw [Metric.gromovProduct_eq] at hcenter
  linarith only [hcenter, hdepth, hnear m hm]

/-- An attained projection onto a `K`-quasiconvex set satisfies the additive route,
coarse Lipschitz, and depth-dependent contraction bounds. -/
theorem projectionBounds {X : Type*} [MetricSpace X] {δ K : ℝ}
    (hδ : ProductBound X δ) {G : Set X} (hG : IsQuasiconvex K G)
    {x y px py : X} (hx : IsProjection G x px) (hy : IsProjection G y py) :
    (∀ q : X, q ∈ G → dist x px + dist px q ≤ dist x q + 4 * δ + 2 * K) ∧
    (dist px py ≤ dist x y + 4 * δ + 2 * K) ∧
    (dist px py ≤ max (5 * δ + 2 * K)
      (dist x y - dist x px - dist y py + 10 * δ + 4 * K)) := by
  have hxy := dist_via_projection hδ hG hx hy.1
  have hyx := dist_via_projection hδ hG hy hx.1
  rw [dist_comm py px] at hyx
  refine ⟨fun _ hq => dist_via_projection hδ hG hx hq, ?_, ?_⟩
  · rcases le_total (dist y py) (dist x px) with hdepth | hdepth
    · linarith only [hxy, hdepth, dist_triangle x y py]
    · linarith only [hyx, hdepth, dist_triangle y x px, dist_comm y x]
  · have hfour :=
      (_root_.GrassmannianYangyang.Hyperbolic.productBound_iff_fourPoint δ hδ.1).mp hδ x y py px
    rw [dist_comm py px] at hfour
    rcases le_total (dist x y + dist px py) (dist x px + dist y py) with hsum | hsum
    · rw [max_eq_right hsum] at hfour
      have hbound : dist px py ≤ 5 * δ + 2 * K := by
        linarith only [hxy, hyx, hfour]
      exact hbound.trans (le_max_left _ _)
    · rw [max_eq_left hsum] at hfour
      have hbound : dist px py ≤ dist x y - dist x px - dist y py + 10 * δ + 4 * K := by
        linarith only [hxy, hyx, hfour]
      exact hbound.trans (le_max_right _ _)

end GrassmannianYangyang.Library.Hyperbolic
