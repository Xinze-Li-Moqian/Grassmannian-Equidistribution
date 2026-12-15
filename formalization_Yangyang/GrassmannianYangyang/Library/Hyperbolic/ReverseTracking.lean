module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Order.IntermediateValue

/-!
# Reverse tracking for continuous paths near a geodesic segment

If a continuous path with the same endpoints as a geodesic segment in a
`δ`-hyperbolic metric space lies within distance `D` of the segment, then
every point of the segment lies within distance `D + δ` of the path image.

This follows the reverse estimate in `Morse_Gromov_theorem_aux2` from
Sébastien Gouëzel's AFP entry `Morse_Gromov_Theorem` (`Gromov_Hyperbolicity`)
and Gouëzel–Shchur, arXiv:1810.04579.
-/

public section

open Set
open GrassmannianYangyang.Hyperbolic (ProductBound SegmentMap)

namespace GrassmannianYangyang.Library.Hyperbolic

/-- A unit-speed geodesic segment map is continuous on its parameter interval. -/
private lemma continuousOn_of_segmentMap {X : Type*} [MetricSpace X]
    {c : ℝ → X} {u v : X} (hc : SegmentMap c u v) :
    ContinuousOn c (Icc 0 (dist u v)) := by
  rw [Metric.continuousOn_iff]
  intro s hs ε hε
  refine ⟨ε, hε, fun t ht hst => ?_⟩
  rw [hc.2.2 t s ht hs, ← Real.dist_eq]
  exact hst

/-- In a `δ`-hyperbolic space, a point on a geodesic subsegment is within `δ` of
the maximum distance from its endpoints to any target point. -/
private lemma dist_le_max_dist_of_segmentMap {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) {c : ℝ → X} {p q y : X} (hc : SegmentMap c p q)
    {tm t tM : ℝ} (htm0 : 0 ≤ tm) (htm : tm ≤ t) (htM : t ≤ tM)
    (htML : tM ≤ dist p q) :
    dist (c t) y ≤ max (dist (c tm) y) (dist (c tM) y) + δ := by
  have htm_mem : tm ∈ Icc 0 (dist p q) := ⟨htm0, htm.trans (htM.trans htML)⟩
  have ht_mem : t ∈ Icc 0 (dist p q) := ⟨htm0.trans htm, htM.trans htML⟩
  have htM_mem : tM ∈ Icc 0 (dist p q) := ⟨(htm0.trans htm).trans htM, htML⟩
  have h_xu : dist (c t) (c tm) = t - tm := by
    rw [hc.2.2 t tm ht_mem htm_mem, abs_of_nonneg (sub_nonneg.mpr htm)]
  have h_xv : dist (c t) (c tM) = tM - t := by
    rw [hc.2.2 t tM ht_mem htM_mem, abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr htM)]
  have h_uv : dist (c tm) (c tM) = tM - tm := by
    rw [hc.2.2 tm tM htm_mem htM_mem, abs_sub_comm,
      abs_of_nonneg (sub_nonneg.mpr (htm.trans htM))]
  have hgp_zero : Metric.gromovProduct (c t) (c tm) (c tM) = 0 := by
    rw [Metric.gromovProduct_eq, h_xu, h_xv, h_uv]
    linarith
  have hbound := hδ.2 (c tm) y (c tM) (c t)
  rw [hgp_zero, sub_le_iff_le_add, zero_add, min_le_iff] at hbound
  rcases hbound with hleft | hright
  · rw [Metric.gromovProduct_eq] at hleft
    have htri := dist_triangle (c t) (c tm) y
    have hle : dist (c t) y ≤ dist (c tm) y + δ := by linarith
    exact hle.trans (add_le_add (le_max_left _ _) le_rfl)
  · rw [Metric.gromovProduct_eq, dist_comm y (c tM)] at hright
    have htri := dist_triangle (c t) (c tM) y
    have hle : dist (c t) y ≤ dist (c tM) y + δ := by linarith
    exact hle.trans (add_le_add (le_max_right _ _) le_rfl)

