module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.Frame
import GrassmannianYangyang.Frozen.Hyperbolic.TriangleSide
import GrassmannianYangyang.Frozen.Hyperbolic.SegmentGeometry
import GrassmannianYangyang.Frozen.Hyperbolic.ProjectionFirstCrossing
import GrassmannianYangyang.Frozen.Hyperbolic.ProjectionBounds
import GrassmannianYangyang.Frozen.Hyperbolic.QuasiconvexThickening
import Mathlib.Tactic.Linarith

/-!
# Connector and outer intervals for the Morse induction

Following Sébastien Gouëzel's AFP theory `Morse_Gromov_Theorem.thy`,
`Morse_Gromov_theorem_aux1` through Rec (lines 1268–1539), and Gouëzel–Shchur,
arXiv:1810.04579. We use the coordinate of the auxiliary point on the connector
directly and reflect the parameter to obtain the second crossing.
-/

public section

open Set Metric GrassmannianYangyang.Hyperbolic

namespace GrassmannianYangyang.Hyperbolic.Provider

section

variable {X : Type*} [MetricSpace X] {δ η P : ℝ} {H : Set X} {w m : X}

/-- The two distances to the tripod point give the same coordinate lower bound. -/
private theorem tripodPoint (hδ : ProductBound X δ) (hX : HasSegments X) (w x y : X) :
    ∃ m : X, dist w m ≤ gromovProduct w x y + 2 * δ ∧
      dist x m + gromovProduct w x y = dist w x ∧
      dist y m + gromovProduct w x y = dist w y := by
  obtain ⟨c, hc⟩ := hX x y
  let a := gromovProduct x w y
  have ha : a ∈ Icc 0 (dist x y) :=
    ⟨gromovProduct_nonneg .., gromovProduct_le_dist_right ..⟩
  refine ⟨c a, (triangleSideBounds hδ (z := w) hc).1, ?_, ?_⟩
  · have he := hc.2.2 0 a (left_mem_Icc.mpr dist_nonneg) ha
    rw [hc.1, zero_sub, abs_neg, abs_of_nonneg ha.1] at he
    rw [he, add_comm]
    exact gromovProduct_add_gromovProduct₁₂ w x y
  · have he := hc.2.2 (dist x y) a (right_mem_Icc.mpr dist_nonneg) ha
    rw [hc.2.1, abs_of_nonneg (sub_nonneg.mpr ha.2)] at he
    rw [he]
    rw [show a = _ from gromovProduct_eq x w y, gromovProduct_eq]
    linarith only [dist_comm x w]

private theorem endpointCoord {x q : X} (hq : IsProjection H x q) (hm : m ∈ H)
    (he : dist x m + P = dist w x) : P ≤ dist w q := by
  have hle : dist x q ≤ dist x m := hq.2.le.trans (infDist_le_dist_of_mem hm)
  linarith only [he, hle, dist_triangle_right w x q]

/-- The first crossing leaves every projection on the prefix above the cutoff. -/
private theorem prefixCrossing (hδ : ProductBound X δ) (hη : δ < η)
    (hH : IsQuasiconvex 0 H) {a b : ℝ} {f p : ℝ → X}
    (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hp : ∀ t, IsProjection H (f t) (p t)) (hb : p b = w)
    (ha : P ≤ dist w (p a)) (hP : 18 * η < P) :
    ∃ l ∈ Icc a b, 14 * η ≤ dist (p a) (p l) ∧
      ∀ s ∈ Icc a l, P - 18 * η ≤ dist w (p s) := by
  let d := 18 * η + dist w (p a) - P
  have hd : d ∈ Icc (4 * η + 2 * 0) (dist (p a) (p b)) := by
    rw [hb, dist_comm (p a)]
    dsimp [d, mem_Icc]
    constructor <;> linarith only [ha, hP, hη, hδ.1]
  obtain ⟨l, hl, hgap, ht⟩ :=
    projectionFirstCrossing hδ hη hH hab hf (fun t _ => hp t) hd
  refine ⟨l, hl, ?_, fun s hs => ?_⟩
  · have := hgap.1
    dsimp [d] at this
    linarith only [this, ha]
  · have := ht s hs
    dsimp [d] at this
    linarith only [this, dist_triangle_right w (p a) (p s)]

private theorem alongProduct (hδ : ProductBound X δ) (hH : IsQuasiconvex 0 H)
    (hw : w ∈ H) {x q : X} (hq : IsProjection H x q) :
    dist w q - 2 * δ ≤ gromovProduct w x q := by
  have h := (projectionBounds hδ hH hq hq).1 w hw
  rw [dist_comm q w, dist_comm x w] at h
  rw [gromovProduct_eq]
  linarith only [h]

