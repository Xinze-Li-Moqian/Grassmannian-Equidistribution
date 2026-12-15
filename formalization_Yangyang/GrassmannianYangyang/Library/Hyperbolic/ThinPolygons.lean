module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith

/-!
# Thin triangles and quadrilaterals in Gromov-hyperbolic spaces

In a `δ`-hyperbolic metric space (`ProductBound X δ`), two unit-speed geodesic segments
issuing from a common vertex `x` remain within `4 * δ` up to the Gromov product of their
terminal endpoints (`thin_triangles1`). Consequently, every point on one side of a geodesic
triangle lies within `4 * δ` of the union of the other two sides (`thin_triangles`), and in
a geodesic space (`HasSegments X`), every point on one side of a geodesic quadrilateral lies
within `8 * δ` of the union of the other three sides (`thin_quadrilaterals`).

Adapted from Sébastien Gouëzel's AFP entry `Morse_Gromov_Theorem`
(`Gromov_Hyperbolicity` / `Gromov_Hyperbolicity.thy`: `thin_triangles1`, `thin_triangles`,
and `thin_quadrilaterals`) and Gouëzel–Shchur, *A quantitative Morse lemma*,
arXiv:1810.04579.
-/

public section

open Set
open GrassmannianYangyang.Hyperbolic (ProductBound SegmentMap SegmentBetween HasSegments)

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

private lemma segmentMap_rev {X : Type*} [MetricSpace X] {c : ℝ → X} {x y : X}
    (hc : SegmentMap c x y) :
    SegmentMap (fun r => c (dist x y - r)) y x := by
  refine ⟨?_, ?_, ?_⟩
  · show c (dist x y - 0) = y
    rw [sub_zero, hc.2.1]
  · show c (dist x y - dist y x) = x
    rw [dist_comm, sub_self, hc.1]
  · intro s t hs ht
    have hs' : dist x y - s ∈ Icc 0 (dist x y) := by
      rw [dist_comm] at hs
      exact ⟨by linarith [hs.2], by linarith [hs.1]⟩
    have ht' : dist x y - t ∈ Icc 0 (dist x y) := by
      rw [dist_comm] at ht
      exact ⟨by linarith [ht.2], by linarith [ht.1]⟩
    rw [hc.2.2 (dist x y - s) (dist x y - t) hs' ht', sub_sub_sub_cancel_left, abs_sub_comm]

private lemma gromovProduct_segmentMap_left {X : Type*} [MetricSpace X] {c : ℝ → X} {x y : X}
    (hc : SegmentMap c x y) {s : ℝ} (hs : s ∈ Icc 0 (dist x y)) :
    Metric.gromovProduct x (c s) y = s := by
  rw [Metric.gromovProduct_eq, segmentMap_dist_left hc hs, segmentMap_dist_right hc hs]
  linarith

private lemma gromovProduct_segmentMap_right {X : Type*} [MetricSpace X] {c : ℝ → X} {x y : X}
    (hc : SegmentMap c x y) {s : ℝ} (hs : s ∈ Icc 0 (dist x y)) :
    Metric.gromovProduct x y (c s) = s := by
  rw [Metric.gromovProduct_eq, segmentMap_dist_left hc hs, dist_comm y (c s),
    segmentMap_dist_right hc hs]
  linarith

