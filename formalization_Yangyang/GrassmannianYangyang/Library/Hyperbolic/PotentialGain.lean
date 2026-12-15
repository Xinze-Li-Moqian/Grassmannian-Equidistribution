module

public import GrassmannianYangyang.Frozen.Hyperbolic.Hyperbolic
public import GrassmannianYangyang.Frozen.Hyperbolic.Geodesic
public import GrassmannianYangyang.Frozen.Hyperbolic.Frame
public import GrassmannianYangyang.Frozen.Hyperbolic.Quasi
public import GrassmannianYangyang.Frozen.Hyperbolic.Potential
import GrassmannianYangyang.Frozen.Hyperbolic.NearCase
import GrassmannianYangyang.Frozen.Hyperbolic.CylinderSearch
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Potential gain in the Morse induction

Following Gouëzel's AFP theory Morse_Gromov_Theorem, Morse_Gromov_theorem_aux1,
case 2.2 (Gouëzel–Shchur, arXiv:1810.04579). The cylinder separation pays for
both the length decrement and the error in the Gromov product.
-/

@[expose] public noncomputable section

open Set Real

namespace GrassmannianYangyang.Hyperbolic.Provider

/-- Absorb the projection and quasi-geodesic errors into the cylinder exponent. -/
private lemma separation {η L C d w h : ℝ} {k : ℕ}
    (hη : 0 < η) (hL : 0 < L) (hC : 0 ≤ C) (hd : 55 * η + 4 * C ≤ d)
    (hh : 0 ≤ h) (hw : w / L ≤ 4 * (2 ^ k * d) + 20 * η + C)
    (hs : 5 * η ≤ 4 * exp (log 2 / 2) * L * h *
      exp (-(2 ^ k * d - C / 2 - (if k = 0 then 0 else 8 * η)) * log 2 / (5 * η))) :
    5 * η ≤ 4 * L * exp (-(459 / 50 : ℝ) * log 2) * h *
      exp (-(11 * log 2 / (2000 * η * L)) * w) := by
  have hl : 0 < log 2 := log_pos (by norm_num)
  have hd0 : 0 ≤ d := by linarith
  have hB : d ≤ 2 ^ k * d := le_mul_of_one_le_left hd0 (one_le_pow₀ (by norm_num))
  have hQ : C / 2 + (if k = 0 then 0 else 8 * η) ≤ 22 / 25 * (2 ^ k * d - 55 * η) := by
    split
    · linarith
    · next hk =>
        have hpow : (2 : ℝ) ^ 1 ≤ 2 ^ k :=
          pow_le_pow_right₀ (by norm_num) (Nat.one_le_iff_ne_zero.mpr hk)
        linarith [mul_le_mul_of_nonneg_right hpow hd0]
  let A := 2 ^ k * d - C / 2 - (if k = 0 then 0 else 8 * η)
  have hcoeff : 5 * η / 2 - A ≤ -(459 / 50) * (5 * η) - 11 / 400 * (w / L) := by
    unfold A
    linarith only [hw, hd, hB, hC, hQ]
  have he : log 2 / 2 + -A * log 2 / (5 * η) ≤
      -(459 / 50) * log 2 + -(11 * log 2 / (2000 * η * L)) * w := by
    calc
      _ = (5 * η / 2 - A) * (log 2 / (5 * η)) := by field_simp; ring
      _ ≤ _ := mul_le_mul_of_nonneg_right hcoeff (by positivity : 0 ≤ log 2 / (5 * η))
      _ = _ := by field_simp; ring
  have hexp := mul_le_mul_of_nonneg_left (exp_le_exp.mpr he) (by positivity : 0 ≤ 4 * L * h)
  rw [exp_add, exp_add] at hexp
  exact hs.trans (by unfold A at hexp; linarith only [hexp])

