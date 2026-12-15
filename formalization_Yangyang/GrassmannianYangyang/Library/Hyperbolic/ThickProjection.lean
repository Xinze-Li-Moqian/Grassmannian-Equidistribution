module

public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentMap

/-!
# Projection onto a closed-ball thickening

This lemma supports Sébastien Gouëzel's AFP theory `Morse_Gromov_Theorem`
and the quantitative Morse lemma of Gouëzel–Shchur (arXiv:1810.04579).
The projection comparison follows `proj_set_geodesic_same_basepoint` and
`proj_set_thickening'` in the AFP theory `Isometries`.
-/

public section

open Set

namespace GrassmannianYangyang.Hyperbolic.Provider

/-- On a radial segment from a projection, the point at radius `D` is a projection
of every later point of the segment onto the radius-`D` closed-ball thickening. -/
theorem thickProjection {X : Type*} [MetricSpace X] {G : Set X} {x p : X}
    (hp : IsProjection G x p) {c : ℝ → X} (hc : SegmentMap c p x)
    {D E : ℝ} (hD : 0 ≤ D) (hDE : D ≤ E) (hE : E ≤ dist p x) :
    IsProjection (⋃ g ∈ G, Metric.closedBall g D) (c E) (c D) ∧
      Metric.infDist (c E) (⋃ g ∈ G, Metric.closedBall g D) = E - D := by
  have hLength : 0 ≤ dist p x := dist_nonneg
  have hDInterval : D ∈ Icc 0 (dist p x) := ⟨hD, hDE.trans hE⟩
  have hEInterval : E ∈ Icc 0 (dist p x) := ⟨hD.trans hDE, hE⟩
  have hToBase : dist (c D) p = D := by
    simpa only [hc.1, sub_zero, abs_of_nonneg hD] using
      hc.2.2 D 0 hDInterval ⟨le_rfl, hLength⟩
  have hToEnd : dist x (c E) = dist p x - E := by
    simpa only [hc.2.1, abs_of_nonneg (sub_nonneg.mpr hE)] using
      hc.2.2 (dist p x) E ⟨hLength, le_rfl⟩ hEInterval
  have hToProjection : dist (c E) (c D) = E - D := by
    rw [hc.2.2 E D hEInterval hDInterval, abs_of_nonneg (sub_nonneg.mpr hDE)]
  let thickening := ⋃ g ∈ G, Metric.closedBall g D
  have hMem : c D ∈ thickening :=
    mem_iUnion₂_of_mem hp.1 (Metric.mem_closedBall.mpr hToBase.le)
  have hLower : E - D ≤ Metric.infDist (c E) thickening := by
    apply (Metric.le_infDist ⟨c D, hMem⟩).mpr
    intro y hy
    obtain ⟨g, hg, hyBall⟩ := mem_iUnion₂.mp hy
    have hClosest : dist p x ≤ dist x g := by
      rw [dist_comm p x, hp.2]
      exact Metric.infDist_le_dist_of_mem hg
    have hCenter : E ≤ dist (c E) g := calc
      E = dist p x - dist x (c E) := by rw [hToEnd, sub_sub_cancel]
      _ ≤ dist x g - dist x (c E) := sub_le_sub_right hClosest _
      _ ≤ dist (c E) g := sub_le_iff_le_add'.mpr (dist_triangle x (c E) g)
    apply sub_le_iff_le_add.mpr
    calc
      E ≤ dist (c E) g := hCenter
      _ ≤ dist (c E) y + dist y g := dist_triangle _ _ _
      _ ≤ dist (c E) y + D := add_le_add le_rfl (Metric.mem_closedBall.mp hyBall)
  have hUpper : Metric.infDist (c E) thickening ≤ E - D :=
    hToProjection ▸ Metric.infDist_le_dist_of_mem hMem
  have hInfDist := hUpper.antisymm hLower
  exact ⟨⟨hMem, hToProjection.trans hInfDist.symm⟩, hInfDist⟩

end GrassmannianYangyang.Hyperbolic.Provider
