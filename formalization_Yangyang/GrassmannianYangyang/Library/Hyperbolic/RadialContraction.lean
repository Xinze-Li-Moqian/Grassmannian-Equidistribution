module

public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap
import GrassmannianYangyang.Frozen.Hyperbolic.FourPoint
import GrassmannianYangyang.Frozen.Hyperbolic.ProjectionBounds
import GrassmannianYangyang.Frozen.Hyperbolic.QuasiconvexThickening
import GrassmannianYangyang.Frozen.Hyperbolic.ThickProjection
import Mathlib.Tactic.Linarith

/-!
# Contraction at equal radius along projection segments

This follows `geodesic_projection_exp_contracting_aux` in Sébastien Gouëzel's AFP
theory `Morse_Gromov_Theorem` (entry `Gromov_Hyperbolicity`, lines 488–616).
It supports the quantitative Morse lemma of Gouëzel and Shchur,
*A corrected quantitative version of the Morse lemma*, arXiv:1810.04579.
The two radial parametrizations are explicit and may be chosen independently.
-/

public section

open Set
open GrassmannianYangyang.Hyperbolic
  (HasSegments IsProjection ProductBound SegmentBetween SegmentMap productBound_iff_fourPoint
    projectionBounds quasiconvexThickening thickProjection)

namespace GrassmannianYangyang.Library.Hyperbolic

private lemma projection_dist_le {X : Type*} [MetricSpace X] {G : Set X} {x p q : X}
    (hp : IsProjection G x p) (hq : q ∈ G) : dist p x ≤ dist q x := by
  rw [dist_comm p x, dist_comm q x, hp.2]
  exact Metric.infDist_le_dist_of_mem hq

/-- At depth `M` on a projection segment, the endpoint product is at least `M`
from every basepoint in the projection set. -/
private lemma radial_product_lower {X : Type*} [MetricSpace X] {G : Set X} {p x : X}
    (hp : IsProjection G x p) {c : ℝ → X} (hc : SegmentMap c p x)
    {M : ℝ} (hM : 0 ≤ M) (hMx : M ≤ dist p x) :
    dist p (c M) = M ∧ ∀ q ∈ G, M ≤ Metric.gromovProduct q (c M) x := by
  have hzero : (0 : ℝ) ∈ Icc 0 (dist p x) := ⟨le_rfl, dist_nonneg⟩
  have hdepth : dist p (c M) = M := by
    simpa only [hc.1, dist_comm (c M) p, sub_zero, abs_of_nonneg hM] using
      hc.2.2 M 0 ⟨hM, hMx⟩ hzero
  have htail : dist (c M) x = dist p x - M := by
    simpa only [hc.2.1, dist_comm x (c M), abs_of_nonneg (sub_nonneg.mpr hMx)] using
      hc.2.2 (dist p x) M ⟨dist_nonneg, le_rfl⟩ ⟨hM, hMx⟩
  have hthick : (⋃ q ∈ G, Metric.closedBall q 0) = G := by
    ext q
    simp only [Metric.closedBall_zero, mem_iUnion, mem_singleton_iff]
    constructor
    · rintro ⟨g, hg, hqg⟩
      exact hqg.symm ▸ hg
    · exact fun hq => ⟨q, hq, rfl⟩
  have hproj : IsProjection G (c M) p := by
    simpa only [hthick, hc.1] using (thickProjection hp hc (D := 0) le_rfl hM hMx).1
  refine ⟨hdepth, fun q hq => ?_⟩
  rw [Metric.gromovProduct_eq, htail]
  linarith only [hdepth, projection_dist_le hproj hq, projection_dist_le hp hq]

