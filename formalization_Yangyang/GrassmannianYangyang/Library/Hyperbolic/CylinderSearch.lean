module

public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Projection
public import GrassmannianYangyang.Frozen.Hyperbolic.SegmentBetween
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import GrassmannianYangyang.Frozen.Hyperbolic.ProjectionBounds
import GrassmannianYangyang.Frozen.Hyperbolic.ProjectionFirstCrossing
import GrassmannianYangyang.Frozen.Hyperbolic.QuasiconvexExpContraction
import GrassmannianYangyang.Frozen.Hyperbolic.QuasiconvexThickening
import GrassmannianYangyang.Frozen.Hyperbolic.SegmentExpContraction
import GrassmannianYangyang.Frozen.Hyperbolic.ThickProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Finite search through dyadic thickenings of a segment

This is the cylinder search in case 2.2 of `Morse_Gromov_theorem_aux1` in
Sébastien Gouëzel's AFP theory `Morse_Gromov_Theorem`. The result isolates the
separation estimate used in the quantitative Morse lemma of Gouëzel–Shchur,
arXiv:1810.04579.
-/

public section

open Set
open GrassmannianYangyang.Hyperbolic

namespace GrassmannianYangyang.Library.Hyperbolic

/-- At a level with separated projections, the first crossing either supplies an
exit pair or leaves a deeper prefix whose projected endpoints are separated. -/
private theorem cylinderCrossing {X : Type*} [MetricSpace X] {δ η L C u t d B K : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hL : 0 ≤ L) (hC : 0 ≤ C) (hut : u ≤ t) (hmin : 15 * η / 2 + K + C / 2 ≤ B)
    {G V : Set X} {g₀ g₁ : X} (hG : SegmentBetween G g₀ g₁) (hV : IsQuasiconvex K V)
    (hlevel : (V = G ∧ K = 0) ∨ K = 8 * η) {f q : ℝ → X}
    (hf : ContinuousOn f (Icc u t))
    (hup : ∀ a b : ℝ, a ∈ Icc u t → b ∈ Icc u t → dist (f a) (f b) ≤ L * |a-b| + C)
    (hproj : ∀ z ∈ Icc u t, IsProjection V (f z) (q z) ∧ B ≤ Metric.infDist (f z) V)
    (hgap : 14 * η + 7 * K ≤ dist (q u) (q t)) :
    (∃ s ∈ Icc u t, Metric.infDist (f s) G ≤ 4 * B - d ∧
      5 * η ≤ 4 * Real.exp (Real.log 2 / 2) * L * (t - s) *
        Real.exp (-(B - C / 2 - K) * Real.log 2 / (5 * η))) ∨
    ∃ w ∈ Icc u t, 5 * η + 2 * K ≤ dist (q u) (q w) ∧
      ∀ z ∈ Icc u w, 4 * B - d < Metric.infDist (f z) G := by
  classical
  have hηpos : 0 < η := hδ.1.trans_lt hη
  have hthreshold : 9 * η + 4 * K ∈ Icc (4 * η + 2 * K) (dist (q u) (q t)) :=
    ⟨by linarith only [hηpos, hV.1], by linarith only [hgap, hηpos, hV.1]⟩
  obtain ⟨w, hw, hwgap, hwcap⟩ := projectionFirstCrossing hδ hη hV
    hut hf (fun z hz => (hproj z hz).1) hthreshold
  by_cases hexit : ∃ s ∈ Icc u w, Metric.infDist (f s) G ≤ 4 * B - d
  · obtain ⟨s, hs, hsdepth⟩ := hexit
    have hst : s ∈ Icc u t := Icc_subset_Icc le_rfl hw.2 hs
    have hsub : Icc s t ⊆ Icc u t := Icc_subset_Icc hst.1 le_rfl
    have hupper a b (ha : a ∈ Icc s t) (hb : b ∈ Icc s t) := hup a b (hsub ha) (hsub hb)
    have hdeep z (hz : z ∈ Icc s t) := (hproj z (hsub hz)).2
    have hpₛ := (hproj s hst).1
    have hpₜ := (hproj t ⟨hut, le_rfl⟩).1
    have hgapst : 5 * η + 3 * K ≤ dist (q s) (q t) := by
      linarith only [hgap, hwcap s hs, dist_triangle (q u) (q s) (q t)]
    let E := 4 * Real.exp (Real.log 2 / 2) * L * (t - s) *
      Real.exp (-(B - C / 2 - K) * Real.log 2 / (5 * η))
    have hmax : 5 * η ≤ max (5 * δ) E := by
      rcases hlevel with ⟨rfl, rfl⟩ | hK
      · have hmin' : 15 * η / 2 + C / 2 ≤ B := by simpa only [zero_add, add_zero] using hmin
        have hle := segmentExpContraction hδ hX hη hst.2 hL hC hmin' hG hpₛ hpₜ hupper hdeep
        have hlow : 5 * η ≤ dist (q s) (q t) := by simpa only [mul_zero, add_zero] using hgapst
        simpa only [E, sub_zero] using hlow.trans hle
      · have hle := quasiconvexExpContraction hδ hX hη hst.2 hL hC hmin hV hpₛ hpₜ hupper hdeep
        rw [show B - K - C / 2 = B - C / 2 - K by ring] at hle
        change dist (q s) (q t) ≤ 2 * K + 8 * η + max (5 * δ) E at hle
        linarith only [hle, hgapst, hK]
    exact Or.inl ⟨s, hst, hsdepth, (le_max_iff.mp hmax).resolve_left (by linarith only [hη])⟩
  · exact Or.inr ⟨w, hw, by linarith only [hwgap.1],
      fun z hz => lt_of_not_ge (fun h => hexit ⟨z, hz, h⟩)⟩

