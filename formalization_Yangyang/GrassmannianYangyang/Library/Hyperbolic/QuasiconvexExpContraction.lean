module

public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasiconvex
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import GrassmannianYangyang.Frozen.Hyperbolic.ProjectionBounds
import GrassmannianYangyang.Frozen.Hyperbolic.SegmentExpContraction
import GrassmannianYangyang.Frozen.Hyperbolic.SegmentGeometry
import Mathlib.Tactic.Linarith

/-!
# Exponential contraction of quasiconvex projections

This reduces quasiconvex_projection_exp_contracting in Sébastien Gouëzel's AFP
entry Morse_Gromov_Theorem to the segment estimate in the same theory, following
Gouëzel–Shchur, arXiv:1810.04579.
-/

@[expose] public noncomputable section

open Set

namespace GrassmannianYangyang.Hyperbolic.Provider

/-- Replacing a quasiconvex target by a witness segment costs at most K + 4η at each endpoint. -/
theorem quasiconvexExpContraction {X : Type*} [MetricSpace X] {δ η K a b L C D : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hab : a ≤ b) (hL : 0 ≤ L) (hC : 0 ≤ C) (hD : 15 * η / 2 + K + C / 2 ≤ D)
    {G : Set X} (hG : IsQuasiconvex K G) {pa pb : X} {f : ℝ → X}
    (hpa : IsProjection G (f a) pa) (hpb : IsProjection G (f b) pb)
    (hf : ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → dist (f s) (f t) ≤ L * |s-t| + C)
    (hfar : ∀ t : ℝ, t ∈ Icc a b → D ≤ Metric.infDist (f t) G) :
    dist pa pb ≤ 2 * K + 8 * η + max (5 * δ)
      (4 * Real.exp (Real.log 2 / 2) * L * (b-a) *
        Real.exp (-(D - K - C / 2) * Real.log 2 / (5 * η))) := by
  obtain ⟨H, hH, hclose⟩ := hG.2 pa pb hpa.1 hpb.1
  obtain ⟨hcompact, ha, hb, hsmall⟩ := segmentGeometry hH
  have hHne : H.Nonempty := ⟨pa, ha⟩
  have hconv : IsQuasiconvex 0 H := by
    refine ⟨le_rfl, ?_⟩
    intro x y hx hy
    obtain ⟨J, hJH, hJ⟩ := (hsmall x y hx hy).2
    exact ⟨J, hJ, fun z hz => le_of_eq (Metric.infDist_zero_of_mem (hJH hz))⟩
  have hnewfar (t : ℝ) (ht : t ∈ Icc a b) : D - K ≤ Metric.infDist (f t) H := by
    refine (Metric.le_infDist hHne).mpr (fun {x} hx => ?_)
    have htri : Metric.infDist (f t) G ≤ Metric.infDist x G + dist (f t) x :=
      Metric.infDist_le_infDist_add_dist
    linarith only [hfar t ht, htri, hclose x hx]
  obtain ⟨qa, hqa, heqa⟩ := hcompact.exists_infDist_eq_dist hHne (f a)
  obtain ⟨qb, hqb, heqb⟩ := hcompact.exists_infDist_eq_dist hHne (f b)
  have hproj (x p q : X) (hp : IsProjection G x p) (hpH : p ∈ H)
      (hq : IsProjection H x q) : dist p q ≤ K + 4 * η := by
    have hbound := (projectionBounds hδ hconv hq hq).1 p hpH
    have htri : Metric.infDist x G ≤ Metric.infDist q G + dist x q :=
      Metric.infDist_le_infDist_add_dist
    rw [hp.2, dist_comm q p] at hbound
    linarith only [hbound, htri, hclose q hq.1, hp.2, hη]
  have hqa' : IsProjection H (f a) qa := ⟨hqa, heqa.symm⟩
  have hqb' : IsProjection H (f b) qb := ⟨hqb, heqb.symm⟩
  have hsep := segmentExpContraction hδ hX hη hab hL hC
    (show 15 * η / 2 + C / 2 ≤ D - K by linarith only [hD])
    hH hqa' hqb' hf hnewfar
  have hleft := hproj (f a) pa qa hpa ha hqa'
  have hright := hproj (f b) pb qb hpb hb hqb'
  rw [dist_comm pb qb] at hright
  linarith only [hsep, hleft, hright, dist_triangle4 pa qa qb pb]

end GrassmannianYangyang.Hyperbolic.Provider
