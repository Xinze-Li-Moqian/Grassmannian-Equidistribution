module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith

/-!
# Distance bounds for points on a triangle side in a Gromov-hyperbolic space

General metric-space and Gromov-hyperbolic estimates comparing distances from a vertex
to a geodesic segment side with the Gromov product and opposite side lengths.

Adapted from Sébastien Gouëzel's AFP entry `Morse_Gromov_Theorem`
(`Gromov_Hyperbolicity.thy`: `Gromov_product_le_infdist`, `dist_triangle_side_middle`,
`infdist_triangle_side`, and `dist_le_max_dist_triangle`) and Gouëzel–Shchur,
*A quantitative Morse lemma*, arXiv:1810.04579.
-/

@[expose] public noncomputable section

open Set
open GrassmannianYangyang.Hyperbolic

namespace GrassmannianYangyang.Library.Hyperbolic

private lemma segmentMap_dist_left {X : Type*} [MetricSpace X] {c : ℝ → X} {x y : X}
    (hc : SegmentMap c x y) {t : ℝ} (ht : t ∈ Icc 0 (dist x y)) :
    dist x (c t) = t := by
  have h0 : (0 : ℝ) ∈ Icc 0 (dist x y) := ⟨le_rfl, dist_nonneg⟩
  rw [← hc.1, hc.2.2 0 t h0 ht, zero_sub, abs_neg, abs_of_nonneg ht.1]

private lemma segmentMap_dist_right {X : Type*} [MetricSpace X] {c : ℝ → X} {x y : X}
    (hc : SegmentMap c x y) {t : ℝ} (ht : t ∈ Icc 0 (dist x y)) :
    dist (c t) y = dist x y - t := by
  have h1 : dist x y ∈ Icc 0 (dist x y) := ⟨dist_nonneg, le_rfl⟩
  have hy := hc.2.2 t (dist x y) ht h1
  rw [hc.2.1, abs_of_nonpos (sub_nonpos.mpr ht.2), neg_sub] at hy
  exact hy

private lemma segmentMap_dist_add_dist {X : Type*} [MetricSpace X] {c : ℝ → X} {x y m : X}
    (hc : SegmentMap c x y) (hm : m ∈ c '' Icc 0 (dist x y)) :
    dist x m + dist m y = dist x y := by
  rcases hm with ⟨t, ht, rfl⟩
  rw [segmentMap_dist_left hc ht, segmentMap_dist_right hc ht, add_sub_cancel]

private lemma segmentMap_image_nonempty {X : Type*} [MetricSpace X] {c : ℝ → X} {x y : X}
    (hc : SegmentMap c x y) :
    (c '' Icc 0 (dist x y)).Nonempty :=
  ⟨x, 0, ⟨le_rfl, dist_nonneg⟩, hc.1⟩

/-- Upper bound for the distance from a vertex `z` to the Gromov-product center on an
opposite geodesic segment `c` from `x` to `y` (`dist_triangle_side_middle`). -/
theorem dist_triangleSide_middle {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) {x y z : X} {c : ℝ → X} (hc : SegmentMap c x y) :
    dist z (c (Metric.gromovProduct x z y)) ≤ Metric.gromovProduct z x y + 2 * δ := by
  set t : ℝ := Metric.gromovProduct x z y
  set m : X := c t
  have ht : t ∈ Icc 0 (dist x y) :=
    ⟨Metric.gromovProduct_nonneg x z y, Metric.gromovProduct_le_dist_right x z y⟩
  have hxm : dist x m = t := segmentMap_dist_left hc ht
  have hmy : dist m y = dist x y - t := segmentMap_dist_right hc ht
  have hhyp := hδ.2 x z y m
  have hmx : dist m x = t := by rw [dist_comm, hxm]
  have ht_eq : t = (dist x z + dist x y - dist z y) / 2 := Metric.gromovProduct_eq x z y
  have hzx : dist z x = dist x z := dist_comm z x
  have hmz : dist m z = dist z m := dist_comm m z
  have hxz : Metric.gromovProduct m x z = (dist z m - Metric.gromovProduct z x y) / 2 := by
    rw [Metric.gromovProduct_eq, Metric.gromovProduct_eq, hmx]
    linarith
  have hzy : Metric.gromovProduct m z y = (dist z m - Metric.gromovProduct z x y) / 2 := by
    rw [Metric.gromovProduct_eq, Metric.gromovProduct_eq, hmy]
    linarith
  have hxy : Metric.gromovProduct m x y = 0 := by
    rw [Metric.gromovProduct_eq, hmx, hmy]
    linarith
  rw [hxz, hzy, hxy, min_self] at hhyp
  linarith

