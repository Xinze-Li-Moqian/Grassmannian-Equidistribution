module

public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Paper.LiouvilleCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.UniformHyperbolicTracking
import GrassmannianEquidistribution.Paper.Definitions.Geometry.Geodesic
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.FamilyFlow
import GrassmannianYangyang.Library.Measures.LiouvilleChart
import Mathlib.Analysis.SpecialFunctions.Log.ENNRealLogExp
import Mathlib.Topology.MetricSpace.HausdorffDimension
import TauCeti.Analysis.Complex.Conformal.PrimeEnd.Crosscut.Decomposition
import TauCeti.Geometry.Manifold.ContMDiff.Sqrt
import TauCeti.Geometry.Manifold.VectorBundle.GramSchmidt
import TauCeti.MeasureTheory.Measure.Haar.OfBasis

/-!
# Mixed-metric meetings and tangencies (`GE-S4-tangent`)

The ideal-endpoint meeting uses the disk crosscut separation from the
same-metric argument in `LinkedCrossingCriterion`, adapted here to require
only the forward implication and no transverse coordinate at a meeting.
-/

public noncomputable section

open Bundle Filter Function Manifold MeasureTheory Metric Module Set TauCeti
open GrassmannianEquidistribution.Surface GrassmannianYangyang.Library.Measures
open TauCeti.Manifold
open scoped ContDiff ENNReal Manifold NNReal TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

private def chordDet (u v : ℂ) : ℝ := u.re * v.im - u.im * v.re

/-- A monic quadratic determines its unordered pair of complex roots. -/
private theorem same_quadratic_roots {a b x y : ℂ}
    (h : (a + b, a * b) = (x + y, x * y)) :
    (a = x ∧ b = y) ∨ (a = y ∧ b = x) := by
  have hsum : a + b = x + y := congrArg Prod.fst h
  have hprod : a * b = x * y := congrArg Prod.snd h
  have hp : (a - x) * (a - y) = 0 := by
    calc
      (a - x) * (a - y) = a * a - a * (x + y) + x * y := by ring
      _ = 0 := by rw [← hsum, ← hprod]; ring
  rcases mul_eq_zero.mp hp with hx | hy
  · have hax := sub_eq_zero.mp hx
    subst x
    exact Or.inl ⟨rfl, add_left_cancel hsum⟩
  · have hay := sub_eq_zero.mp hy
    subst y
    exact Or.inr ⟨rfl, by linear_combination hsum⟩

/-- The determinant specifying the side of a chord reverses when its endpoints are swapped. -/
private theorem chordDet_swap (a b z : ℂ) :
    chordDet (a - b) (z - b) = -chordDet (b - a) (z - a) := by
  simp only [chordDet, Complex.sub_re, Complex.sub_im]
  ring