/-- Convert the separation estimate to a length quantum and a potential drop. -/
private lemma potentialDrop {η L h w T : ℝ} (C : ℝ)
    (hη : 0 < η) (hL : 0 < L) (hh : 0 ≤ h) (hw : 0 ≤ w) (hT : w ≤ T)
    (hs : 5 * η ≤ 4 * L * exp (-(459 / 50 : ℝ) * log 2) * h *
      exp (-(11 * log 2 / (2000 * η * L)) * w)) :
    w - h + η / (4 * L) ≤ T ∧
      morsePotential η L C (w-h) + 22 * η ≤ morsePotential η L C T := by
  let E := exp (-(459 / 50 : ℝ) * log 2)
  let K := 11 * log 2 / (2000 * η * L)
  let M := 3200 * L ^ 2 * η * E / log 2
  have hl : 0 < log 2 := log_pos (by norm_num)
  have hK : 0 < K := by unfold K; positivity
  have hE : 0 < E := exp_pos _
  have hM : 0 < M := by unfold M; positivity
  change 5 * η ≤ 4 * L * E * h * exp (-K * w) at hs
  constructor
  · have hE1 : E ≤ 1 := exp_le_one_iff.mpr (by linarith only [hl])
    have hw1 : exp (-K * w) ≤ 1 :=
      exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hK.le) hw)
    have hlen : η / (4 * L) ≤ h := by
      apply (div_le_iff₀ (by positivity : 0 < 4 * L)).mpr
      have ha := mul_le_of_le_one_right (by positivity : 0 ≤ 4 * L * E * h) hw1
      have hb := mul_le_of_le_one_right (by positivity : 0 ≤ 4 * L * h) hE1
      linarith only [hη, hs, ha, hb]
    linarith only [hlen, hT]
  · have hexp := mul_le_mul_of_nonneg_right (add_one_le_exp (K * h)) (exp_pos (-K * w)).le
    rw [← exp_add, show K * h + -K * w = -K * (w - h) by ring] at hexp
    have hmono := exp_le_exp.mpr (mul_le_mul_of_nonpos_left hT (neg_nonpos.mpr hK.le))
    have hdiff : K * h * exp (-K * w) ≤ exp (-K * (w - h)) - exp (-K * T) := by
      linarith only [hexp, hmono]
    have hMK : M * K = 22 / 5 * (4 * L * E) := by
      unfold M K
      field_simp
      ring
    have hgain := mul_le_mul_of_nonneg_left hdiff hM.le
    rw [← mul_assoc, ← mul_assoc, hMK] at hgain
    change _ + M * (1 - exp (-K * (w-h))) + 22 * η ≤ _ + M * (1 - exp (-K * T))
    linarith only [hgain, hs]