/-- At the far endpoint of a radial segment, projection onto a thickening
reduces the depth by exactly the thickening radius. -/
private theorem projectionAtRadius {X : Type*} [MetricSpace X] {G : Set X} {x p : X}
    (hp : IsProjection G x p) {c : ℝ → X} (hc : SegmentMap c p x)
    {r B : ℝ} (hr : 0 ≤ r) (hB : 0 ≤ B) (hdepth : r + B ≤ Metric.infDist x G) :
    IsProjection (⋃ g ∈ G, Metric.closedBall g r) x (c r) ∧
      B ≤ Metric.infDist x (⋃ g ∈ G, Metric.closedBall g r) := by
  have hlength : dist p x = Metric.infDist x G := (dist_comm _ _).trans hp.2
  have hrad : r ≤ dist p x := by linarith only [hdepth, hlength, hB]
  have hproj := thickProjection hp hc hr hrad le_rfl
  rw [hc.2.1, hlength] at hproj
  exact ⟨hproj.1, by linarith only [hproj.2, hdepth]⟩

/-- Lifting both projections by the same positive radial increment forces a
larger gap when the old gap exceeds the small branch of the projection bound. -/
private theorem advanceCylinderGap {X : Type*} [MetricSpace X] {δ η B r K : ℝ}
    (hδ : ProductBound X δ) (hη : δ < η) (hB : 55 * η ≤ B) (hr : 0 ≤ r) (hK : K ≤ 8 * η)
    {G : Set X} (hV : IsQuasiconvex K (⋃ g ∈ G, Metric.closedBall g r))
    {x y px py : X} (hx : IsProjection G x px) (hy : IsProjection G y py)
    {cₓ cᵧ : ℝ → X} (hcₓ : SegmentMap cₓ px x) (hcᵧ : SegmentMap cᵧ py y)
    (hdepthₓ : r + B ≤ Metric.infDist x G) (hdepthᵧ : r + B ≤ Metric.infDist y G)
    (hgap : 5 * η + 2 * K ≤ dist (cₓ r) (cᵧ r)) :
    70 * η ≤ dist (cₓ (r + B)) (cᵧ (r + B)) := by
  have hηpos : 0 < η := hδ.1.trans_lt hη
  have hlift {z p : X} (hp : IsProjection G z p) {c : ℝ → X} (hc : SegmentMap c p z)
      (hdepth : r + B ≤ Metric.infDist z G) :
      IsProjection (⋃ g ∈ G, Metric.closedBall g r) (c (r + B)) (c r) ∧
        dist (c (r + B)) (c r) = B := by
    have hlength : dist p z = Metric.infDist z G := (dist_comm _ _).trans hp.2
    have hproj := thickProjection hp hc hr (show r ≤ r + B by linarith only [hB, hηpos])
      (by rwa [hlength])
    exact ⟨hproj.1, hproj.1.2.trans (hproj.2.trans (by ring))⟩
  obtain ⟨hx', hxdist⟩ := hlift hx hcₓ hdepthₓ
  obtain ⟨hy', hydist⟩ := hlift hy hcᵧ hdepthᵧ
  have hbound := (projectionBounds hδ hV hx' hy').2.2
  rw [hxdist, hydist] at hbound
  have hlarge := (le_max_iff.mp hbound).resolve_left (by linarith only [hgap, hη])
  linarith only [hlarge, hgap, hη, hηpos, hB, hK]

