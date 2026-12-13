module

public import GrassmannianEquidistribution.Paper.Section03.HyperbolicCycles.Action
public import GrassmannianEquidistribution.Analysis.Calculus.PeriodicImplicit
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-! # Local lemma (`lem:hyperbolic-cycles`). The graph on the rescaled annulus -/

@[expose] public noncomputable section

open Filter Set Metric Function Complex
open scoped Topology ContDiff ComplexConjugate

namespace GrassmannianEquidistribution.Elliptic

variable {F : ℂ → ℂ} {t r : ℝ}

theorem smooth_rotated (hd : ContDiffAt ℝ 1 F (ray t r)) :
    ContDiffAt ℝ 1 (fun x : ℝ × ℝ ↦ rotated F x.1 x.2) (t,r) := by
  have hs : ContDiff ℝ 1 (fun x : ℝ × ℝ ↦ conj (unit x.1)) :=
    (conjCLE.contDiff.comp (smooth_unit.comp contDiff_fst)).of_le (by simp)
  have hh := hd.comp (t,r)
    (f := fun x : ℝ × ℝ ↦ ray x.1 x.2) ((smooth_ray.of_le (m := 1) (by simp)).contDiffAt)
  exact hs.contDiffAt.mul hh

theorem ray_derivative (t r : ℝ) : HasDerivAt (ray t) (unit t) r := by
  simpa [ray] using! ((hasDerivAt_id' r).ofReal_comp.mul_const (unit t))

theorem rotated_derivative (hd : DifferentiableAt ℝ F (ray t r)) :
    HasDerivAt (rotated F t) (conj (unit t) * fderiv ℝ F (ray t r) (unit t)) r :=
  (hd.hasFDerivAt.comp_hasDerivAt r (ray_derivative t r)).const_mul _

theorem signed_radial_derivative (b : ℝ) (hd : DifferentiableAt ℝ F (ray t r)) :
    HasDerivAt (fun y ↦ b * (rotated F t y).im)
      (b * (conj (unit t) * fderiv ℝ F (ray t r) (unit t)).im) r :=
  (imCLM.hasFDerivAt.comp_hasDerivAt r (rotated_derivative hd)).const_mul b

/-- No invariance of either boundary circle is assumed. The input and
output rays coincide on a periodic graph obtained from the tangential
component of the image. -/
theorem fixed_point_in_band {l u b : ℝ} {A : ℂ → ℝ}
    (hb : b ≠ 0) (hl : 0 < l) (hu : l < u)
    (hd : ∀ t y, y ∈ Icc l u → ContDiffAt ℝ 1 F (ray t y))
    (hA : ∀ t y, y ∈ Icc l u →
      HasFDerivAt A (areaDefect F (ray t y)) (ray t y))
    (hs : ∀ t, b * (rotated F t l).im < 0 ∧ 0 < b * (rotated F t u).im)
    (ht : ∀ t y, y ∈ Icc l u → 0 < (rotated F t y).re ∧
      0 < b * (conj (unit t) * fderiv ℝ F (ray t y) (unit t)).im) :
    ∃ t r, r ∈ Ioo l u ∧ F (ray t r) = ray t r ∧
      LinearMap.det (1-(fderiv ℝ F (ray t r)).toLinearMap) ≤ 0 := by
  let f := fun x : ℝ × ℝ ↦ b * (rotated F x.1 x.2).im
  have h (t y : ℝ) (hy : y ∈ Icc l u) : ContDiffAt ℝ 1 f (t,y) :=
    (contDiffAt_const (c := b)).mul
      (imCLM.contDiff.contDiffAt.comp _ (smooth_rotated (hd t y hy)))
  have hp (t y : ℝ) (hy : y ∈ Icc l u) : 0 < deriv (fun a ↦ f (t,a)) y := by
    change 0 < deriv (fun a ↦ b * (rotated F t a).im) y
    rw [(signed_radial_derivative b ((hd t y hy).differentiableAt one_ne_zero)).deriv]
    exact (ht t y hy).2
  obtain ⟨g,hg,hg',hg0⟩ := periodic_zero_graph (p := 2*Real.pi) hu h hp hs
    (fun t y ↦ by simp only [f,periodic_rotated])
  have hgI (t : ℝ) := Ioo_subset_Icc_self (hg0 t).1
  let s := fun t ↦ (rotated F t (g t)).re
  have hgs (t : ℝ) : F (ray t (g t)) = ray t (s t) :=
    image_ray ((mul_eq_zero.mp (hg0 t).2).resolve_left hb)
  have hgs' : Differentiable ℝ s := by
    intro t
    have hd' := (smooth_rotated (hd t _ (hgI t))).differentiableAt one_ne_zero
    have hi : DifferentiableAt ℝ (fun x ↦ (x,g x)) t :=
      differentiableAt_id.prodMk (hg' t)
    have hc := DifferentiableAt.comp (f := fun x ↦ (x,g x)) t hd' hi
    exact reCLM.differentiableAt.comp t hc
  obtain ⟨t,hh,hdet⟩ := graph_crossing hb hg hg' hgs'
    (fun t ↦ hl.trans (hg0 t).1.1) (fun t ↦ (ht _ _ (hgI t)).1) hgs
    (fun t ↦ (hd t _ (hgI t)).differentiableAt one_ne_zero)
    (fun t ↦ hA t _ (hgI t)) (fun t ↦ (ht t _ (hgI t)).2)
  exact ⟨t,g t,(hg0 t).1,hh,hdet⟩

end GrassmannianEquidistribution.Elliptic