/-- Two unit-speed geodesic segments from the same initial vertex `x` stay within `4 * δ`
at equal parameter `s` up to the Gromov product `Metric.gromovProduct x y z`
(`thin_triangles1`). -/
theorem dist_le_four_mul_of_segmentMap {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) {x y z : X} {c₁ c₂ : ℝ → X}
    (hc₁ : SegmentMap c₁ x y) (hc₂ : SegmentMap c₂ x z)
    {s : ℝ} (hs0 : 0 ≤ s) (hs : s ≤ Metric.gromovProduct x y z) :
    dist (c₁ s) (c₂ s) ≤ 4 * δ := by
  have hs₁ : s ∈ Icc 0 (dist x y) := ⟨hs0, hs.trans (Metric.gromovProduct_le_dist_left x y z)⟩
  have hs₂ : s ∈ Icc 0 (dist x z) := ⟨hs0, hs.trans (Metric.gromovProduct_le_dist_right x y z)⟩
  have hgp_zv : Metric.gromovProduct x z (c₂ s) = s := gromovProduct_segmentMap_right hc₂ hs₂
  have hgp_uy : Metric.gromovProduct x (c₁ s) y = s := gromovProduct_segmentMap_left hc₁ hs₁
  have h1 : s - δ ≤ Metric.gromovProduct x y (c₂ s) := by
    have hhyp := hδ.2 y z (c₂ s) x
    have hmin : s ≤ min (Metric.gromovProduct x y z) (Metric.gromovProduct x z (c₂ s)) :=
      le_min hs hgp_zv.ge
    linarith
  have h2 : s - 2 * δ ≤ Metric.gromovProduct x (c₁ s) (c₂ s) := by
    have hhyp := hδ.2 (c₁ s) y (c₂ s) x
    have hmin : s - δ ≤
        min (Metric.gromovProduct x (c₁ s) y) (Metric.gromovProduct x y (c₂ s)) :=
      le_min (by linarith [hδ.1, hgp_uy]) h1
    linarith
  rw [Metric.gromovProduct_eq, segmentMap_dist_left hc₁ hs₁, segmentMap_dist_left hc₂ hs₂] at h2
  linarith

