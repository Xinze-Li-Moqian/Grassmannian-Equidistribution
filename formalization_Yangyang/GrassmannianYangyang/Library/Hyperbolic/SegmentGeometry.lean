module

public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Geometry of geodesic segments in a metric space

Basic topological, metric, and subsegment properties of geodesic segments defined via
unit-speed parametrizations (`SegmentBetween`): compactness, endpoint membership,
the endpoint-coordinate distance identity `dist u v = |dist x u - dist x v|`, and
existence of oriented geodesic subsegments between any two points of the segment.

Adapted from Sébastien Gouëzel's AFP entry `Morse_Gromov_Theorem`
(`Gromov_Hyperbolicity` / `Isometries.thy`: `geodesic_segment_endpoints`,
`geodesic_segment_dist`, `dist_along_geodesic_wrt_endpoint`,
`geodesic_subsegment_exists`, and `geodesic_segment_topology`) and Gouëzel–Shchur,
*A quantitative Morse lemma*, arXiv:1810.04579.
-/

public section

open Set
open GrassmannianYangyang.Hyperbolic (SegmentMap SegmentBetween)

namespace GrassmannianYangyang.Library.Hyperbolic

private lemma segmentMap_dist_left {X : Type*} [MetricSpace X] {c : ℝ → X} {x y : X}
    (hc : SegmentMap c x y) {t : ℝ} (ht : t ∈ Icc 0 (dist x y)) :
    dist x (c t) = t := by
  have h0 : (0 : ℝ) ∈ Icc 0 (dist x y) := ⟨le_rfl, dist_nonneg⟩
  rw [← hc.1, hc.2.2 0 t h0 ht, zero_sub, abs_neg, abs_of_nonneg ht.1]

private lemma continuousOn_of_segmentMap {X : Type*} [MetricSpace X] {c : ℝ → X} {x y : X}
    (hc : SegmentMap c x y) :
    ContinuousOn c (Icc 0 (dist x y)) := by
  rw [Metric.continuousOn_iff]
  intro s hs ε hε
  refine ⟨ε, hε, fun t ht hst => ?_⟩
  rw [hc.2.2 t s ht hs, ← Real.dist_eq]
  exact hst

private lemma exists_subsegment_of_le {X : Type*} [MetricSpace X] {c : ℝ → X} {x y : X}
    (hc : SegmentMap c x y) {s t : ℝ} (hs : s ∈ Icc 0 (dist x y))
    (ht : t ∈ Icc 0 (dist x y)) (hst : s ≤ t) :
    ∃ H : Set X, H ⊆ c '' Icc 0 (dist x y) ∧ SegmentBetween H (c s) (c t) := by
  have hd : dist (c s) (c t) = t - s := by
    rw [hc.2.2 s t hs ht, abs_of_nonpos (sub_nonpos.mpr hst), neg_sub]
  have hmem : ∀ r ∈ Icc 0 (dist (c s) (c t)), s + r ∈ Icc 0 (dist x y) := by
    intro r hr
    rw [hd] at hr
    exact ⟨by linarith [hs.1, hr.1], by linarith [ht.2, hr.2]⟩
  let c' : ℝ → X := fun r => c (s + r)
  refine ⟨c' '' Icc 0 (dist (c s) (c t)), ?_, c', ?_, rfl⟩
  · rintro _ ⟨r, hr, rfl⟩
    exact ⟨s + r, hmem r hr, rfl⟩
  · refine ⟨?_, ?_, ?_⟩
    · show c (s + 0) = c s
      rw [add_zero]
    · show c (s + dist (c s) (c t)) = c t
      rw [hd, add_sub_cancel]
    · intro r₁ r₂ hr₁ hr₂
      show dist (c (s + r₁)) (c (s + r₂)) = |r₁ - r₂|
      rw [hc.2.2 (s + r₁) (s + r₂) (hmem r₁ hr₁) (hmem r₂ hr₂), add_sub_add_left_eq_sub]

private lemma exists_subsegment_of_ge {X : Type*} [MetricSpace X] {c : ℝ → X} {x y : X}
    (hc : SegmentMap c x y) {s t : ℝ} (hs : s ∈ Icc 0 (dist x y))
    (ht : t ∈ Icc 0 (dist x y)) (hts : t ≤ s) :
    ∃ H : Set X, H ⊆ c '' Icc 0 (dist x y) ∧ SegmentBetween H (c s) (c t) := by
  have hd : dist (c s) (c t) = s - t := by
    rw [hc.2.2 s t hs ht, abs_of_nonneg (sub_nonneg.mpr hts)]
  have hmem : ∀ r ∈ Icc 0 (dist (c s) (c t)), s - r ∈ Icc 0 (dist x y) := by
    intro r hr
    rw [hd] at hr
    exact ⟨by linarith [ht.1, hr.2], by linarith [hs.2, hr.1]⟩
  let c' : ℝ → X := fun r => c (s - r)
  refine ⟨c' '' Icc 0 (dist (c s) (c t)), ?_, c', ?_, rfl⟩
  · rintro _ ⟨r, hr, rfl⟩
    exact ⟨s - r, hmem r hr, rfl⟩
  · refine ⟨?_, ?_, ?_⟩
    · show c (s - 0) = c s
      rw [sub_zero]
    · show c (s - dist (c s) (c t)) = c t
      rw [hd, sub_sub_cancel]
    · intro r₁ r₂ hr₁ hr₂
      show dist (c (s - r₁)) (c (s - r₂)) = |r₁ - r₂|
      rw [hc.2.2 (s - r₁) (s - r₂) (hmem r₁ hr₁) (hmem r₂ hr₂),
        sub_sub_sub_cancel_left, abs_sub_comm]

