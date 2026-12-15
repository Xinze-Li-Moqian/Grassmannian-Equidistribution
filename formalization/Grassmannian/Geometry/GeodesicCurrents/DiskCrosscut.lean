module

public import Grassmannian.Geometry.GeodesicCurrents.CurrentIntersection
public import Grassmannian.Geometry.GeodesicCurrents.KleinDisk
import Mathlib.Analysis.SpecialFunctions.Log.ENNRealLogExp
import TauCeti.Analysis.Complex.Conformal.PrimeEnd.Crosscut.Decomposition

/-!
# Meetings of paths with ideal endpoints

An injective path between two distinct ideal endpoints cuts the disk into
two cells. Linking places the tails of the second path in different cells,
forcing a meeting. For the converse we use a transverse coordinate at the
meeting. Only the argument for two geodesics of the same metric needs it.
-/

public noncomputable section

open Filter Function Metric Set TauCeti
open scoped Topology

namespace Grassmannian.Surfaces.DiskCrosscut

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

/-- If both tails lie in a connected cell of the crosscut complement, its transverse
coordinate cannot change sign and there is no meeting. -/
private theorem no_hit_same_cell (c d : C(ℝ, Metric.ball (0 : ℂ) 1))
    {T W : Set ℂ} (hτrange : T ∩ Metric.ball 0 1 = range fun r ↦ (c r).val)
    (hcoordinate : ∀ s t : ℝ, c s = d t →
      ∃ F : C(Metric.ball (0 : ℂ) 1, ℝ),
        (∀ z, F z = 0 ↔ z ∈ range c) ∧ ∀ r : ℝ, F (d r) = r - t)
    (hW : W ⊆ Metric.ball 0 1 \ T) (hconnected : IsPreconnected W)
    (hbot : ∀ᶠ r in atBot, (d r).val ∈ W) (htop : ∀ᶠ r in atTop, (d r).val ∈ W) :
    ¬ (∃ s t : ℝ, c s = d t) := by
  rintro ⟨s, t, hmeet⟩
  obtain ⟨F, hzero, hdF⟩ := hcoordinate s t hmeet
  let V : Set ↑(Metric.ball (0 : ℂ) 1) := Subtype.val ⁻¹' W
  have hV : IsPreconnected V := by
    apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
    rwa [image_preimage_eq_inter_range, Subtype.range_val,
      inter_eq_left.mpr (hW.trans sdiff_subset)]
  have hne : ∀ z ∈ V, F z ≠ 0 := by
    intro z hz hFz
    obtain ⟨r, rfl⟩ := (hzero z).mp hFz
    exact (hW hz).2
      ((hτrange.symm ▸ (mem_range_self r : (c r).val ∈ range fun u ↦ (c u).val)).1)
  obtain ⟨u, hu', hut⟩ := (hbot.and (eventually_lt_atBot t)).exists
  obtain ⟨v, hv', htv⟩ := (htop.and (eventually_gt_atTop t)).exists
  rcases hV.mapsTo_Ioi_or_Iio F.continuous.continuousOn hne with h | h
  · have hpos : 0 < F (d u) := h hu'
    rw [hdF] at hpos
    linarith
  · have hneg : F (d v) < 0 := h hv'
    rw [hdF] at hneg
    linarith

