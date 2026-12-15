module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasiconvex
import GrassmannianYangyang.Frozen.Hyperbolic.ProjectionBounds
import Mathlib.Tactic.Linarith

/-!
# First approximate crossing for quasiconvex projections

This is the prefix estimate from `quasi_convex_projection_small_gaps` in
Sébastien Gouëzel's AFP theory `Morse_Gromov_Theorem`, used in the quantitative
Morse lemma of Gouëzel–Shchur, arXiv:1810.04579.
-/

public section

open Set
open GrassmannianYangyang.Hyperbolic (ProductBound IsProjection IsQuasiconvex)

namespace GrassmannianYangyang.Library.Hyperbolic

/-- A projected path approaches the given threshold before any strict crossing,
up to the additive error from the projection bound. -/
theorem projectionFirstCrossing {X : Type*} [MetricSpace X] {δ η K a b d : ℝ}
    (hδ : ProductBound X δ) (hη : δ < η) {G : Set X} (hG : IsQuasiconvex K G)
    {f p : ℝ → X} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hp : ∀ t : ℝ, t ∈ Icc a b → IsProjection G (f t) (p t))
    (hd : d ∈ Icc (4 * η + 2 * K) (dist (p a) (p b))) :
    ∃ t : ℝ, t ∈ Icc a b ∧ dist (p a) (p t) ∈ Icc (d - 4 * η - 2 * K) d ∧
      ∀ s : ℝ, s ∈ Icc a t → dist (p a) (p s) ≤ d := by
  have herror : 0 ≤ 4 * η + 2 * K := by linarith only [hδ.1, hη, hG.1]
  let S := {s : ℝ | s ∈ Icc a b ∧ d < dist (p a) (p s)}
  by_cases hS : S.Nonempty
  · let c := sInf S
    have hbelow : BddBelow S := ⟨a, fun _ hs => hs.1.1⟩
    have hc : c ∈ Icc a b := by
      refine ⟨le_csInf hS fun _ hs => hs.1.1, ?_⟩
      obtain ⟨u, hu⟩ := hS
      exact (csInf_le hbelow hu).trans hu.1.2
    have hprefix (s : ℝ) (has : a ≤ s) (hsc : s < c) : dist (p a) (p s) ≤ d := by
      refine le_of_not_gt fun hs => hsc.not_ge ?_
      exact csInf_le hbelow ⟨⟨has, hsc.le.trans hc.2⟩, hs⟩
    obtain ⟨r, hr, hcont⟩ :=
      Metric.continuousOn_iff.mp hf c hc (4 * (η - δ)) (by linarith only [hη])
    have hnear (u : ℝ) (hu : u ∈ Icc a b) (hur : dist u c < r) :
        dist (p u) (p c) < 4 * η + 2 * K := by
      have hdist := (_root_.GrassmannianYangyang.Hyperbolic.projectionBounds hδ hG
        (hp u hu) (hp c hc)).2.1
      linarith only [hdist, hcont u hu hur]
    by_cases hcd : dist (p a) (p c) ≤ d
    · obtain ⟨u, hu, hur⟩ := exists_lt_of_csInf_lt hS (show c < c + r by linarith only [hr])
      have hcu := csInf_le hbelow hu
      have hclose : dist u c < r := by
        rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr hcu)]
        linarith only [hur]
      refine ⟨c, hc, ⟨?_, hcd⟩, ?_⟩
      · have htriangle := dist_triangle_right (p a) (p u) (p c)
        linarith only [htriangle, hu.2, hnear u hu.1 hclose]
      · intro s hs
        rcases hs.2.lt_or_eq with hsc | rfl
        · exact hprefix s hs.1 hsc
        · exact hcd
    · have hac : a < c := by
        refine lt_of_le_of_ne hc.1 fun h => hcd ?_
        simpa only [← h, dist_self] using herror.trans hd.1
      let e := min (r / 2) ((c - a) / 2)
      have he : 0 < e := lt_min (half_pos hr) (half_pos (sub_pos.mpr hac))
      have her : e ≤ r / 2 := min_le_left _ _
      have hea : e ≤ (c - a) / 2 := min_le_right _ _
      let t := c - e
      have htc : t < c := sub_lt_self c he
      have ht : t ∈ Icc a b := by
        refine ⟨?_, htc.le.trans hc.2⟩
        dsimp only [t]
        linarith only [hea, hac]
      have hclose : dist t c < r := by
        rw [Real.dist_eq, abs_of_nonpos (sub_nonpos.mpr htc.le)]
        dsimp only [t]
        linarith only [her, hr]
      refine ⟨t, ht, ⟨?_, hprefix t ht.1 htc⟩, fun s hs => hprefix s hs.1 (hs.2.trans_lt htc)⟩
      have htriangle := dist_triangle (p a) (p t) (p c)
      linarith only [htriangle, lt_of_not_ge hcd, hnear t ht hclose]
  · have hprefix (s : ℝ) (hs : s ∈ Icc a b) : dist (p a) (p s) ≤ d :=
      le_of_not_gt fun hgt => hS ⟨s, hs, hgt⟩
    exact ⟨b, ⟨hab, le_rfl⟩, ⟨by linarith only [hd.2, herror], hprefix b ⟨hab, le_rfl⟩⟩, hprefix⟩

end GrassmannianYangyang.Library.Hyperbolic
