module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasiconvex
import GrassmannianYangyang.Frozen.Hyperbolic.SegmentGeometry
import GrassmannianYangyang.Frozen.Hyperbolic.ThinPolygons
import Mathlib.Tactic.Linarith

/-!
# Quasiconvexity of segments and closed-ball thickenings

Subsegments give zero quasiconvexity of a segment. Thin quadrilaterals show that
closed-ball thickenings increase the quasiconvexity constant by at most `8 * δ`.

This follows `quasiconvex_of_geodesic` and `quasiconvex_thickening` in Sébastien
Gouëzel's AFP theory `Morse_Gromov_Theorem` in the `Gromov_Hyperbolicity` entry,
supporting the quantitative Morse bound of Gouëzel–Shchur, arXiv:1810.04579.
-/

public section

open Set
open GrassmannianYangyang.Hyperbolic (ProductBound HasSegments SegmentBetween IsQuasiconvex)

namespace GrassmannianYangyang.Library.Hyperbolic

/-- A point on a segment is within the length of the segment of either endpoint. -/
private lemma segmentBetween_dist_le {X : Type*} [MetricSpace X] {H : Set X} {a b u : X}
    (hH : SegmentBetween H a b) (hu : u ∈ H) :
    dist u a ≤ dist a b ∧ dist u b ≤ dist a b := by
  obtain ⟨c, hc, rfl⟩ := hH
  rcases hu with ⟨t, ht, rfl⟩
  have h0 : (0 : ℝ) ∈ Icc 0 (dist a b) := ⟨le_rfl, dist_nonneg⟩
  have hL : dist a b ∈ Icc 0 (dist a b) := ⟨dist_nonneg, le_rfl⟩
  constructor
  · calc
      dist (c t) a = t := by
        simpa only [hc.1, sub_zero, abs_of_nonneg ht.1] using hc.2.2 t 0 ht h0
      _ ≤ dist a b := ht.2
  · calc
      dist (c t) b = -(t - dist a b) := by
        simpa only [hc.2.1, abs_of_nonpos (sub_nonpos.mpr ht.2)] using
          hc.2.2 t (dist a b) ht hL
      _ ≤ dist a b := by linarith only [ht.1]

/-- Every segment is zero-quasiconvex, and taking the union of closed radius-`r` balls
about a `K`-quasiconvex set gives a `(K + 8 * δ)`-quasiconvex set. -/
theorem quasiconvexThickening {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) :
    (∀ x y : X, ∀ G : Set X, SegmentBetween G x y → IsQuasiconvex 0 G) ∧
    (∀ K r : ℝ, ∀ G : Set X, IsQuasiconvex K G → 0 ≤ r →
      IsQuasiconvex (K + 8 * δ) (⋃ g ∈ G, Metric.closedBall g r)) := by
  constructor
  · intro x y G hG
    refine ⟨le_rfl, ?_⟩
    intro a b ha hb
    obtain ⟨H, hsub, hH⟩ :=
      (_root_.GrassmannianYangyang.Hyperbolic.segmentGeometry hG).2.2.2 a b ha hb |>.2
    exact ⟨H, hH, fun u hu => (Metric.infDist_zero_of_mem (hsub hu)).le⟩
  · intro K r G hG hr
    let V := ⋃ g ∈ G, Metric.closedBall g r
    change IsQuasiconvex (K + 8 * δ) V
    refine ⟨by linarith only [hG.1, hδ.1], ?_⟩
    intro y z hy hz
    obtain ⟨p, hp, hyp⟩ := mem_iUnion₂.mp hy
    obtain ⟨q, hq, hzq⟩ := mem_iUnion₂.mp hz
    obtain ⟨B, hB, hnearG⟩ := hG.2 p q hp hq
    have hsegments (a b : X) : ∃ H : Set X, SegmentBetween H a b := by
      obtain ⟨c, hc⟩ := hX a b
      exact ⟨c '' Icc 0 (dist a b), c, hc, rfl⟩
    obtain ⟨A, hA⟩ := hsegments y p
    obtain ⟨C, hC⟩ := hsegments q z
    obtain ⟨D, hD⟩ := hsegments y z
    have hAV : A ⊆ V := fun u hu =>
      mem_iUnion₂_of_mem hp (Metric.mem_closedBall.mpr <|
        (segmentBetween_dist_le hA hu).2.trans (Metric.mem_closedBall.mp hyp))
    have hCV : C ⊆ V := fun u hu =>
      mem_iUnion₂_of_mem hq (Metric.mem_closedBall.mpr <|
        (segmentBetween_dist_le hC hu).1.trans (dist_comm z q ▸ Metric.mem_closedBall.mp hzq))
    have hGV : G ⊆ V := fun g hg =>
      mem_iUnion₂_of_mem hg (Metric.mem_closedBall.mpr (by simpa only [dist_self] using hr))
    have hgeomA := _root_.GrassmannianYangyang.Hyperbolic.segmentGeometry hA
    have hcompact : IsCompact (A ∪ B ∪ C) :=
      (hgeomA.1.union (_root_.GrassmannianYangyang.Hyperbolic.segmentGeometry hB).1).union
        (_root_.GrassmannianYangyang.Hyperbolic.segmentGeometry hC).1
    have hnonempty : (A ∪ B ∪ C).Nonempty := ⟨y, Or.inl (Or.inl hgeomA.2.1)⟩
    refine ⟨D, hD, fun w hw => ?_⟩
    have hthin := (_root_.GrassmannianYangyang.Hyperbolic.thinPolygons hδ hX).2
      y p q z w A B C D hA hB hC hD hw
    obtain ⟨u, hu, hdist⟩ := hcompact.exists_infDist_eq_dist hnonempty w
    have huV : Metric.infDist u V ≤ K := by
      rcases hu with (huA | huB) | huC
      · rw [Metric.infDist_zero_of_mem (hAV huA)]
        exact hG.1
      · exact (Metric.infDist_le_infDist_of_subset hGV ⟨p, hp⟩).trans (hnearG u huB)
      · rw [Metric.infDist_zero_of_mem (hCV huC)]
        exact hG.1
    calc
      Metric.infDist w V ≤ Metric.infDist u V + dist w u :=
        Metric.infDist_le_infDist_add_dist
      _ ≤ K + 8 * δ := add_le_add huV (hdist ▸ hthin)

end GrassmannianYangyang.Library.Hyperbolic