/-- A geodesic segment between two points in a metric space is compact
(`geodesic_segment_topology`). -/
theorem isCompact_of_segmentBetween {X : Type*} [MetricSpace X] {G : Set X} {x y : X}
    (hG : SegmentBetween G x y) :
    IsCompact G := by
  rcases hG with ⟨c, hc, rfl⟩
  exact isCompact_Icc.image_of_continuousOn (continuousOn_of_segmentMap hc)

/-- The initial endpoint of a geodesic segment belongs to the segment
(`geodesic_segment_endpoints`). -/
theorem left_mem_of_segmentBetween {X : Type*} [MetricSpace X] {G : Set X} {x y : X}
    (hG : SegmentBetween G x y) :
    x ∈ G := by
  rcases hG with ⟨c, hc, rfl⟩
  exact ⟨0, ⟨le_rfl, dist_nonneg⟩, hc.1⟩

/-- The terminal endpoint of a geodesic segment belongs to the segment
(`geodesic_segment_endpoints`). -/
theorem right_mem_of_segmentBetween {X : Type*} [MetricSpace X] {G : Set X} {x y : X}
    (hG : SegmentBetween G x y) :
    y ∈ G := by
  rcases hG with ⟨c, hc, rfl⟩
  exact ⟨dist x y, ⟨dist_nonneg, le_rfl⟩, hc.2.1⟩

/-- Distance between two points on a geodesic segment equals the absolute difference of
their distances from the initial endpoint (`dist_along_geodesic_wrt_endpoint`). -/
theorem dist_eq_abs_sub_of_segmentBetween {X : Type*} [MetricSpace X] {G : Set X} {x y u v : X}
    (hG : SegmentBetween G x y) (hu : u ∈ G) (hv : v ∈ G) :
    dist u v = |dist x u - dist x v| := by
  rcases hG with ⟨c, hc, rfl⟩
  rcases hu with ⟨s, hs, rfl⟩
  rcases hv with ⟨t, ht, rfl⟩
  rw [segmentMap_dist_left hc hs, segmentMap_dist_left hc ht, hc.2.2 s t hs ht]

/-- Any two points on a geodesic segment are joined by an oriented geodesic subsegment
contained in the original segment (`geodesic_subsegment_exists`). -/
theorem exists_subsegment_of_segmentBetween {X : Type*} [MetricSpace X] {G : Set X} {x y u v : X}
    (hG : SegmentBetween G x y) (hu : u ∈ G) (hv : v ∈ G) :
    ∃ H : Set X, H ⊆ G ∧ SegmentBetween H u v := by
  rcases hG with ⟨c, hc, rfl⟩
  rcases hu with ⟨s, hs, rfl⟩
  rcases hv with ⟨t, ht, rfl⟩
  rcases le_total s t with hst | hts
  · exact exists_subsegment_of_le hc hs ht hst
  · exact exists_subsegment_of_ge hc hs ht hts

/-- Library provider for `GE-X-morse-SegmentGeometry`: compactness, endpoint membership,
endpoint-coordinate distance identity, and oriented subsegments for a geodesic segment
(`Isometries.thy`: `geodesic_segment_endpoints`, `geodesic_segment_dist`,
`dist_along_geodesic_wrt_endpoint`, `geodesic_subsegment_exists`, and
`geodesic_segment_topology`). -/
theorem segmentGeometry {X : Type*} [MetricSpace X] {G : Set X} {x y : X}
    (hG : SegmentBetween G x y) :
    IsCompact G ∧ x ∈ G ∧ y ∈ G ∧
    (∀ u v : X, u ∈ G → v ∈ G →
      dist u v = |dist x u - dist x v| ∧
        ∃ H : Set X, H ⊆ G ∧ SegmentBetween H u v) :=
  ⟨isCompact_of_segmentBetween hG,
    left_mem_of_segmentBetween hG,
    right_mem_of_segmentBetween hG,
    fun _ _ hu hv =>
      ⟨dist_eq_abs_sub_of_segmentBetween hG hu hv,
        exists_subsegment_of_segmentBetween hG hu hv⟩⟩

end GrassmannianYangyang.Library.Hyperbolic