/-- Search the deeper outer interval, keeping the opposite minimizer fixed. -/
private lemma orientedGain {X : Type*} [MetricSpace X] {δ η L C u l y v d : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f p : ℝ → X} {H : Set X} {a m : X} (hH : SegmentBetween H a m)
    (hf : QuasiGeodesicOn u v L C f) (hc : ContinuousOn f (Icc u v))
    (hp : ∀ t : ℝ, t ∈ Icc u v → IsProjection H (f t) (p t))
    (hul : u ≤ l) (hly : l ≤ y) (hyv : y ≤ v)
    (hgap : 14 * η ≤ dist (p u) (p l))
    (hcross : ∀ s ∈ Icc u l, dist (p s) (p y) ≤ 20 * η)
    (hd : 55 * η + 4 * C ≤ d) (hfar : ∀ t ∈ Icc u l, d ≤ Metric.infDist (f t) H)
    (hy : Metric.infDist (f y) H ≤ d) :
    ∃ t ∈ Icc u l, y-t + η / (4*L) ≤ v-u ∧
      morsePotential η L C (y-t) + 22 * η ≤ morsePotential η L C (v-u) := by
  obtain ⟨_, hL, hC, hq⟩ := hf
  have sub : Icc u l ⊆ Icc u v := Icc_subset_Icc le_rfl (hly.trans hyv)
  obtain ⟨k, s, t, hs, ht, hdepth, hsep⟩ :=
    morseCylinderSearch hδ hX hη hL hC hul hd hH (hc.mono sub)
      (fun i j hi hj => (hq i j (sub hi) (sub hj)).2)
      (fun i hi => hp i (sub hi)) hfar hgap
  have hsl : s ∈ Icc u l := ⟨hs.1, hs.2.trans ht.2⟩
  have hy' : y ∈ Icc u v := ⟨hul.trans hly, hyv⟩
  have hsy : s ≤ y := hsl.2.trans hly
  have hw : (y-s) / L ≤ 4 * (2 ^ k * d) + 20 * η + C := by
    have hlower := (hq s y (sub hsl) hy').1
    rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr hsy)] at hlower
    rw [pow_add] at hdepth
    rw [← (hp s (sub hsl)).2] at hdepth
    rw [← (hp y hy').2, dist_comm] at hy
    linarith only [hlower, hdepth, hy, hcross s hsl,
      dist_triangle (f s) (p s) (f y), dist_triangle (p s) (p y) (f y)]
  have he := hδ.1.trans_lt hη
  have hL' := zero_lt_one.trans_le hL
  have hh := sub_nonneg.mpr hs.2
  have hscalar := separation he hL' hC hd hh hw hsep
  have hdrop := potentialDrop C he hL' hh (sub_nonneg.mpr hsy)
    (sub_le_sub hyv hs.1) hscalar
  rw [show y - s - (t - s) = y - t by ring] at hdrop
  exact ⟨t, ht, hdrop⟩

/-- Reflection exchanges the two outer intervals and preserves the quasi-geodesic bounds. -/
private lemma reflectQuasi {X : Type*} [MetricSpace X] {u v L C : ℝ} {f : ℝ → X}
    (hf : QuasiGeodesicOn u v L C f) :
    QuasiGeodesicOn (-v) (-u) L C (fun i => f (-i)) := by
  refine ⟨neg_le_neg hf.1, hf.2.1, hf.2.2.1, ?_⟩
  intro i j hi hj
  have flip : ∀ a ∈ Icc (-v) (-u), -a ∈ Icc u v :=
    fun _ ha => ⟨by simpa using neg_le_neg ha.2, by simpa using neg_le_neg ha.1⟩
  have h := hf.2.2.2 _ _ (flip i hi) (flip j hj)
  rwa [neg_sub_neg, abs_sub_comm] at h

/-- Either the product meets the bound or the shorter span pays for the product error. -/
theorem morsePotentialGain {X : Type*} [MetricSpace X] {δ η L C u l z r v : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f p : ℝ → X} {H : Set X} {m : X} (hf : QuasiGeodesicOn u v L C f)
    (hcont : ContinuousOn f (Icc u v)) (hF : MorseFrame η u l z r v f p H m) :
    Metric.gromovProduct (f z) (f u) (f v) ≤ morsePotential η L C (v-u) ∨
    ∃ s t : ℝ, s ∈ Icc u z ∧ t ∈ Icc z v ∧
      t-s + η / (4*L) ≤ v-u ∧
      Metric.gromovProduct (f z) (f u) (f v) ≤ Metric.gromovProduct (f z) (f s) (f t) + 22 * η ∧
      morsePotential η L C (t-s) + 22 * η ≤ morsePotential η L C (v-u) := by
  obtain ⟨hl, hr, hH, hp, hleft, hright, hcross, hprod⟩ := hF
  have hdist : ContinuousOn (fun i => Metric.infDist (f i) H) (Icc u v) :=
    (Metric.continuous_infDist_pt H).comp_continuousOn hcont
  have huz := hl.1.trans hl.2
  have hzv := hr.1.trans hr.2
  obtain ⟨x, hx, hxmin⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.mpr hl.1)
    (hdist.mono (Icc_subset_Icc le_rfl (hl.2.trans hzv)))
  obtain ⟨y, hy, hymin⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.mpr hr.2)
    (hdist.mono (Icc_subset_Icc (huz.trans hr.1) le_rfl))
  have near := morseNearCase (hδ.1.trans_lt hη) hf
    (show MorseFrame η u l z r v f p H m from
      ⟨hl, hr, hH, hp, hleft, hright, hcross, hprod⟩) hx hy
  rcases le_total (Metric.infDist (f y) H) (Metric.infDist (f x) H) with hyx | hxy
  · rcases le_total (Metric.infDist (f x) H) (55 * η + 4 * C) with hx' | hd
    · exact Or.inl (near hx' (hyx.trans hx'))
    obtain ⟨t, ht, hshort, hdrop⟩ := orientedGain hδ hX hη hH hf hcont hp hl.1
      (hl.2.trans (hr.1.trans hy.1)) hy.2 hleft (fun s hs => hcross s y hs hy)
      hd (fun _ hi => hxmin hi) hyx
    exact Or.inr ⟨t, y, ⟨ht.1, ht.2.trans hl.2⟩, ⟨hr.1.trans hy.1, hy.2⟩,
      hshort, hprod t y ht hy, hdrop⟩
  · rcases le_total (Metric.infDist (f y) H) (55 * η + 4 * C) with hy' | hd
    · exact Or.inl (near (hxy.trans hy') hy')
    have flip : ∀ {a b i : ℝ}, i ∈ Icc (-b) (-a) → -i ∈ Icc a b :=
      fun hi => ⟨by simpa using neg_le_neg hi.2, by simpa using neg_le_neg hi.1⟩
    have hc : ContinuousOn (fun i => f (-i)) (Icc (-v) (-u)) :=
      hcont.comp continuous_neg.continuousOn (fun _ hi => flip hi)
    obtain ⟨t, ht, hshort, hdrop⟩ := orientedGain (p := fun i => p (-i))
      hδ hX hη hH (reflectQuasi hf) hc (fun _ hi => hp _ (flip hi)) (neg_le_neg hr.2)
      (neg_le_neg (hx.2.trans (hl.2.trans hr.1))) (neg_le_neg hx.1)
      (by simpa using hright)
      (fun i hi => by simpa [dist_comm] using hcross x (-i) hx (flip hi))
      hd (fun _ hi => hymin (flip hi)) (by simpa using hxy)
    rw [neg_sub_neg, show -x - t = -t - x by ring] at hshort hdrop
    have ht' := flip ht
    exact Or.inr ⟨x, -t, ⟨hx.1, hx.2.trans hl.2⟩, ⟨hr.1.trans ht'.1, ht'.2⟩,
      hshort, hprod x (-t) hx ht', hdrop⟩

end GrassmannianYangyang.Hyperbolic.Provider