/-- Connectedness produces a point on the continuous path within `D` of both halves
of the geodesic segment split at `t`. -/
private lemma exists_bridge_of_near_segment {X : Type*} [MetricSpace X] {D a b t : ℝ}
    (hD : 0 ≤ D) (hab : a ≤ b) {f c : ℝ → X}
    (hf : ContinuousOn f (Icc a b)) (hc : SegmentMap c (f a) (f b))
    (ht : t ∈ Icc 0 (dist (f a) (f b)))
    (hnear : ∀ s : ℝ, s ∈ Icc a b →
      Metric.infDist (f s) (c '' Icc 0 (dist (f a) (f b))) ≤ D) :
    ∃ s ∈ Icc a b,
      Metric.infDist (f s) (c '' Icc 0 t) ≤ D ∧
      Metric.infDist (f s) (c '' Icc t (dist (f a) (f b))) ≤ D := by
  let L : ℝ := dist (f a) (f b)
  let G : Set X := c '' Icc 0 L
  let Gm : Set X := c '' Icc 0 t
  let GM : Set X := c '' Icc t L
  let Am : Set ℝ := Icc a b ∩ (fun s => Metric.infDist (f s) Gm) ⁻¹' Iic D
  let AM : Set ℝ := Icc a b ∩ (fun s => Metric.infDist (f s) GM) ⁻¹' Iic D
  have hc_cont : ContinuousOn c (Icc 0 L) := continuousOn_of_segmentMap hc
  have hG_comp : IsCompact G := isCompact_Icc.image_of_continuousOn hc_cont
  have hG_ne : G.Nonempty := ⟨c 0, 0, ⟨le_rfl, dist_nonneg⟩, rfl⟩
  have hAm_closed : IsClosed Am :=
    ((Metric.continuous_infDist_pt Gm).comp_continuousOn hf).preimage_isClosed_of_isClosed
      isClosed_Icc isClosed_Iic
  have hAM_closed : IsClosed AM :=
    ((Metric.continuous_infDist_pt GM).comp_continuousOn hf).preimage_isClosed_of_isClosed
      isClosed_Icc isClosed_Iic
  have ha_Am : a ∈ Icc a b ∩ Am := by
    refine ⟨⟨le_rfl, hab⟩, ⟨le_rfl, hab⟩, ?_⟩
    have hfa : f a ∈ Gm := ⟨0, ⟨le_rfl, ht.1⟩, hc.1⟩
    rw [mem_preimage, mem_Iic, Metric.infDist_zero_of_mem hfa]
    exact hD
  have hb_AM : b ∈ Icc a b ∩ AM := by
    refine ⟨⟨hab, le_rfl⟩, ⟨hab, le_rfl⟩, ?_⟩
    have hfb : f b ∈ GM := ⟨L, ⟨ht.2, le_rfl⟩, hc.2.1⟩
    rw [mem_preimage, mem_Iic, Metric.infDist_zero_of_mem hfb]
    exact hD
  have hcover : Icc a b ⊆ Am ∪ AM := by
    intro s hs
    obtain ⟨z, ⟨u, hu, rfl⟩, hzd⟩ := hG_comp.exists_infDist_eq_dist hG_ne (f s)
    have hdist : dist (f s) (c u) ≤ D := hzd ▸ hnear s hs
    rcases le_total u t with hut | htu
    · have hu_m : c u ∈ Gm := mem_image_of_mem c (show u ∈ Icc 0 t from ⟨hu.1, hut⟩)
      exact Or.inl ⟨hs, (Metric.infDist_le_dist_of_mem hu_m).trans hdist⟩
    · have hu_M : c u ∈ GM := mem_image_of_mem c (show u ∈ Icc t L from ⟨htu, hu.2⟩)
      exact Or.inr ⟨hs, (Metric.infDist_le_dist_of_mem hu_M).trans hdist⟩
  obtain ⟨s, hs, hsm, hsM⟩ :=
    isPreconnected_closed_iff.1 isPreconnected_Icc Am AM hAm_closed hAM_closed hcover
      ⟨a, ha_Am⟩ ⟨b, hb_AM⟩
  exact ⟨s, hs, hsm.2, hsM.2⟩

/-- Reverse tracking bound: if a continuous path `f` on `[a, b]` with endpoints `f a`, `f b`
stays within `D` of a geodesic segment `c` between `f a` and `f b` in a `δ`-hyperbolic metric
space, then every point of the segment lies within `D + δ` of the image `f '' [a, b]`. -/
theorem continuousReverseTracking {X : Type*} [MetricSpace X] {δ D a b : ℝ}
    (hδ : ProductBound X δ) (hD : 0 ≤ D) (hab : a ≤ b) {f c : ℝ → X}
    (hf : ContinuousOn f (Icc a b)) (hc : SegmentMap c (f a) (f b))
    (hnear : ∀ t : ℝ, t ∈ Icc a b → Metric.infDist (f t) (c '' Icc 0 (dist (f a) (f b))) ≤ D) :
    ∀ x : X, x ∈ c '' Icc 0 (dist (f a) (f b)) → Metric.infDist x (f '' Icc a b) ≤ D + δ := by
  intro x hx
  rcases hx with ⟨t, ht, rfl⟩
  let L : ℝ := dist (f a) (f b)
  have hc_cont : ContinuousOn c (Icc 0 L) := continuousOn_of_segmentMap hc
  have hGm_comp : IsCompact (c '' Icc 0 t) :=
    isCompact_Icc.image_of_continuousOn (hc_cont.mono (Icc_subset_Icc_right ht.2))
  have hGM_comp : IsCompact (c '' Icc t L) :=
    isCompact_Icc.image_of_continuousOn (hc_cont.mono (Icc_subset_Icc_left ht.1))
  have hGm_ne : (c '' Icc 0 t).Nonempty := ⟨c 0, 0, ⟨le_rfl, ht.1⟩, rfl⟩
  have hGM_ne : (c '' Icc t L).Nonempty := ⟨c L, L, ⟨ht.2, le_rfl⟩, rfl⟩
  obtain ⟨s, hs, hsm, hsM⟩ := exists_bridge_of_near_segment hD hab hf hc ht hnear
  obtain ⟨zm, ⟨tm, htm, rfl⟩, hzm⟩ := hGm_comp.exists_infDist_eq_dist hGm_ne (f s)
  obtain ⟨zM, ⟨tM, htM, rfl⟩, hzM⟩ := hGM_comp.exists_infDist_eq_dist hGM_ne (f s)
  have hdm : dist (c tm) (f s) ≤ D := by
    rw [dist_comm]
    exact hzm ▸ hsm
  have hdM : dist (c tM) (f s) ≤ D := by
    rw [dist_comm]
    exact hzM ▸ hsM
  have hxy : dist (c t) (f s) ≤ D + δ := by
    have htri := dist_le_max_dist_of_segmentMap hδ hc htm.1 htm.2 htM.1 htM.2 (y := f s)
    exact htri.trans (add_le_add (max_le hdm hdM) le_rfl)
  exact (Metric.infDist_le_dist_of_mem (mem_image_of_mem f hs)).trans hxy

end GrassmannianYangyang.Library.Hyperbolic