/-- The line through two distinct points of the unit circle meets the circle there only. -/
private theorem chordDet_ne_zero {a b z : ℂ}
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b) (hz : ‖z‖ = 1)
    (hza : z ≠ a) (hzb : z ≠ b) : chordDet (b - a) (z - a) ≠ 0 := by
  open scoped ComplexConjugate in
  intro hzero
  have conj_mul_one (w : ℂ) (hw : ‖w‖ = 1) : conj w * w = 1 := by
    rw [mul_comm, Complex.mul_conj', hw]
    norm_num
  let u := b - a
  let v := z - a
  have hu : conj u ≠ 0 := fun h ↦ sub_ne_zero.mpr hab.symm
    (by simpa using congrArg (starRingEnd ℂ) h)
  have hdir : conj u * (a * b) = -u := by
    dsimp [u]
    rw [map_sub]
    linear_combination a * conj_mul_one b hb - b * conj_mul_one a ha
  have hconj : v * conj u = conj v * u := by
    apply Complex.ext <;>
      simp only [Complex.mul_re, Complex.mul_im, Complex.conj_re, Complex.conj_im]
    · ring
    · change chordDet u v = 0 at hzero
      unfold chordDet at hzero
      linarith
  have hzdir : (v + conj v * (a * b)) * conj u = 0 := by
    calc
      (v + conj v * (a * b)) * conj u = v * conj u - conj v * u := by
        rw [add_mul, mul_assoc (conj v), mul_comm (a * b), hdir]
        ring
      _ = 0 := sub_eq_zero.mpr hconj
  have hva : conj a * (a * b) = b := by rw [← mul_assoc, conj_mul_one a ha, one_mul]
  have heq : z + conj z * (a * b) = a + b := by
    have hs := (mul_eq_zero_iff_right hu).mp hzdir
    simp only [v, map_sub] at hs
    linear_combination hs + hva
  have hroots : (z - a) * (z - b) = 0 := by
    linear_combination z * heq - (a * b) * conj_mul_one z hz
  exact (mul_ne_zero (sub_ne_zero.mpr hza) (sub_ne_zero.mpr hzb)) hroots

/-- The two normalized perpendicular directions witness both signs on the unit circle. -/
private theorem chordDet_opposite_witnesses {a b : ℂ}
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b) :
    ∃ p q : ℂ, ‖p‖ = 1 ∧ ‖q‖ = 1 ∧
      chordDet (b - a) (p - a) * chordDet (b - a) (q - a) < 0 := by
  let u := b - a
  let r := ‖u‖
  let p := r⁻¹ • (Complex.I * u)
  have hr : 0 < r := norm_pos_iff.mpr (sub_ne_zero.mpr hab.symm)
  have hp : ‖p‖ = 1 := by
    dsimp only [p]
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hr), norm_mul, Complex.norm_I, one_mul]
    exact inv_mul_cancel₀ hr.ne'
  have hn (z : ℂ) : ‖z‖ ^ 2 = z.re ^ 2 + z.im ^ 2 := by
    rw [Complex.sq_norm, Complex.normSq_apply]
    ring
  have hsquare : r ^ 2 = u.re ^ 2 + u.im ^ 2 := hn u
  have ha₂ : a.re ^ 2 + a.im ^ 2 = 1 := by simpa [ha] using (hn a).symm
  have hb₂ : (u.re + a.re) ^ 2 + (u.im + a.im) ^ 2 = 1 := by
    have h : u + a = b := sub_add_cancel b a
    have hn' := (hn (u + a)).symm
    rw [← h] at hb
    simpa only [Complex.add_re, Complex.add_im, hb, one_pow] using hn'
  have hdot : u.re * a.re + u.im * a.im = -(r ^ 2) / 2 := by
    linear_combination (hb₂ - ha₂ + hsquare) / 2
  have hdet_sq : r ^ 2 - chordDet u a ^ 2 = (r ^ 2 / 2) ^ 2 := by
    have hsum : (u.re * a.re + u.im * a.im) ^ 2 + chordDet u a ^ 2 =
        (u.re ^ 2 + u.im ^ 2) * (a.re ^ 2 + a.im ^ 2) := by
      unfold chordDet
      ring
    rw [hdot, ← hsquare, ha₂, mul_one] at hsum
    nlinarith
  have hperp : chordDet u p = r := by
    simp only [p, chordDet, Complex.smul_re, Complex.smul_im, Complex.I_mul_re, Complex.I_mul_im,
      smul_eq_mul]
    calc
      u.re * (r⁻¹ * u.re) - u.im * (r⁻¹ * -u.im) = r⁻¹ * (u.re ^ 2 + u.im ^ 2) := by ring
      _ = r := by rw [← hsquare, pow_two, ← mul_assoc, inv_mul_cancel₀ hr.ne', one_mul]
  refine ⟨p, -p, hp, norm_neg p |>.trans hp, ?_⟩
  change chordDet u (p - a) * chordDet u (-p - a) < 0
  have h₁ : chordDet u (p - a) = chordDet u p - chordDet u a := by
    simp only [chordDet, Complex.sub_re, Complex.sub_im]
    ring
  have h₂ : chordDet u (-p - a) = -chordDet u p - chordDet u a := by
    simp only [chordDet, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im]
    ring
  rw [h₁, h₂, hperp]
  have hpos : 0 < (r ^ 2 / 2) ^ 2 := by positivity
  nlinarith

/-- Extending a real trajectory at its two ideal endpoints gives a disk crosscut.
The interior of the crosscut has exactly the original trajectory as its image. -/
private theorem exists_disk_crosscut
    (c : C(ℝ, Metric.ball (0 : ℂ) 1)) (hc : Injective c)
    {a b : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b)
    (hbot : Tendsto (fun t ↦ (c t).val) atBot (𝓝 a))
    (htop : Tendsto (fun t ↦ (c t).val) atTop (𝓝 b)) :
    ∃ γ : Path a b, γ.IsCrosscut (Metric.ball 0 1) ∧
      range γ ∩ Metric.ball 0 1 = range fun t ↦ (c t).val := by
  let f (x : EReal) : ℂ := EReal.rec a (fun t ↦ (c t).val) b x
  have hf : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro x
    induction x using EReal.rec with
    | bot =>
      rw [continuousAt_iff_punctured_nhds, EReal.nhdsWithin_bot, Filter.tendsto_map'_iff]
      exact hbot
    | coe t =>
      rw [ContinuousAt, EReal.nhds_coe, Filter.tendsto_map'_iff]
      exact (continuous_subtypeVal.comp c.continuous).continuousAt
    | top =>
      rw [continuousAt_iff_punctured_nhds, EReal.nhdsWithin_top, Filter.tendsto_map'_iff]
      exact htop
  have hnorm (t : ℝ) : ‖(c t).val‖ < 1 := by
    simpa only [Metric.mem_ball, dist_zero_right] using (c t).property
  have hf_inj : Injective f := by
    intro x y hxy
    induction x using EReal.rec with
    | bot =>
      induction y using EReal.rec with
      | bot => rfl
      | coe t => exact False.elim ((hnorm t).ne ((congrArg norm hxy).symm.trans ha))
      | top => exact False.elim (hab hxy)
    | coe t =>
      induction y using EReal.rec with
      | bot => exact False.elim ((hnorm t).ne ((congrArg norm hxy).trans ha))
      | coe s => exact congrArg Real.toEReal (hc (Subtype.ext hxy))
      | top => exact False.elim ((hnorm t).ne ((congrArg norm hxy).trans hb))
    | top =>
      induction y using EReal.rec with
      | bot => exact False.elim (hab hxy.symm)
      | coe t => exact False.elim ((hnorm t).ne ((congrArg norm hxy).symm.trans hb))
      | top => rfl
  let e : unitInterval ≃o EReal :=
    ENNReal.orderIsoUnitIntervalBirational.symm.trans ENNReal.logOrderIso
  have he₀ : e 0 = ⊥ := e.map_bot
  have he₁ : e 1 = ⊤ := e.map_top
  let γ : Path a b :=
    ⟨⟨f ∘ e, hf.comp e.continuous⟩, by change f (e 0) = a; rw [he₀]; rfl,
      by change f (e 1) = b; rw [he₁]; rfl⟩
  have hγ_image : γ '' Ioo (0 : unitInterval) 1 = range (fun t ↦ (c t).val) := by
    change (f ∘ e) '' Ioo (0 : unitInterval) 1 = _
    rw [image_comp, e.image_Ioo, he₀, he₁, ← EReal.range_coe_eq_Ioo, ← range_comp]
    rfl
  have ha' : a ∈ frontier (Metric.ball (0 : ℂ) 1) := by
    rwa [frontier_ball _ one_ne_zero, Metric.mem_sphere, dist_zero_right]
  have hb' : b ∈ frontier (Metric.ball (0 : ℂ) 1) := by
    rwa [frontier_ball _ one_ne_zero, Metric.mem_sphere, dist_zero_right]
  have hγ : γ.IsCrosscut (Metric.ball 0 1) := by
    rw [Path.isCrosscut_def]
    exact ⟨hf_inj.comp e.injective, ha', hb', fun t ht ↦ by
      obtain ⟨s, hs⟩ := hγ_image.subset (mem_image_of_mem γ ht)
      rw [← hs]
      exact (c s).property⟩
  exact ⟨γ, hγ, (hγ.range_inter_eq_image_Ioo isOpen_ball).trans hγ_image⟩

/-- The sign of the chord determinant is constant on an open boundary arc. -/
private theorem arc_chord_sign {a b : ℂ} {α : Path a b} (hinj : Injective α)
    (hα : range α ⊆ Metric.sphere (0 : ℂ) 1)
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b)
    {x y : ℂ} (hx : x ∈ range α) (hy : y ∈ range α)
    (hxa : x ≠ a) (hxb : x ≠ b) (hya : y ≠ a) (hyb : y ≠ b) :
    (0 < chordDet (b - a) (x - a)) ↔ (0 < chordDet (b - a) (y - a)) := by
  let S := Ioo (0 : unitInterval) 1
  have mem_interior (t : unitInterval) (h₀ : α t ≠ a) (h₁ : α t ≠ b) : t ∈ S := by
    have ht₀ : (0 : unitInterval) ≠ t := fun h ↦ h₀ (h ▸ α.source)
    have ht₁ : t ≠ (1 : unitInterval) := fun h ↦ h₁ (h ▸ α.target)
    exact ⟨lt_of_le_of_ne bot_le ht₀, lt_of_le_of_ne le_top ht₁⟩
  let f (t : unitInterval) := chordDet (b - a) (α t - a)
  have hcont : Continuous f := by
    unfold f chordDet
    fun_prop
  have hnonzero (t : unitInterval) (ht : t ∈ S) : f t ≠ 0 := by
    have hn : ‖α t‖ = 1 := by
      simpa only [Metric.mem_sphere, dist_zero_right] using hα (mem_range_self t)
    exact chordDet_ne_zero ha hb hab hn
      (fun heq ↦ (ne_of_gt ht.1) (hinj (heq.trans α.source.symm)))
      (fun heq ↦ (ne_of_lt ht.2) (hinj (heq.trans α.target.symm)))
  obtain ⟨s, rfl⟩ := hx
  obtain ⟨t, rfl⟩ := hy
  rcases isPreconnected_Ioo.mapsTo_Ioi_or_Iio hcont.continuousOn hnonzero with h | h
  · exact iff_of_true (h (mem_interior s hxa hxb)) (h (mem_interior t hya hyb))
  · exact iff_of_false (not_lt_of_gt (h (mem_interior s hxa hxb)))
      (not_lt_of_gt (h (mem_interior t hya hyb)))

private theorem mul_neg_iff_different_signs {x y : ℝ} (hx : x ≠ 0) (hy : y ≠ 0) :
    x * y < 0 ↔ ¬ (0 < x ↔ 0 < y) := by
  rcases lt_or_gt_of_ne hx with hxs | hxs <;> rcases lt_or_gt_of_ne hy with hys | hys
  · exact iff_of_false (not_lt_of_ge (mul_nonneg_of_nonpos_of_nonpos hxs.le hys.le))
      (not_not_intro (iff_of_false (not_lt_of_gt hxs) (not_lt_of_gt hys)))
  · exact iff_of_true (mul_neg_of_neg_of_pos hxs hys)
      (fun h ↦ (not_lt_of_gt hxs) (h.mpr hys))
  · exact iff_of_true (mul_neg_of_pos_of_neg hxs hys)
      (fun h ↦ (not_lt_of_gt hys) (h.mp hxs))
  · exact iff_of_false (not_lt_of_ge (mul_pos hxs hys).le)
      (not_not_intro (iff_of_true hxs hys))

/-- Points of the circle off the endpoints have opposite determinant signs exactly
when they lie on the two different boundary arcs. -/
private theorem arc_linking {a b : ℂ} {α β : Path a b}
    (hα : Injective α) (hβ : Injective β)
    (hunion : range α ∪ range β = Metric.sphere (0 : ℂ) 1)
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b)
    {x y : ℂ} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1)
    (hxa : x ≠ a) (hxb : x ≠ b) (hya : y ≠ a) (hyb : y ≠ b) :
    chordDet (b - a) (x - a) * chordDet (b - a) (y - a) < 0 ↔
      (x ∈ range α ∧ y ∈ range β) ∨ (x ∈ range β ∧ y ∈ range α) := by
  let P (z : ℂ) := 0 < chordDet (b - a) (z - a)
  have hα' : range α ⊆ Metric.sphere (0 : ℂ) 1 := hunion ▸ subset_union_left
  have hβ' : range β ⊆ Metric.sphere (0 : ℂ) 1 := hunion ▸ subset_union_right
  have cover {z : ℂ} (hz : ‖z‖ = 1) : z ∈ range α ∨ z ∈ range β := by
    change z ∈ range α ∪ range β
    simpa only [hunion, Metric.mem_sphere, dist_zero_right] using hz
  rw [mul_neg_iff_different_signs (chordDet_ne_zero ha hb hab hx hxa hxb)
    (chordDet_ne_zero ha hb hab hy hya hyb)]
  change (¬ (P x ↔ P y)) ↔ _
  constructor
  · intro h
    rcases cover hx with hαx | hβx <;> rcases cover hy with hαy | hβy
    · exact False.elim (h (arc_chord_sign hα hα' ha hb hab hαx hαy hxa hxb hya hyb))
    · exact Or.inl ⟨hαx, hβy⟩
    · exact Or.inr ⟨hβx, hαy⟩
    · exact False.elim (h (arc_chord_sign hβ hβ' ha hb hab hβx hβy hxa hxb hya hyb))
  · have diff {z w : ℂ} (hz : z ∈ range α) (hw : w ∈ range β)
        (hza : z ≠ a) (hzb : z ≠ b) (hwa : w ≠ a) (hwb : w ≠ b) : ¬ (P z ↔ P w) := by
      intro hsame
      have all_same {v : ℂ} (hv : ‖v‖ = 1) (hva : v ≠ a) (hvb : v ≠ b) : P v ↔ P z := by
        rcases cover hv with h | h
        · exact arc_chord_sign hα hα' ha hb hab h hz hva hvb hza hzb
        · exact (arc_chord_sign hβ hβ' ha hb hab h hw hva hvb hwa hwb).trans hsame.symm
      obtain ⟨c, d, hc, hd, hprod⟩ := chordDet_opposite_witnesses ha hb hab
      have ends {z w : ℂ} (h : chordDet (b - a) (z - a) * chordDet (b - a) (w - a) < 0) :
          z ≠ a ∧ z ≠ b := by
        constructor <;> intro heq <;> subst z <;> simp [chordDet, mul_comm] at h
      obtain ⟨hca, hcb⟩ := ends hprod
      obtain ⟨hda, hdb⟩ := ends (by rwa [mul_comm])
      have hopposite := (mul_neg_iff_different_signs (chordDet_ne_zero ha hb hab hc hca hcb)
        (chordDet_ne_zero ha hb hab hd hda hdb)).mp hprod
      exact hopposite ((all_same hc hca hcb).trans (all_same hd hda hdb).symm)
    rintro (⟨hx', hy'⟩ | ⟨hx', hy'⟩)
    · exact diff hx' hy' hxa hxb hya hyb
    · exact fun h ↦ diff hy' hx' hya hyb hxa hxb h.symm

/-- A ray approaching the boundary of one cell eventually lies in that cell,
provided the limit is outside the other closed hull. -/
private theorem eventually_in_crosscut_cell {τ W W' K : Set ℂ}
    (hcover : W ∪ W' = Metric.ball 0 1 \ τ) (hW' : W' ⊆ K) (hτ : τ ⊆ K)
    (hK : IsClosed K) (d : C(ℝ, Metric.ball (0 : ℂ) 1)) {l : Filter ℝ} {z : ℂ}
    (hd : Tendsto (fun t ↦ (d t).val) l (𝓝 z)) (hz : z ∉ K) :
    ∀ᶠ t in l, (d t).val ∈ W := by
  filter_upwards [hd (hK.isOpen_compl.mem_nhds hz)] with t ht
  have hmem : (d t).val ∈ Metric.ball 0 1 \ τ := ⟨(d t).property, fun h ↦ ht (hτ h)⟩
  rw [← hcover] at hmem
  exact hmem.resolve_right fun h ↦ ht (hW' h)

private theorem disk_crossing_of_det
    (c d : C(ℝ, Metric.ball (0 : ℂ) 1))
    {a b x y : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b)
    (hx : ‖x‖ = 1) (hy : ‖y‖ = 1)
    (hxa : x ≠ a) (hxb : x ≠ b) (hya : y ≠ a) (hyb : y ≠ b)
    (hxend : Tendsto (fun t ↦ (d t).val) atBot (𝓝 x))
    (hyend : Tendsto (fun t ↦ (d t).val) atTop (𝓝 y))
    {τ : Path a b} (hτ : τ.IsCrosscut (Metric.ball 0 1))
    (hτrange : range τ ∩ Metric.ball 0 1 = range fun r ↦ (c r).val)
    (hdet : chordDet (b - a) (x - a) * chordDet (b - a) (y - a) < 0) :
    ∃ s t : ℝ, c s = d t := by
  obtain ⟨α, β, hα, hβ, hu, hi, hJα, hJβ, -, -⟩ :=
    hτ.exists_filledHull_union_filledHull_eq_closedBall
  let Kα := filledHull (range τ ∪ range α)
  let Kβ := filledHull (range τ ∪ range β)
  let Wα := Kα \ (range τ ∪ range α)
  let Wβ := Kβ \ (range τ ∪ range β)
  have hαs : range α ⊆ Metric.sphere (0 : ℂ) 1 := hu ▸ subset_union_left
  have hβs : range β ⊆ Metric.sphere (0 : ℂ) 1 := hu ▸ subset_union_right
  have hfr : frontier (Metric.ball (0 : ℂ) 1) = Metric.sphere 0 1 := frontier_ball _ one_ne_zero
  have ⟨hdisj, hcover⟩ : Disjoint Wα Wβ ∧ Wα ∪ Wβ = Metric.ball 0 1 \ range τ :=
    hτ.disjoint_and_union_filledHull_sdiff isOpen_ball isBounded_ball
      (hfr.symm ▸ isJordanCurve_sphere (0 : ℂ) zero_lt_one)
      hα hβ (hfr.symm ▸ hαs) (hfr.symm ▸ hβs) hi
  have hleft {z : ℂ} (hz : z ∈ range α) (hza : z ≠ a) (hzb : z ≠ b) :
      z ∉ Kβ := by
    intro hK
    have hz' : z ∈ range β := (hτ.filledHull_range_union_range_inter_sphere hβs) ▸ ⟨hK, hαs hz⟩
    have hpair : z ∈ ({a, b} : Set ℂ) := hi ▸ ⟨hz, hz'⟩
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, hza, hzb, or_self] at hpair
  have hright {z : ℂ} (hz : z ∈ range β) (hza : z ≠ a) (hzb : z ≠ b) :
      z ∉ Kα := by
    intro hK
    have hz' : z ∈ range α := (hτ.filledHull_range_union_range_inter_sphere hαs) ▸ ⟨hK, hβs hz⟩
    have hpair : z ∈ ({a, b} : Set ℂ) := hi ▸ ⟨hz', hz⟩
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, hza, hzb, or_self] at hpair
  have tail_left {z : ℂ} {l : Filter ℝ} (h : Tendsto (fun t ↦ (d t).val) l (𝓝 z))
      (hz : z ∈ range α) (hza : z ≠ a) (hzb : z ≠ b) : ∀ᶠ r in l, (d r).val ∈ Wα :=
    eventually_in_crosscut_cell hcover (sdiff_subset : Wβ ⊆ Kβ)
      (subset_union_left.trans subset_filledHull) hJβ.isClosed.isClosed_filledHull
      d h (hleft hz hza hzb)
  have tail_right {z : ℂ} {l : Filter ℝ} (h : Tendsto (fun t ↦ (d t).val) l (𝓝 z))
      (hz : z ∈ range β) (hza : z ≠ a) (hzb : z ≠ b) : ∀ᶠ r in l, (d r).val ∈ Wβ :=
    eventually_in_crosscut_cell (by rwa [union_comm]) (sdiff_subset : Wα ⊆ Kα)
      (subset_union_left.trans subset_filledHull) hJα.isClosed.isClosed_filledHull
      d h (hright hz hza hzb)
  have hWα : Wα ⊆ Metric.ball 0 1 \ range τ := hcover ▸ subset_union_left
  have hWβ : Wβ ⊆ Metric.ball 0 1 \ range τ := hcover ▸ subset_union_right
  have hhit (r : ℝ) : (d r).val ∈ range τ ↔ ∃ s : ℝ, c s = d r := by
    constructor
    · intro hr
      have hmem : (d r).val ∈ range (fun s ↦ (c s).val) :=
        hτrange ▸ ⟨hr, (d r).property⟩
      obtain ⟨s, hs⟩ := hmem
      exact ⟨s, Subtype.ext hs⟩
    · rintro ⟨s, hs⟩
      have hmem : (d r).val ∈ range (fun s ↦ (c s).val) := ⟨s, congrArg Subtype.val hs⟩
      rw [← hτrange] at hmem
      exact hmem.1
  have hit_different_cells {r s : ℝ} (hr : (d r).val ∈ Wα) (hs : (d s).val ∈ Wβ) :
      ∃ u v : ℝ, c u = d v := by
    by_contra hn
    have drange : range (fun u ↦ (d u).val) ⊆ Wα ∪ Wβ := by
      rintro _ ⟨u, rfl⟩
      rw [hcover]
      exact ⟨(d u).property, fun h ↦ hn (let ⟨v, hv⟩ := (hhit u).mp h; ⟨v, u, hv⟩)⟩
    have hoα := hJα.isClosed.isOpen_filledHull_sdiff
    have hoβ := hJβ.isClosed.isOpen_filledHull_sdiff
    rcases IsPreconnected.subset_or_subset hoα hoβ hdisj drange
        (isPreconnected_range (continuous_subtypeVal.comp d.continuous)) with h | h
    · exact Set.disjoint_left.mp hdisj (h (mem_range_self s)) hs
    · exact Set.disjoint_left.mp hdisj hr (h (mem_range_self r))
  rcases (arc_linking hα hβ hu ha hb hab hx hy hxa hxb hya hyb).mp hdet with
    ⟨hx', hy'⟩ | ⟨hx', hy'⟩
  · obtain ⟨r, hr⟩ := (tail_left hxend hx' hxa hxb).exists
    obtain ⟨s, hs⟩ := (tail_right hyend hy' hya hyb).exists
    exact hit_different_cells hr hs
  · obtain ⟨r, hr⟩ := (tail_left hyend hy' hya hyb).exists
    obtain ⟨s, hs⟩ := (tail_right hxend hx' hxa hxb).exists
    exact hit_different_cells hr hs

private abbrev LinkedEndpointPair := {q : ℂ × ℂ // ∃ a b : ℂ,
  ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

/-- The coefficient pair determines the unit circle endpoints, including their distinctness. -/
private theorem linked_endpoint_conditions {a b : ℂ} {A : LinkedEndpointPair}
    (h : (a + b, a * b) = A.val) : ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b := by
  obtain ⟨x, y, hx, hy, hxy, hpair⟩ := A.property
  rcases same_quadratic_roots (h.trans hpair.symm) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact ⟨hx, hy, hxy⟩
  · exact ⟨hy, hx, hxy.symm⟩

/-- The frozen linked set tests the determinant of any ordering of the endpoints. -/
private theorem linked_mem_of_endpoints {Γ : Type*} [Group Γ]
    (action : Γ →* (LinkedEndpointPair ≃ₜ LinkedEndpointPair))
    {A B : LinkedEndpointPair} {a b x y : ℂ}
    (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hx : ‖x‖ = 1) (hy : ‖y‖ = 1)
    (hA : (a + b, a * b) = A.val) (hB : (x + y, x * y) = B.val) :
    (A, B) ∈ (currentIntersection action).1 ↔
      chordDet (b - a) (x - a) * chordDet (b - a) (y - a) < 0 := by
  constructor
  · rintro ⟨a', b', x', y', -, -, -, -, hA', hB', hlt⟩
    change chordDet (b' - a') (x' - a') * chordDet (b' - a') (y' - a') < 0 at hlt
    rcases same_quadratic_roots (hA'.trans hA.symm) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
      rcases same_quadratic_roots (hB'.trans hB.symm) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact hlt
    · simpa only [mul_comm] using hlt
    · rwa [chordDet_swap b' a', chordDet_swap b' a', neg_mul_neg] at hlt
    · rw [chordDet_swap b' a', chordDet_swap b' a', neg_mul_neg] at hlt
      simpa only [mul_comm] using hlt
  · intro h
    exact ⟨a, b, x, y, ha, hb, hx, hy, hA, hB, h⟩

/-- Alternating ideal endpoints imply a meeting with an injective source arc,
independently of the metrics defining the paths. -/
private theorem linked_meeting_of_injective
    {Γ : Type*} [Group Γ] (action : Γ →* (LinkedEndpointPair ≃ₜ LinkedEndpointPair))
    (c d : C(ℝ, Metric.ball (0 : ℂ) 1)) (hc : Injective c)
    {A B : LinkedEndpointPair} {a b x y : ℂ}
    (habot : Tendsto (fun t ↦ (c t).val) atBot (𝓝 a))
    (hbtop : Tendsto (fun t ↦ (c t).val) atTop (𝓝 b))
    (hxbot : Tendsto (fun t ↦ (d t).val) atBot (𝓝 x))
    (hytop : Tendsto (fun t ↦ (d t).val) atTop (𝓝 y))
    (hA : (a + b, a * b) = A.val) (hB : (x + y, x * y) = B.val)
    (hlink : (A, B) ∈ (currentIntersection action).1) : ∃ s t : ℝ, c s = d t := by
  obtain ⟨ha, hb, hab⟩ := linked_endpoint_conditions hA
  obtain ⟨hx, hy, -⟩ := linked_endpoint_conditions hB
  have hdet := (linked_mem_of_endpoints action ha hb hx hy hA hB).mp hlink
  have hdistinct : x ≠ a ∧ x ≠ b ∧ y ≠ a ∧ y ≠ b := by
    refine ⟨?_, ?_, ?_, ?_⟩ <;> intro heq <;> rw [heq] at hdet <;>
      simp [chordDet, mul_comm] at hdet
  obtain ⟨hxa, hxb, hya, hyb⟩ := hdistinct
  obtain ⟨τ, hτ, hτrange⟩ := exists_disk_crosscut c hc ha hb hab habot hbtop
  exact disk_crossing_of_det c d ha hb hab hx hy hxa hxb hya hyb hxbot hytop hτ hτrange hdet

/-- In a constant metric family the lower tracking bound separates all distinct
parameters of a lifted source geodesic. -/
private theorem tracked_source_injective
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g k : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(k.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (c : C(ℝ, disk)) (v : UnitSphere g),
        (∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)) → Injective c := by
  dsimp only
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  intro e p hp hdist c v hc
  obtain ⟨scale, _, hscale, _, _, htrack⟩ := uniformHyperbolicTracking o k g (fun _ ↦ g)
    hg (fun _ ↦ hg) tendsto_const_nhds e hdist
  have hproj (t : ℝ) : UniversalCover.proj (e.symm (c t)) =
      baseProjection g (geodesicFlow g t v) := by
    rw [← hp, e.apply_symm_apply, hc]
  have hlower := (htrack g (mem_insert _ _) v c hproj).1
  intro s t hst
  have hb := (hlower s t).1
  rw [hst] at hb
  simp only [sub_self, norm_zero, zero_div, Real.arsinh_zero, mul_zero] at hb
  have hnonpos := (div_le_iff₀ (zero_lt_one.trans_le hscale)).mp hb
  rw [zero_mul] at hnonpos
  have hzero : |t - s| = 0 := le_antisymm hnonpos (abs_nonneg _)
  exact (sub_eq_zero.mp (abs_eq_zero.mp hzero)).symm

/-- In coordinates a differentiable parametrization from a space of smaller
dimension has zero mass for any additive Haar measure. -/
private theorem addHaar_image_eq_zero_of_finrank_lt
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    [MeasurableSpace F] [BorelSpace F] (μ : Measure F) [μ.IsAddHaarMeasure]
    {f : E → F} {S : Set E} (hf : DifferentiableOn ℝ f S)
    (hfin : finrank ℝ E < finrank ℝ F) : μ (f '' S) = 0 := by
  let b := Module.finBasis ℝ F
  let b' := Pi.basisFun ℝ (Fin (finrank ℝ F))
  let e := (b.equiv b' (Equiv.refl _)).toContinuousLinearEquiv
  have he : MeasurePreserving e b.addHaar volume := by
    have hm := Module.Basis.measurePreserving_equiv b b' (Equiv.refl _)
    rw [show b'.addHaar = volume from Module.Basis.addHaar_basisFun _] at hm
    exact hm
  have hdim : dimH ((e ∘ f) '' S) < (finrank ℝ F : ℝ≥0∞) := calc
    dimH ((e ∘ f) '' S) ≤ dimH S :=
      (e.differentiable.comp_differentiableOn hf).dimH_image_le
    _ ≤ dimH (univ : Set E) := dimH_mono (subset_univ S)
    _ < (finrank ℝ F : ℝ≥0∞) := by
      rw [Real.dimH_univ_eq_finrank E]
      exact_mod_cast hfin
  have hnull : (volume : Measure (Fin (finrank ℝ F) → ℝ)) ((e ∘ f) '' S) = 0 := by
    rw [← hausdorffMeasure_pi_real, Fintype.card_fin]
    exact hausdorffMeasure_of_dimH_lt (d := (finrank ℝ F : ℝ≥0)) (by simpa using hdim)
  have hb : b.addHaar (f '' S) = 0 := by
    have hemb : MeasurableEmbedding e := e.toHomeomorph.toMeasurableEquiv.measurableEmbedding
    rw [image_comp, ← he.map_eq, hemb.map_apply, Set.preimage_image_eq _ e.injective] at hnull
    exact hnull
  exact Measure.absolutelyContinuous_isAddHaarMeasure μ b.addHaar hb

/-- The projected geodesic path determines the initial unit vector by its
velocity at time zero. -/
private theorem mixed_initial_eq_of_projected_paths
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) {v w : UnitSphere g}
    (h : ∀ t : ℝ, baseProjection g (geodesicFlow g t v) =
      baseProjection g (geodesicFlow g t w)) : v = w := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  have hcurve : g.geodesic v.val = g.geodesic w.val := funext fun t ↦ by
    rw [g.geodesic_unit, g.geodesic_unit]
    exact h t
  have hvel (z : UnitSphere g) : z.val =
      TotalSpace.mk' B (g.geodesic z.val 0) (curveVelocity 𝓘(ℝ, B) (g.geodesic z.val) 0) := by
    have he := GrassmannianEquidistribution.UnitTangent.velocity_lift z 0
    change (geodesicFlow g 0 z).val = _ at he
    rwa [(geodesicFlow g).map_zero_apply] at he
  apply Subtype.ext
  rw [hvel v, hvel w, hcurve]

/-- Replacing the initial-vector witness of a transverse representative with
any specified initial vector for the same paths leaves the phase lift unchanged. -/
private theorem mixed_sheet_lift_of_initial
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (h : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p) :
    let paths := C(ℝ, Metric.ball (0 : ℂ) 1)
    letI : MeasurableSpace paths := borel paths
    ∀ (τ : Measure paths) (initial : paths → UnitSphere h),
      (endpointCurrent h p hp).2.1 (unnormalizedLiouville h) τ →
      (∀ᵐ d ∂τ, ∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t (initial d))) →
      (endpointCurrent h p hp).1 (unnormalizedLiouville h)
        ((τ.prod (volume : Measure ℝ)).map (fun q ↦
          (q.1 q.2, geodesicFlow h q.2 (initial q.1)))) := by
  dsimp only
  let _ : MeasurableSpace C(ℝ, Metric.ball (0 : ℂ) 1) := borel _
  intro τ initial ⟨_, other, _, hother, hsheet⟩ hlift
  have heq : initial =ᵐ[τ] other := by
    filter_upwards [hlift, hother] with d hd ho
    apply mixed_initial_eq_of_projected_paths h
    intro t
    exact (hd t).symm.trans (ho t).1
  have heval : (fun q : C(ℝ, Metric.ball (0 : ℂ) 1) × ℝ ↦
      (q.1 q.2, geodesicFlow h q.2 (initial q.1))) =ᵐ[τ.prod (volume : Measure ℝ)]
      (fun q ↦ (q.1 q.2, geodesicFlow h q.2 (other q.1))) := by
    filter_upwards [Measure.quasiMeasurePreserving_fst.ae heq] with q hq
    rw [hq]
  rw [Measure.map_congr heval]
  exact hsheet

/-- Every parameter admits a compact neighborhood whose smooth two-parameter
phase image is Liouville-null in a local polar chart. -/
private theorem compact_neighborhood_null_phase_image
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) (F : ℝ × ℝ → UnitSphere g)
    (hF : ContMDiff 𝓘(ℝ, ℝ × ℝ) (𝓘(ℝ, B)).tangent ∞ (fun s ↦ (F s).val))
    (q : ℝ × ℝ) : ∃ K : Set (ℝ × ℝ), K ∈ 𝓝 q ∧ IsCompact K ∧
      (unnormalizedLiouville g : Measure (UnitSphere g)) (F '' K) = 0 := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MeasurableSpace B := borel B
  let _ : BorelSpace B := ⟨rfl⟩
  have hcont : Continuous F := Continuous.subtype_mk hF.continuous _
  let x := (F q).val.proj
  obtain ⟨U₁, hU₁, hx₁, e₁, hframe₁, horth₁⟩ :=
    TauCeti.exists_isLocalFrameOn_orthonormal (I := I) (n := ∞) (F := B)
      (V := fun y : M ↦ TangentSpace I y) x
  let idx : Fin 2 ≃ Fin (finrank ℝ B) := (finCongr Fact.out).symm
  let U := U₁ ∩ (chartAt B x).source
  have hU : IsOpen U := hU₁.inter (chartAt B x).open_source
  have hx : x ∈ U := ⟨hx₁, mem_chart_source B x⟩
  let e : Fin 2 → Π y : M, TangentSpace I y := fun j y ↦ e₁ (idx j) y
  have horth (y : M) (hy : y ∈ U) : Orthonormal ℝ (fun j ↦ e j y) :=
    (horth₁ y hy.1).comp idx idx.injective
  have hframe : IsLocalFrameOn I B ∞ e U := by
    refine ⟨fun hy ↦ (horth _ hy).linearIndependent, fun {y} hy ↦ ?_, fun j y hy ↦ ?_⟩
    · have hr : range (fun j : Fin 2 ↦ e j y) = range (fun j ↦ e₁ j y) := by
        ext z
        constructor
        · rintro ⟨j, rfl⟩
          exact ⟨idx j, rfl⟩
        · rintro ⟨j, rfl⟩
          exact ⟨idx.symm j, by simp [e]⟩
      rw [hr]
      exact hframe₁.generating hy.1
    · exact (hframe₁.contMDiffOn (idx j) y hy.1).mono inter_subset_left
  obtain ⟨δ, hδ⟩ := exists_direction hframe hx (horth x hx) (F q).property
  let pos (z : UnitSphere g) := inner ℝ (direction e z.val.proj δ) z.val.snd
  have hpos : 0 < pos (F q) := by
    change 0 < inner ℝ (direction e x δ) (F q).val.snd
    rw [hδ, real_inner_self_eq_norm_sq, (F q).property]
    norm_num
  have hposCont : ContinuousAt pos (F q) := by
    have hsection := ((hframe.contMDiffAt hU hx 0).const_smul_section
      (a := Real.cos δ)).add_section ((hframe.contMDiffAt hU hx 1).const_smul_section
      (a := Real.sin δ))
    exact (contMDiffAt_metric_component (z := (F q).val)
      (v := fun y ↦ direction e y δ) hsection).continuousAt.comp
        continuous_subtypeVal.continuousAt
  have hnear : {s | (F s).val.proj ∈ U ∧ 0 < pos (F s)} ∈ 𝓝 q :=
    inter_mem (((baseProjection g).continuous.comp hcont).continuousAt.preimage_mem_nhds
      (hU.mem_nhds hx)) ((hposCont.comp hcont.continuousAt).preimage_mem_nhds
        (isOpen_Ioi.mem_nhds hpos))
  obtain ⟨r, hr, hrsub⟩ := Metric.mem_nhds_iff.mp hnear
  let K := closedBall q (r / 2)
  have hK : IsCompact K := isCompact_closedBall _ _
  have hpatch (s : ℝ × ℝ) (hs : s ∈ K) : (F s).val.proj ∈ U ∧ 0 < pos (F s) :=
    hrsub (closedBall_subset_ball (by linarith) hs)
  let read (z : UnitSphere g) := (extChartAt I x z.val.proj, polarAngle e z.val.proj δ z.val.snd)
  have hread_smooth : ContDiffOn ℝ ∞ (read ∘ F) K := by
    intro s hs
    have hread := contMDiffAt_local_polar_read hU (o := x) inter_subset_right hframe
      (hpatch s hs).1 (hpatch s hs).2
    exact (contMDiffAt_iff_contDiffAt.mp (hread.comp s (hF s))).contDiffWithinAt
  have hread_image : MeasurableSet (read '' (F '' K)) := by
    rw [← image_comp]
    exact (hK.image_of_continuousOn hread_smooth.continuousOn).measurableSet
  refine ⟨K, closedBall_mem_nhds _ (by positivity), hK, ?_⟩
  rw [local_liouville_polar_apply g hU inter_subset_right e hframe horth δ (F '' K)
    (hK.image hcont).measurableSet (fun _ ⟨s, hs, he⟩ ↦ he ▸ hpatch s hs) hread_image]
  have hnull : ((Module.finBasis ℝ B).addHaar.prod (volume : Measure ℝ))
      (read '' (F '' K)) = 0 := by
    rw [← image_comp]
    exact addHaar_image_eq_zero_of_finrank_lt _ (hread_smooth.differentiableOn (by simp))
      (by simp [Module.finrank_prod, Fact.out (p := finrank ℝ B = 2)])
  rw [Measure.restrict_eq_zero.mpr hnull, lintegral_zero_measure]

/-- Smooth two-parameter phase families are Borel and Liouville-null. -/
private theorem smooth_phase_range_null
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M] (g : SmoothMetric B M)
    (F : ℝ × ℝ → UnitSphere g)
    (hF : ContMDiff 𝓘(ℝ, ℝ × ℝ) (𝓘(ℝ, B)).tangent ∞ (fun s ↦ (F s).val)) :
    MeasurableSet (range F) ∧ (unnormalizedLiouville g : Measure (UnitSphere g)) (range F) = 0 := by
  have hcont : Continuous F := Continuous.subtype_mk hF.continuous _
  choose K hK hcompact hnull using compact_neighborhood_null_phase_image g F hF
  obtain ⟨s, hs, hcover⟩ := TopologicalSpace.countable_cover_nhds hK
  rw [← image_univ, ← hcover, image_iUnion₂]
  exact ⟨MeasurableSet.biUnion hs (fun x _ ↦ (hcompact x |>.image hcont).measurableSet),
    (measure_biUnion_null_iff hs).mpr (fun x _ ↦ hnull x)⟩

/-- The measurable inverse image of a downstairs null set has zero mass for
a measure satisfying the local sheet identity. -/
private theorem mixed_sheet_preimage_null
    {D M Z : Type*} [TopologicalSpace D] [TopologicalSpace M] [SecondCountableTopology D]
    [MeasurableSpace D] [BorelSpace D] [MeasurableSpace Z]
    (p : C(D, M)) (hp : IsCoveringMap p) (b : Z → M) (ν : Measure Z) (ρ : Measure (D × Z))
    (hρ : ∀ W : Set D, IsOpen W → InjOn p W →
      (ρ.restrict (W ×ˢ univ)).map Prod.snd = ν.restrict (b ⁻¹' (p '' W)))
    {S : Set Z} (hS : MeasurableSet S) (hν : ν S = 0) : ρ (Prod.snd ⁻¹' S) = 0 := by
  choose W hW hx hpinj using hp.isLocalHomeomorph.isLocallyInjective
  obtain ⟨s, hs, hcover⟩ := TopologicalSpace.countable_cover_nhds
    (fun x ↦ (hW x).mem_nhds (hx x))
  have hpieces : Prod.snd ⁻¹' S = ⋃ x ∈ s, W x ×ˢ S := by
    ext q
    constructor
    · intro hq
      have hq₁ : q.1 ∈ ⋃ x ∈ s, W x := hcover.symm ▸ mem_univ _
      obtain ⟨x, hx', hWq⟩ := mem_iUnion₂.mp hq₁
      exact mem_iUnion₂.mpr ⟨x, hx', hWq, hq⟩
    · intro hq
      obtain ⟨_, _, _, hq₂⟩ := mem_iUnion₂.mp hq
      exact hq₂
  rw [hpieces]
  apply (measure_biUnion_null_iff hs).mpr
  intro x _
  have heq : Prod.snd ⁻¹' S ∩ (W x ×ˢ univ) = W x ×ˢ S := by
    ext q
    simp [and_comm]
  have hsheet := congrArg (fun μ : Measure Z ↦ μ S) (hρ (W x) (hW x) (hpinj x))
  rw [Measure.map_apply measurable_snd hS, Measure.restrict_apply (measurable_snd hS), heq,
    Measure.restrict_apply hS] at hsheet
  exact hsheet.trans (measure_mono_null inter_subset_left hν)

section TangentFamilies

open GrassmannianEquidistribution GrassmannianEquidistribution.SmoothMetric

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

/-- Normalization in the target metric is smooth on the nonzero source velocity
curve. The derivative of the metric evaluation is taken in the ambient bundle. -/
private theorem mixed_smooth_radial_orbit (g h : SmoothMetric B M) (v : UnitSphere g) :
    ContMDiff 𝓘(ℝ) (IB).tangent ∞
      (fun s : ℝ ↦ (radial g h (geodesicFlow g s v)).val) := by
  have hinner : ∀ s : ℝ, ContMDiffAt 𝓘(ℝ) 𝓘(ℝ) ∞
      (fun t : ℝ ↦ h.inner (geodesicFlow g t v).val.proj (geodesicFlow g t v).val.snd
        (geodesicFlow g t v).val.snd) s := by
    intro s
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    have hflow := (UnitTangent.smooth_sprayFlow (I := IB) (M := M)).comp
      (contMDiff_id.prodMk (contMDiff_const (c := v.val)))
    exact (isSmoothMetricFamilyOn_const h univ).contMDiffAt_inner_comp
      (b := fun t : ℝ ↦ (geodesicFlow g t v).val.proj)
      (v := fun t : ℝ ↦ (geodesicFlow g t v).val.snd)
      (w := fun t : ℝ ↦ (geodesicFlow g t v).val.snd) le_rfl
      (contMDiffAt_const (c := (0 : ℝ))) (Eventually.of_forall fun _ ↦ mem_univ _)
      (hflow s) (hflow s)
  intro s
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hflow := (GrassmannianEquidistribution.UnitTangent.smooth_sprayFlow (I := IB) (M := M)).comp
    (contMDiff_id.prodMk (contMDiff_const (c := v.val)))
  have hp := h.pos _ _ (g.unit_ne_zero (geodesicFlow g s v))
  exact (((hinner s).sqrt hp.ne').inv₀ (Real.sqrt_pos.mpr hp).ne').smul_totalSpace (hflow s)

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
/-- The reversal of a smooth sphere-valued curve is smooth as a tangent-bundle curve. -/
private theorem mixed_smooth_reverse (g : SmoothMetric B M) (F : ℝ → UnitSphere g)
    (hF : ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t ↦ (F t).val)) :
    ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t ↦ (reversal g (F t)).val) := by
  change ContMDiff 𝓘(ℝ) (IB).tangent ∞
    (fun t ↦ (⟨(F t).val.proj, -(F t).val.snd⟩ : TangentBundle IB M))
  simpa only [neg_one_smul] using
    (contMDiff_const (c := (-1 : ℝ))).smul_totalSpace hF

/-- Saturating a smooth family of unit vectors by the geodesic flow is a
smooth two-parameter map into the ambient tangent bundle. -/
private theorem mixed_smooth_saturation (g : SmoothMetric B M) (F : ℝ → UnitSphere g)
    (hF : ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t ↦ (F t).val)) :
    ContMDiff 𝓘(ℝ, ℝ × ℝ) (IB).tangent ∞
      (fun q : ℝ × ℝ ↦ (geodesicFlow g q.1 (F q.2)).val) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hs := (GrassmannianEquidistribution.UnitTangent.smooth_sprayFlow (I := IB) (M := M)).comp
    (contMDiff_fst.prodMk (hF.comp contMDiff_snd))
  rw [← modelWithCornersSelf_prod, chartedSpaceSelf_prod] at hs
  exact hs

end TangentFamilies

/-- Tangencies force the entire downstairs target orbit to remain in the null
union of the two flow-saturated tangent families. -/
private theorem mixed_tangent_lines_null
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g h : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p)
    (c : C(ℝ, Metric.ball (0 : ℂ) 1)) (v : UnitSphere g) :
    let paths := C(ℝ, Metric.ball (0 : ℂ) 1)
    letI : MeasurableSpace paths := borel paths
    ∀ (τ : Measure paths) (initial : paths → UnitSphere h), Measurable initial →
      (endpointCurrent h p hp).2.1 (unnormalizedLiouville h) τ →
      (∀ᵐ d ∂τ, ∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t (initial d))) →
      τ {d | (∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t (initial d))) ∧
        ∃ s t : ℝ, c s = d t ∧
          (radial g h (geodesicFlow g s v) = geodesicFlow h t (initial d) ∨
            radial g h (geodesicFlow g s v) = reversal h (geodesicFlow h t (initial d)))} = 0 := by
  dsimp only
  let paths := C(ℝ, Metric.ball (0 : ℂ) 1)
  let _ : MeasurableSpace paths := borel paths
  have _ : BorelSpace paths := ⟨rfl⟩
  intro τ initial hi hτ hlift
  let T : Set paths := {d | (∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t (initial d))) ∧
    ∃ s t : ℝ, c s = d t ∧
      (radial g h (geodesicFlow g s v) = geodesicFlow h t (initial d) ∨
        radial g h (geodesicFlow g s v) = reversal h (geodesicFlow h t (initial d)))}
  change τ T = 0
  let plus (s : ℝ) := radial g h (geodesicFlow g s v)
  let minus (s : ℝ) := reversal h (plus s)
  let positiveFamily (q : ℝ × ℝ) := geodesicFlow h q.1 (plus q.2)
  let negativeFamily (q : ℝ × ℝ) := geodesicFlow h q.1 (minus q.2)
  have hplus := mixed_smooth_radial_orbit g h v
  obtain ⟨hmPlus, hnPlus⟩ := smooth_phase_range_null h positiveFamily
    (mixed_smooth_saturation h plus hplus)
  obtain ⟨hmMinus, hnMinus⟩ := smooth_phase_range_null h negativeFamily
    (mixed_smooth_saturation h minus (mixed_smooth_reverse h plus hplus))
  let S := range positiveFamily ∪ range negativeFamily
  have hmS : MeasurableSet S := hmPlus.union hmMinus
  have hnS : (unnormalizedLiouville h : Measure (UnitSphere h)) S = 0 :=
    measure_union_null hnPlus hnMinus
  let phase (q : paths × ℝ) := (q.1 q.2, geodesicFlow h q.2 (initial q.1))
  have hphase : Measurable phase :=
    (continuous_fst.eval continuous_snd).measurable.prodMk
      ((geodesicFlow h).cont'.measurable.comp (measurable_snd.prodMk (hi.comp measurable_fst)))
  have hsheet := mixed_sheet_lift_of_initial h p hp τ initial hτ hlift
  have hzero := mixed_sheet_preimage_null p hp (baseProjection h)
    (unnormalizedLiouville h : Measure (UnitSphere h)) ((τ.prod (volume : Measure ℝ)).map phase)
    hsheet.2 hmS hnS
  rw [Measure.map_apply hphase (measurable_snd hmS)] at hzero
  have hsub : T ×ˢ Icc (0 : ℝ) 1 ⊆ phase ⁻¹' (Prod.snd ⁻¹' S) := by
    rintro ⟨d, u⟩ ⟨⟨_, s, t, _, ht⟩, _⟩
    change geodesicFlow h u (initial d) ∈ S
    have hshift : geodesicFlow h (u - t) (geodesicFlow h t (initial d)) =
        geodesicFlow h u (initial d) := by
      rw [← Flow.map_add, sub_add_cancel]
    rcases ht with hp | hm
    · exact Or.inl ⟨(u - t, s), congrArg (geodesicFlow h (u - t)) hp |>.trans hshift⟩
    · have he : minus s = geodesicFlow h t (initial d) :=
        (congrArg (reversal h) hm).trans (h.reverse_involutive _)
      exact Or.inr ⟨(u - t, s), (congrArg (geodesicFlow h (u - t)) he).trans hshift⟩
  simpa only [Measure.prod_prod, Real.volume_Icc, sub_zero, ENNReal.ofReal_one, mul_one]
    using measure_mono_null hsub hzero

private theorem mixed_ae_notMem_of_null {A : Type*} [MeasurableSpace A]
    {μ : Measure A} {S : Set A} (h : μ S = 0) : ∀ᵐ x ∂μ, x ∉ S := by
  rw [MeasureTheory.ae_iff, show {x | ¬ x ∉ S} = S by ext x; simp]
  exact h

/-- Linked mixed-metric lines meet, and tangent target lines have zero
Liouville transverse mass. -/
theorem mixedTangenciesNull
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h k : SmoothMetric B M) (hg : NoConjugatePoints g) (_hh : NoConjugatePoints h) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(k.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    let paths := C(ℝ, disk)
    letI : MeasurableSpace paths := borel paths
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk))
        (boundary : FundamentalGroup M o →* (circle ≃ₜ circle))
        (action : FundamentalGroup M o →* (E ≃ₜ E)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
            (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : circle) (q : E),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        let isLiftG : paths → UnitSphere g → Prop := fun c v ↦
          ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)
        let isLiftH : paths → UnitSphere h → Prop := fun d w ↦
          ∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t w)
        let hasEnds : paths → E → Prop := fun c x ↦ ∃ a b : ℂ,
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
        let linked : Set (E × E) := (currentIntersection action).1
        ∀ (c : paths) (v : UnitSphere g) (x : E), isLiftG c v → hasEnds c x →
          (∀ (d : paths) (w : UnitSphere h) (y : E), isLiftH d w → hasEnds d y →
            (x, y) ∈ linked → ∃ s t : ℝ, c s = d t) ∧
          ∀ (C : Measure E) (τ : Measure paths) (ends : paths → E) (initial : paths → UnitSphere h),
            liouvilleCurrent h p hp C → (endpointCurrent h p hp).2.1 (unnormalizedLiouville h) τ →
            Measurable ends → (∀ᵐ d ∂τ, hasEnds d (ends d)) → τ.map ends = C →
            Measurable initial → (∀ᵐ d ∂τ, isLiftH d (initial d)) →
            let tangent : UnitSphere h → ℝ → ℝ → Prop := fun w s t ↦
              radial g h (geodesicFlow g s v) = geodesicFlow h t w ∨
                radial g h (geodesicFlow g s v) = reversal h (geodesicFlow h t w)
            let tangentLines : Set paths := {d | isLiftH d (initial d) ∧
              ∃ s t : ℝ, c s = d t ∧ tangent (initial d) s t}
            τ tangentLines = 0 ∧
              (∀ᵐ d ∂τ, (x, ends d) ∈ linked →
                ∃ s t : ℝ, c s = d t ∧ ¬tangent (initial d) s t) :=
  by
    dsimp only
    let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    intro e p hp he hdisk deck boundary action _ _ _ c v x hc hx
    let _ : Nonempty M := ⟨o⟩
    let _ : MeasurableSpace C(ℝ, Metric.ball (0 : ℂ) 1) := borel _
    have hinj := tracked_source_injective g k hg o e p he hdisk c v hc
    obtain ⟨a, b, ha, hb, hab⟩ := hx
    have hmeet (d : C(ℝ, Metric.ball (0 : ℂ) 1)) (y : LinkedEndpointPair)
        (hy : ∃ a b : ℂ, Tendsto (fun t ↦ (d t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (d t).val) atTop (𝓝 b) ∧ (a + b, a * b) = y.val)
        (hlink : (x, y) ∈ (currentIntersection action).1) : ∃ s t : ℝ, c s = d t := by
      obtain ⟨x', y', hx', hy', hxy⟩ := hy
      exact linked_meeting_of_injective action c d hinj ha hb hx' hy' hab hxy hlink
    refine ⟨fun d _ y _ hy hlink ↦ hmeet d y hy hlink, ?_⟩
    intro C τ ends initial _ hτ _ hends _ hi hlift
    have hnull := mixed_tangent_lines_null g h p hp c v τ initial hi hτ hlift
    refine ⟨hnull, ?_⟩
    have hnot := mixed_ae_notMem_of_null hnull
    filter_upwards [hlift, hends, hnot] with d hd hE hN hlink
    obtain ⟨s, t, hst⟩ := hmeet d (ends d) hE hlink
    exact ⟨s, t, hst, fun ht ↦ hN ⟨hd, s, t, hst, ht⟩⟩

end GrassmannianYangyang.Provider