/-- Three consecutive product bounds at one basepoint lose at most two copies of
the hyperbolicity parameter when combined. -/
private lemma product_lower_along_four {X : Type*} [MetricSpace X] {δ M : ℝ}
    (hδ : ProductBound X δ) {q a b c d : X}
    (hab : M ≤ Metric.gromovProduct q a b) (hbc : M ≤ Metric.gromovProduct q b c)
    (hcd : M ≤ Metric.gromovProduct q c d) :
    M - 2 * δ ≤ Metric.gromovProduct q a d := by
  have hac := (sub_le_sub_right (le_min hab hbc) δ).trans (hδ.2 a b c q)
  have hmin := le_min hac ((sub_le_self M hδ.1).trans hcd)
  linarith only [(sub_le_sub_right hmin δ).trans (hδ.2 a c d q)]

/-- Nearby points with sufficiently deep projections onto a geodesic segment
have distance at most `5 * η` at radius `M` on their respective radial segments. -/
theorem radialContraction {X : Type*} [MetricSpace X] {δ η C M : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ ≤ η) (hC : 0 ≤ C)
    {G : Set X} {g₀ g₁ x y px py : X} (hG : SegmentBetween G g₀ g₁)
    (hx : IsProjection G x px) (hy : IsProjection G y py)
    {c d : ℝ → X} (hc : SegmentMap c px x) (hd : SegmentMap d py y)
    (hxy : dist x y ≤ 10 * η + C) (hM : 15 * η / 2 ≤ M)
    (hMx : M + 5 * η + C / 2 ≤ dist px x) (hMy : M + 5 * η + C / 2 ≤ dist py y) :
    dist (c M) (d M) ≤ 5 * η := by
  have hη0 := hδ.1.trans hη
  have hM0 : 0 ≤ M := by linarith only [hη0, hM]
  have hsum : 2 * M ≤ dist px x + dist py y - dist x y := by
    linarith only [hMx, hMy, hxy]
  have hsep : dist px py ≤ 2 * M - 10 * η := by
    have hG0 := (quasiconvexThickening hδ hX).1 g₀ g₁ G hG
    have hb := (projectionBounds hδ hG0 hx hy).2.2
    rw [dist_comm x px, dist_comm y py] at hb
    apply hb.trans (max_le _ _)
    · linarith only [hη, hM]
    · linarith only [hsum, hη, hη0, hM]
  obtain ⟨hcx, hcxProd⟩ := radial_product_lower hx hc hM0 (by linarith only [hη0, hC, hMx])
  obtain ⟨hdy, hdyProd⟩ := radial_product_lower hy hd hM0 (by linarith only [hη0, hC, hMy])
  have hmid : ∀ q ∈ G, M ≤ Metric.gromovProduct q x y := by
    intro q hq
    rw [Metric.gromovProduct_eq]
    linarith only [hsum, projection_dist_le hx hq, projection_dist_le hy hq]
  have hproducts : ∀ q ∈ G, M - 2 * δ ≤ Metric.gromovProduct q (c M) (d M) := by
    intro q hq
    apply product_lower_along_four hδ (hcxProd q hq) (hmid q hq)
    simpa only [Metric.gromovProduct_comm q y (d M)] using hdyProd q hq
  have hcrossX : M - 4 * η + dist (c M) (d M) ≤ dist px (d M) := by
    have hp := hproducts px hx.1
    rw [Metric.gromovProduct_eq, hcx] at hp
    linarith only [hp, hη]
  have hcrossY : M - 4 * η + dist (c M) (d M) ≤ dist py (c M) := by
    have hp := hproducts py hy.1
    rw [Metric.gromovProduct_eq, hdy] at hp
    linarith only [hp, hη]
  have hquad := (productBound_iff_fourPoint δ hδ.1).mp hδ px py (d M) (c M)
  rw [hcx, hdy, dist_comm (d M) (c M)] at hquad
  rcases le_total (dist px py + dist (c M) (d M)) (M + M) with h | h
  · rw [max_eq_right h] at hquad
    linarith only [hquad, hcrossX, hcrossY, hη]
  · rw [max_eq_left h] at hquad
    linarith only [hquad, hcrossX, hcrossY, hsep, hη, hη0]

end GrassmannianYangyang.Library.Hyperbolic