/-- Chain the product inequality through the projections on the connector. -/
private theorem comparePair (hδ : ProductBound X δ) (hη : δ < η)
    (hH : SegmentBetween H w m) (hc : IsQuasiconvex 0 H) (hm : dist w m ≤ P + 2 * δ)
    {x y q r : X} (hq : IsProjection H x q) (hr : IsProjection H y r)
    (hs : P - 18 * η ≤ dist w q) (ht : P - 18 * η ≤ dist w r) :
    dist q r ≤ 20 * η ∧ P ≤ gromovProduct w x y + 22 * η := by
  obtain ⟨_, hw, _, hcoord⟩ := segmentGeometry hH
  have hdist := (hcoord q r hq.1 hr.1).1
  have hu : ∀ a ∈ H, dist w a ≤ P + 2 * δ := by
    obtain ⟨c, hseg, rfl⟩ := hH
    rintro _ ⟨t, ht', rfl⟩
    have he := hseg.2.2 0 t (left_mem_Icc.mpr dist_nonneg) ht'
    rw [hseg.1, zero_sub, abs_neg, abs_of_nonneg ht'.1] at he
    exact he.le.trans (ht'.2.trans hm)
  constructor
  · rw [hdist, abs_le]
    constructor <;> linarith only [hu q hq.1, hu r hr.1, hs, ht, hη]
  have hmid : P - 18 * η ≤ gromovProduct w q r := by
    rw [gromovProduct_eq, hdist, abs_eq_max_neg]
    rcases le_total (dist w q - dist w r) (-(dist w q - dist w r)) with h | h
    · rw [max_eq_right h]
      linarith only [hs]
    · rw [max_eq_left h]
      linarith only [ht]
  have hfirst : P - 18 * η - 2 * δ ≤ min (gromovProduct w x q) (gromovProduct w q r) :=
    le_min (by linarith only [hs, alongProduct hδ hc hw hq])
      (by linarith only [hmid, hδ.1])
  have hlast := alongProduct hδ hc hw hr
  rw [gromovProduct_comm w y r] at hlast
  have hsecond : P - 18 * η - 3 * δ ≤ min (gromovProduct w x r) (gromovProduct w r y) :=
    le_min (by linarith only [hfirst, hδ.2 x q r w])
      (by linarith only [ht, hlast, hδ.1])
  linarith only [hsecond, hδ.2 x r y w, hη]

end

/-- A large endpoint product gives a connector and two outer intervals on which
replacing the endpoints loses at most `22 * η` in the product. -/
theorem existsMorseFrame {X : Type*} [MetricSpace X] {δ η u z v : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f : ℝ → X} (hz : z ∈ Icc u v) (hf : ContinuousOn f (Icc u v))
    (hlarge : 18 * η < Metric.gromovProduct (f z) (f u) (f v)) :
    ∃ l r : ℝ, ∃ p : ℝ → X, ∃ H : Set X, ∃ m : X, MorseFrame η u l z r v f p H m := by
  obtain ⟨m, hm, hu, hv⟩ := tripodPoint hδ hX (f z) (f u) (f v)
  obtain ⟨c, hc⟩ := hX (f z) m
  let H := c '' Icc 0 (dist (f z) m)
  have hH : SegmentBetween H (f z) m := ⟨c, hc, rfl⟩
  have hqc := (quasiconvexThickening hδ hX).1 _ _ _ hH
  obtain ⟨hcomp, hzH, hmH, _⟩ := segmentGeometry hH
  have hex : ∀ t, ∃ q, IsProjection H (f t) q := by
    intro t
    obtain ⟨q, hq, he⟩ := hcomp.exists_infDist_eq_dist ⟨m, hmH⟩ (f t)
    exact ⟨q, hq, he.symm⟩
  choose p hp using hex
  have hpz : p z = f z := by
    apply Eq.symm
    apply dist_eq_zero.mp
    exact (hp z).2.trans (infDist_zero_of_mem hzH)
  obtain ⟨l, hl, hgl, hleft⟩ := prefixCrossing hδ hη hqc hz.1
    (hf.mono (Icc_subset_Icc_right hz.2)) hp hpz (endpointCoord (hp u) hmH hu) hlarge
  have hrev : ContinuousOn (fun t => f (-t)) (Icc (-v) (-z)) := by
    apply hf.comp continuous_neg.continuousOn
    intro t ht
    exact ⟨hz.1.trans (le_neg.mpr ht.2), neg_le.mp ht.1⟩
  obtain ⟨b, hb, hgr, hright⟩ := prefixCrossing hδ hη hqc (neg_le_neg hz.2)
    hrev (p := fun t => p (-t)) (fun t => hp (-t)) (by simpa using hpz)
    (by simpa using endpointCoord (hp v) hmH hv) hlarge
  simp only [neg_neg] at hgr hright
  have hpair := fun s t (hs : s ∈ Icc u l) (ht : t ∈ Icc (-b) v) =>
    comparePair hδ hη hH hqc hm (hp s) (hp t) (hleft s hs)
      (by simpa using hright (-t) ⟨neg_le_neg ht.2, neg_le.mpr ht.1⟩)
  exact ⟨l, -b, p, H, m, hl, ⟨le_neg.mpr hb.2, neg_le.mp hb.1⟩, hH, fun t _ => hp t,
    hgl, hgr, fun s t hs ht => (hpair s t hs ht).1, fun s t hs ht => (hpair s t hs ht).2⟩

end GrassmannianYangyang.Hyperbolic.Provider