/-- A disk crosscut encloses two connected cells against the two circle arcs.
If the second trajectory hits it, the transverse coordinate places its two tails in
different cells. If the tails belong to different cells, connectedness forces a hit. -/
private theorem disk_crossing
    (c d : C(ℝ, Metric.ball (0 : ℂ) 1))
    {a b x y : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b)
    (hx : ‖x‖ = 1) (hy : ‖y‖ = 1)
    (hxa : x ≠ a) (hxb : x ≠ b) (hya : y ≠ a) (hyb : y ≠ b)
    (hxend : Tendsto (fun t ↦ (d t).val) atBot (𝓝 x))
    (hyend : Tendsto (fun t ↦ (d t).val) atTop (𝓝 y))
    {τ : Path a b} (hτ : τ.IsCrosscut (Metric.ball 0 1))
    (hτrange : range τ ∩ Metric.ball 0 1 = range fun r ↦ (c r).val) :
    ((∀ s t : ℝ, c s = d t →
      ∃ F : C(Metric.ball (0 : ℂ) 1, ℝ),
        (∀ z, F z = 0 ↔ z ∈ range c) ∧ ∀ r : ℝ, F (d r) = r - t) →
      (∃ s t : ℝ, c s = d t) → chordDet (b - a) (x - a) * chordDet (b - a) (y - a) < 0) ∧
    (chordDet (b - a) (x - a) * chordDet (b - a) (y - a) < 0 → ∃ s t : ℝ, c s = d t) := by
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
  rw [arc_linking hα hβ hu ha hb hab hx hy hxa hxb hya hyb]
  constructor
  · intro hcoordinate hmeet
    have mem_both {z : ℂ} (hz : ‖z‖ = 1) : z ∈ range α ∨ z ∈ range β := by
      change z ∈ range α ∪ range β
      simpa only [hu, Metric.mem_sphere, dist_zero_right] using hz
    rcases mem_both hx with hx' | hx' <;> rcases mem_both hy with hy' | hy'
    · exact False.elim (no_hit_same_cell c d hτrange hcoordinate hWα
        hJα.isConnected_filledHull_sdiff.isPreconnected
        (tail_left hxend hx' hxa hxb) (tail_left hyend hy' hya hyb) hmeet)
    · exact Or.inl ⟨hx', hy'⟩
    · exact Or.inr ⟨hx', hy'⟩
    · exact False.elim (no_hit_same_cell c d hτrange hcoordinate hWβ
        hJβ.isConnected_filledHull_sdiff.isPreconnected
        (tail_right hxend hx' hxa hxb) (tail_right hyend hy' hya hyb) hmeet)
  · rintro (⟨hx', hy'⟩ | ⟨hx', hy'⟩)
    · obtain ⟨r, hr⟩ := (tail_left hxend hx' hxa hxb).exists
      obtain ⟨s, hs⟩ := (tail_right hyend hy' hya hyb).exists
      exact hit_different_cells hr hs
    · obtain ⟨r, hr⟩ := (tail_left hyend hy' hya hyb).exists
      obtain ⟨s, hs⟩ := (tail_right hxend hx' hxa hxb).exists
      exact hit_different_cells hr hs

/-- The coefficient pair determines the unit circle endpoints, including their distinctness. -/
theorem linked_endpoint_conditions {a b : ℂ} {A : Measures.EndpointPair}
    (h : (a + b, a * b) = A.val) : ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b := by
  obtain ⟨x, y, hx, hy, hxy, hpair⟩ := A.property
  rcases same_quadratic_roots (h.trans hpair.symm) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact ⟨hx, hy, hxy⟩
  · exact ⟨hy, hx, hxy.symm⟩

/-- The linked set tests the determinant of any ordering of the endpoints. -/
private theorem linked_mem_of_endpoints {Γ : Type*} [Group Γ]
    (action : Γ →* (Measures.EndpointPair ≃ₜ Measures.EndpointPair))
    {A B : Measures.EndpointPair} {a b x y : ℂ}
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
theorem meeting_of_linked
    {Γ : Type*} [Group Γ] (action : Γ →* (Measures.EndpointPair ≃ₜ Measures.EndpointPair))
    (c d : C(ℝ, Metric.ball (0 : ℂ) 1)) (hc : Injective c)
    {A B : Measures.EndpointPair} {a b x y : ℂ}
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
  exact (disk_crossing c d ha hb hab hx hy hxa hxb hya hyb hxbot hytop hτ hτrange).2 hdet

/-- With distinct ideal endpoints, a transverse coordinate at a meeting
forces the two pairs to be linked. -/
theorem linked_of_meeting
    {Γ : Type*} [Group Γ] (action : Γ →* (Measures.EndpointPair ≃ₜ Measures.EndpointPair))
    (c d : C(ℝ, Metric.ball (0 : ℂ) 1)) (hc : Injective c)
    {A B : Measures.EndpointPair} {a b x y : ℂ}
    (habot : Tendsto (fun t ↦ (c t).val) atBot (𝓝 a))
    (hbtop : Tendsto (fun t ↦ (c t).val) atTop (𝓝 b))
    (hxbot : Tendsto (fun t ↦ (d t).val) atBot (𝓝 x))
    (hytop : Tendsto (fun t ↦ (d t).val) atTop (𝓝 y))
    (hA : (a + b, a * b) = A.val) (hB : (x + y, x * y) = B.val)
    (hdistinct : x ≠ a ∧ x ≠ b ∧ y ≠ a ∧ y ≠ b)
    (hcoordinate : ∀ s t : ℝ, c s = d t →
      ∃ F : C(Metric.ball (0 : ℂ) 1, ℝ),
        (∀ z, F z = 0 ↔ z ∈ range c) ∧ ∀ r : ℝ, F (d r) = r - t)
    (hhit : ∃ s t : ℝ, c s = d t) : (A, B) ∈ (currentIntersection action).1 := by
  obtain ⟨ha, hb, hab⟩ := linked_endpoint_conditions hA
  obtain ⟨hx, hy, -⟩ := linked_endpoint_conditions hB
  obtain ⟨hxa, hxb, hya, hyb⟩ := hdistinct
  obtain ⟨τ, hτ, hτrange⟩ := exists_disk_crosscut c hc ha hb hab habot hbtop
  apply (linked_mem_of_endpoints action ha hb hx hy hA hB).mpr
  exact (disk_crossing c d ha hb hab hx hy hxa hxb hya hyb hxbot hytop hτ hτrange).1
    hcoordinate hhit

end Grassmannian.Surfaces.DiskCrosscut