/-- Witness form of the `4 * δ` thin-triangle property: every point `u` on side `C` of a
geodesic triangle is within `4 * δ` of some point `v ∈ A ∪ B` (`thin_triangles`). -/
theorem exists_mem_union_dist_le_four_mul {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) {x y z u : X} {A B C : Set X}
    (hA : SegmentBetween A x y) (hB : SegmentBetween B y z)
    (hC : SegmentBetween C x z) (hu : u ∈ C) :
    ∃ v ∈ A ∪ B, dist u v ≤ 4 * δ := by
  rcases hC with ⟨cC, hcC, rfl⟩
  rcases hu with ⟨s, hs, rfl⟩
  by_cases hle : s ≤ Metric.gromovProduct x y z
  · rcases hA with ⟨cA, hcA, rfl⟩
    have hsA : s ∈ Icc 0 (dist x y) :=
      ⟨hs.1, hle.trans (Metric.gromovProduct_le_dist_left x y z)⟩
    refine ⟨cA s, Or.inl ⟨s, hsA, rfl⟩, ?_⟩
    rw [dist_comm]
    exact dist_le_four_mul_of_segmentMap hδ hcA hcC hs.1 hle
  · rcases hB with ⟨cB, hcB, rfl⟩
    set s' : ℝ := dist x z - s
    have hs'0 : 0 ≤ s' := sub_nonneg.mpr hs.2
    have hadd : Metric.gromovProduct x y z + Metric.gromovProduct z y x = dist x z := by
      rw [Metric.gromovProduct_eq, Metric.gromovProduct_eq, dist_comm z y, dist_comm z x,
        dist_comm y x]
      linarith
    have hs'le : s' ≤ Metric.gromovProduct z y x := by linarith
    have hs'B : dist y z - s' ∈ Icc 0 (dist y z) := by
      have hbd : s' ≤ dist z y := hs'le.trans (Metric.gromovProduct_le_dist_left z y x)
      rw [dist_comm z y] at hbd
      exact ⟨by linarith, by linarith⟩
    refine ⟨cB (dist y z - s'), Or.inr ⟨dist y z - s', hs'B, rfl⟩, ?_⟩
    have hrevB := segmentMap_rev hcB
    have hrevC := segmentMap_rev hcC
    have hdist := dist_le_four_mul_of_segmentMap hδ hrevB hrevC hs'0 hs'le
    have hCs : cC (dist x z - s') = cC s := by
      show cC (dist x z - (dist x z - s)) = cC s
      rw [sub_sub_cancel]
    rw [hCs, dist_comm] at hdist
    exact hdist

/-- Geodesic triangles in a `δ`-hyperbolic space are `4 * δ`-thin (`thin_triangles`). -/
theorem infDist_union_le_four_mul {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) {x y z u : X} {A B C : Set X}
    (hA : SegmentBetween A x y) (hB : SegmentBetween B y z)
    (hC : SegmentBetween C x z) (hu : u ∈ C) :
    Metric.infDist u (A ∪ B) ≤ 4 * δ := by
  rcases exists_mem_union_dist_le_four_mul hδ hA hB hC hu with ⟨v, hv, hdist⟩
  exact (Metric.infDist_le_dist_of_mem hv).trans hdist

/-- Witness form of the `8 * δ` thin-quadrilateral property in a geodesic `δ`-hyperbolic
space (`thin_quadrilaterals`). -/
theorem exists_mem_union_dist_le_eight_mul {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) {x y z t u : X} {A B C D : Set X}
    (hA : SegmentBetween A x y) (hB : SegmentBetween B y z)
    (hC : SegmentBetween C z t) (hD : SegmentBetween D x t) (hu : u ∈ D) :
    ∃ w ∈ A ∪ B ∪ C, dist u w ≤ 8 * δ := by
  rcases hX x z with ⟨cDiag, hcDiag⟩
  set E : Set X := cDiag '' Icc 0 (dist x z)
  have hE : SegmentBetween E x z := ⟨cDiag, hcDiag, rfl⟩
  rcases exists_mem_union_dist_le_four_mul hδ hE hC hD hu with ⟨v, hv, huv⟩
  rcases hv with hvE | hvC
  · rcases exists_mem_union_dist_le_four_mul hδ hA hB hE hvE with ⟨w, hw, hvw⟩
    refine ⟨w, Or.inl hw, ?_⟩
    linarith [dist_triangle u v w]
  · exact ⟨v, Or.inr hvC, by linarith [hδ.1]⟩

/-- Geodesic quadrilaterals in a geodesic `δ`-hyperbolic space are `8 * δ`-thin
(`thin_quadrilaterals`). -/
theorem infDist_union_le_eight_mul {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) {x y z t u : X} {A B C D : Set X}
    (hA : SegmentBetween A x y) (hB : SegmentBetween B y z)
    (hC : SegmentBetween C z t) (hD : SegmentBetween D x t) (hu : u ∈ D) :
    Metric.infDist u (A ∪ B ∪ C) ≤ 8 * δ := by
  rcases exists_mem_union_dist_le_eight_mul hδ hX hA hB hC hD hu with ⟨w, hw, hdist⟩
  exact (Metric.infDist_le_dist_of_mem hw).trans hdist

/-- Library provider for `GE-X-morse-ThinPolygons`: `4 * δ`-thinness of geodesic triangles
and `8 * δ`-thinness of geodesic quadrilaterals (`Gromov_Hyperbolicity.thy`:
`thin_triangles1`, `thin_triangles`, and `thin_quadrilaterals`). -/
theorem thinPolygons {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) :
    (∀ x y z u : X, ∀ A B C : Set X,
      SegmentBetween A x y → SegmentBetween B y z → SegmentBetween C x z → u ∈ C →
      Metric.infDist u (A ∪ B) ≤ 4 * δ) ∧
    (∀ x y z t u : X, ∀ A B C D : Set X,
      SegmentBetween A x y → SegmentBetween B y z → SegmentBetween C z t →
      SegmentBetween D x t → u ∈ D → Metric.infDist u (A ∪ B ∪ C) ≤ 8 * δ) :=
  ⟨fun _ _ _ _ _ _ _ hA hB hC hu => infDist_union_le_four_mul hδ hA hB hC hu,
    fun _ _ _ _ _ _ _ _ _ hA hB hC hD hu => infDist_union_le_eight_mul hδ hX hA hB hC hD hu⟩

end GrassmannianYangyang.Library.Hyperbolic