/-- A path staying sufficiently deep away from a segment, with separated endpoint
projections, has a finite dyadic depth level satisfying the exponential exit bound. -/
theorem morseCylinderSearch {X : Type*} [MetricSpace X] {δ η L C u l d : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hL : 1 ≤ L) (hC : 0 ≤ C) (hul : u ≤ l) (hd : 55 * η + 4 * C ≤ d)
    {G : Set X} {g₀ g₁ : X} (hG : SegmentBetween G g₀ g₁) {f p : ℝ → X}
    (hf : ContinuousOn f (Icc u l))
    (hup : ∀ s t : ℝ, s ∈ Icc u l → t ∈ Icc u l → dist (f s) (f t) ≤ L * |s-t| + C)
    (hp : ∀ t : ℝ, t ∈ Icc u l → IsProjection G (f t) (p t))
    (hfar : ∀ t : ℝ, t ∈ Icc u l → d ≤ Metric.infDist (f t) G)
    (hgap : 14 * η ≤ dist (p u) (p l)) :
    ∃ k : ℕ, ∃ s t : ℝ, s ∈ Icc u t ∧ t ∈ Icc u l ∧
      Metric.infDist (f s) G ≤ ((2 : ℝ) ^ (k+2) - 1) * d ∧
      5 * η ≤ 4 * Real.exp (Real.log 2 / 2) * L * (t-s) *
        Real.exp (-((2 : ℝ) ^ k * d - C / 2 - (if k = 0 then 0 else 8 * η)) *
          Real.log 2 / (5 * η)) := by
  classical
  have hηpos : 0 < η := hδ.1.trans_lt hη
  have hdpos : 0 < d := by linarith only [hηpos, hC, hd]
  let B (k : ℕ) : ℝ := 2 ^ k * d
  let r (k : ℕ) : ℝ := B k - d
  let V (k : ℕ) : Set X := ⋃ g ∈ G, Metric.closedBall g (r k)
  let K (k : ℕ) : ℝ := if k = 0 then 0 else 8 * η
  let c (z : ℝ) : ℝ → X := Classical.choose (hX (p z) (f z))
  let q (k : ℕ) (z : ℝ) : X := c z (r k)
  have hc (z : ℝ) : SegmentMap (c z) (p z) (f z) :=
    Classical.choose_spec (hX (p z) (f z))
  have hB (k : ℕ) : d ≤ B k :=
    le_mul_of_one_le_left hdpos.le (one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2))
  have hBnext (k : ℕ) : B (k + 1) = 2 * B k := by
    dsimp [B]
    rw [pow_succ]
    ring
  have hr (k : ℕ) : 0 ≤ r k := sub_nonneg.mpr (hB k)
  have hK (k : ℕ) : 0 ≤ K k ∧ K k ≤ 8 * η := by
    by_cases hk : k = 0 <;> simp [K, hk, hηpos.le]
  have hr0 : r 0 = 0 := by simp [r, B]
  have hV0 : V 0 = G := by simp [V, hr0, biUnion_of_singleton]
  have hq0 (z : ℝ) : q 0 z = p z := by simpa only [q, hr0] using (hc z).1
  have hbase := (quasiconvexThickening hδ hX).1 g₀ g₁ G hG
  have hV (k : ℕ) : IsQuasiconvex (K k) (V k) := by
    by_cases hk : k = 0
    · subst k
      simpa only [K, ite_eq_left rfl, hV0] using hbase
    · have hthick := (quasiconvexThickening hδ hX).2 0 (r k) G hbase (hr k)
      refine ⟨(hK k).1, fun x y hx hy => ?_⟩
      obtain ⟨H, hH, hnear⟩ := hthick.2 x y hx hy
      exact ⟨H, hH, fun z hz => (hnear z hz).trans (by simp [K, hk, hη.le])⟩
  -- If no exit is possible, every level has a prefix with the prescribed depth and gap.
  by_contra hexit
  have hinvariant (k : ℕ) : ∃ t ∈ Icc u l,
      (∀ z ∈ Icc u t, 2 * B k - d ≤ Metric.infDist (f z) G) ∧
      14 * η + 7 * K k ≤ dist (q k u) (q k t) := by
    induction k with
    | zero =>
      refine ⟨l, ⟨hul, le_rfl⟩, fun z hz => ?_, ?_⟩
      · simp only [B, pow_zero, one_mul]
        linarith only [hfar z hz]
      · simpa [K, hq0] using hgap
    | succ k ih =>
      obtain ⟨t, ht, hdepth, hsep⟩ := ih
      have hsub : Icc u t ⊆ Icc u l := Icc_subset_Icc le_rfl ht.2
      have hdeep z (hz : z ∈ Icc u t) : r k + B k ≤ Metric.infDist (f z) G := by
        change B k - d + B k ≤ _
        linarith only [hdepth z hz]
      have hmin : 15 * η / 2 + K k + C / 2 ≤ B k := by
        linarith only [hηpos, hC, hd, hB k, (hK k).2]
      have hlevel : (V k = G ∧ K k = 0) ∨ K k = 8 * η := by
        by_cases hk : k = 0 <;> simp [K, hk, hV0]
      obtain ⟨s, hs, hsdepth, hexp⟩ | ⟨w, hw, hwgap, hnextDepth⟩ :=
        cylinderCrossing (d := d) hδ hX hη (by linarith only [hL]) hC ht.1 hmin hG (hV k)
          hlevel (hf.mono hsub) (fun a b ha hb => hup a b (hsub ha) (hsub hb))
          (fun z hz => projectionAtRadius (hp z (hsub hz)) (hc z) (hr k)
            (hdpos.le.trans (hB k)) (hdeep z hz)) hsep
      · exfalso
        apply hexit
        refine ⟨k, s, t, hs, ht, ?_, hexp⟩
        rw [show ((2 : ℝ) ^ (k + 2) - 1) * d = 4 * B k - d by
          simp only [pow_succ, B]
          ring]
        exact hsdepth
      · -- The new endpoints project to the old ones along their original radial segments.
        have hrnext : r (k + 1) = r k + B k := by
          simp only [r, hBnext]
          ring
        have hu : u ∈ Icc u t := ⟨le_rfl, ht.1⟩
        refine ⟨w, hsub hw, fun z hz => ?_, ?_⟩
        · rw [hBnext]
          linarith only [hnextDepth z hz]
        · have hgap' := advanceCylinderGap hδ hη (B := B k) (by linarith only [hB k, hd, hC])
            (hr k) (hK k).2 (hV k) (hp u (hsub hu)) (hp w (hsub hw)) (hc u) (hc w)
            (hdeep u hu) (hdeep w hw) hwgap
          change 14 * η + 7 * K (k + 1) ≤ dist (c u (r (k + 1))) (c w (r (k + 1)))
          rw [hrnext]
          linarith only [hgap', (hK (k + 1)).2]
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt
    ((Metric.infDist (f u) G + d) / d) (by norm_num : (1 : ℝ) < 2)
  have hdepthBound : Metric.infDist (f u) G + d < B k := (div_lt_iff₀ hdpos).mp hk
  obtain ⟨t, ht, hdepth, _⟩ := hinvariant k
  linarith only [hdepthBound, hdepth u ⟨le_rfl, ht.1⟩, hB k, hdpos]

end GrassmannianYangyang.Library.Hyperbolic