/-- Lower bound comparing the Gromov product at `z` to the infimum distance from `z` to a
geodesic segment from `x` to `y` (`Gromov_product_le_infdist`). -/
theorem gromovProduct_le_infDist_segment {X : Type*} [MetricSpace X] {x y z : X}
    {c : ℝ → X} (hc : SegmentMap c x y) :
    Metric.gromovProduct z x y ≤ Metric.infDist z (c '' Icc 0 (dist x y)) := by
  rw [Metric.le_infDist (segmentMap_image_nonempty hc)]
  intro m hm
  have hadd : dist x m + dist m y = dist x y := segmentMap_dist_add_dist hc hm
  have h1 : dist z x ≤ dist z m + dist m x := dist_triangle z m x
  have h2 : dist z y ≤ dist z m + dist m y := dist_triangle z m y
  have hmx : dist m x = dist x m := dist_comm m x
  rw [Metric.gromovProduct_eq]
  linarith

/-- Upper bound comparing the infimum distance from `z` to a geodesic segment from `x` to `y`
with the Gromov product plus `2 * δ` (`infdist_triangle_side`). -/
theorem infDist_segment_le_gromovProduct_add {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) {x y z : X} {c : ℝ → X} (hc : SegmentMap c x y) :
    Metric.infDist z (c '' Icc 0 (dist x y)) ≤ Metric.gromovProduct z x y + 2 * δ := by
  have hmem : c (Metric.gromovProduct x z y) ∈ c '' Icc 0 (dist x y) :=
    ⟨Metric.gromovProduct x z y,
      ⟨Metric.gromovProduct_nonneg x z y, Metric.gromovProduct_le_dist_right x z y⟩, rfl⟩
  exact (Metric.infDist_le_dist_of_mem hmem).trans (dist_triangleSide_middle hδ hc)

/-- Any point on a geodesic segment from `x` to `y` lies within `max (dist x z) (dist y z) + δ`
of `z` (`dist_le_max_dist_triangle`). -/
theorem dist_le_max_dist_triangle {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) {x y z m : X} {c : ℝ → X} (hc : SegmentMap c x y)
    (hm : m ∈ c '' Icc 0 (dist x y)) :
    dist m z ≤ max (dist x z) (dist y z) + δ := by
  by_cases hmx : dist m x ≤ δ
  · have htri : dist m z ≤ dist m x + dist x z := dist_triangle m x z
    have hmax : dist x z ≤ max (dist x z) (dist y z) := le_max_left _ _
    linarith
  · by_cases hmy : dist m y ≤ δ
    · have htri : dist m z ≤ dist m y + dist y z := dist_triangle m y z
      have hmax : dist y z ≤ max (dist x z) (dist y z) := le_max_right _ _
      linarith
    · have hadd : dist x m + dist m y = dist x y := segmentMap_dist_add_dist hc hm
      have hhyp := hδ.2 x m y z
      have hmx_comm : dist m x = dist x m := dist_comm m x
      have hmz_comm : dist m z = dist z m := dist_comm m z
      have hxz_comm : dist x z = dist z x := dist_comm x z
      have hyz_comm : dist y z = dist z y := dist_comm y z
      have hle_left : dist x z ≤ max (dist x z) (dist y z) := le_max_left _ _
      have hle_right : dist y z ≤ max (dist x z) (dist y z) := le_max_right _ _
      rcases le_total (Metric.gromovProduct z x m) (Metric.gromovProduct z m y) with hgp | hgp
      · rw [min_eq_left hgp, Metric.gromovProduct_eq, Metric.gromovProduct_eq] at hhyp
        linarith
      · rw [min_eq_right hgp, Metric.gromovProduct_eq, Metric.gromovProduct_eq] at hhyp
        linarith

/-- Library provider for `GE-X-morse-TriangleSide`: triangle-side distance bounds in a
`δ`-hyperbolic space (`Gromov_Hyperbolicity.thy`: `Gromov_product_le_infdist`,
`dist_triangle_side_middle`, `infdist_triangle_side`, and `dist_le_max_dist_triangle`). -/
theorem triangleSideBounds {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) {x y z : X} {c : ℝ → X} (hc : SegmentMap c x y) :
    let G : Set X := c '' Icc 0 (dist x y)
    (dist z (c (Metric.gromovProduct x z y)) ≤ Metric.gromovProduct z x y + 2 * δ) ∧
    (Metric.gromovProduct z x y ≤ Metric.infDist z G ∧
      Metric.infDist z G ≤ Metric.gromovProduct z x y + 2 * δ) ∧
    (∀ m : X, m ∈ G → dist m z ≤ max (dist x z) (dist y z) + δ) :=
  ⟨dist_triangleSide_middle hδ hc,
    ⟨gromovProduct_le_infDist_segment hc, infDist_segment_le_gromovProduct_add hδ hc⟩,
    fun _ hm => dist_le_max_dist_triangle hδ hc hm⟩

end GrassmannianYangyang.Library.Hyperbolic
