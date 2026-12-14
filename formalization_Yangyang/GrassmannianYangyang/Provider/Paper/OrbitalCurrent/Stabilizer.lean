module

public import GrassmannianYangyang.Provider.Paper.OrbitalCurrent.PeriodicLift
import Mathlib.Analysis.SpecialFunctions.Artanh

/-!
# Ideal and actual-line stabilizers for `GE-S4-orbit`

Identifies the ideal endpoints of a lifted closed geodesic with the fixed points of its primitive
deck root, proves cyclicity of the ideal axis stabilizer, and computes the actual-line stabilizer
subgroup and least oriented period `L`.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider.OrbitalCurrent

universe u v

open GrassmannianYangyang.Provider.OrientationCoverAxisCounting

/-! ### Auxiliary-axis translation -/

section AxisTranslation

private lemma tanh_mul_circle_mem_disk (u : UnitCircle) (t : ℝ) :
    ((Real.tanh (t / 2) : ℝ) : ℂ) * u.val ∈ Disk := by
  simp only [Disk, Metric.mem_ball, dist_zero_right, norm_mul, Complex.norm_real,
    norm_eq_one_of_mem_circle u, mul_one, Real.norm_eq_abs]
  exact abs_lt.mpr ⟨by linarith [Real.neg_one_lt_tanh (t / 2)], Real.tanh_lt_one (t / 2)⟩

private lemma continuous_tanh_real : Continuous Real.tanh := by
  have heq : Real.tanh = fun x ↦ Real.sinh x / Real.cosh x := funext Real.tanh_eq_sinh_div_cosh
  rw [heq]
  exact Real.continuous_sinh.div Real.continuous_cosh fun x ↦ (Real.cosh_pos x).ne'

private lemma ray_limit_conj {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : Γ →* (UnitCircle ≃ₜ UnitCircle))
    (act : Γ →* Equiv.Perm Disk)
    (hact_deck : ∀ (δ : Γ) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val)
    (hdeck_bdy : ∀ (δ : Γ) (w : UnitCircle),
      (deck δ ⟨w.val, Metric.sphere_subset_closedBall w.property⟩).val = (boundary δ w).val)
    {c : Disk} {w₀ : UnitCircle} {δ : Γ} {r : Ici (0 : ℝ) → Disk}
    (hr : Tendsto (fun t : Ici (0 : ℝ) ↦ (r t).val) atTop (𝓝 w₀.val)) :
    Tendsto (fun t : Ici (0 : ℝ) ↦ mobMove c (act δ (r t)).val) atTop
      (𝓝 (mobMove c (boundary δ w₀).val)) := by
  have hcl : Tendsto (fun t : Ici (0 : ℝ) ↦
      (⟨(r t).val, Metric.ball_subset_closedBall (r t).property⟩ : ClosedDisk))
      atTop (𝓝 ⟨w₀.val, Metric.sphere_subset_closedBall w₀.property⟩) :=
    tendsto_subtype_rng.mpr hr
  have hdk : Tendsto (fun t : Ici (0 : ℝ) ↦ (act δ (r t)).val) atTop
      (𝓝 (boundary δ w₀).val) := by
    have h1 := ((deck δ).continuous.tendsto _).comp hcl
    have h2 := continuous_subtypeVal.continuousAt.tendsto.comp h1
    simpa only [Function.comp_def, hact_deck, hdeck_bdy] using h2
  have hcont : ContinuousAt (mobMove c) (boundary δ w₀).val :=
    (continuousAt_id.sub continuousAt_const).div
      (continuousAt_const.sub (continuousAt_const.mul continuousAt_id))
      (one_sub_star_mul_ne_zero c (norm_eq_one_of_mem_circle _).le)
  exact hcont.tendsto.comp hdk

private lemma conj_ray_formulas {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : Γ →* (UnitCircle ≃ₜ UnitCircle))
    (act : Γ →* Equiv.Perm Disk)
    (hact_deck : ∀ (δ : Γ) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val)
    (hdeck_bdy : ∀ (δ : Γ) (w : UnitCircle),
      (deck δ ⟨w.val, Metric.sphere_subset_closedBall w.property⟩).val = (boundary δ w).val)
    (hact_dist : ∀ (δ : Γ) (z w : Disk), diskDist (act δ z) (act δ w) = diskDist z w)
    (line : C(Disk × UnitCircle × ℝ, Disk))
    (hline_val : ∀ (a : Disk) (u : UnitCircle) (t : ℝ),
      (line (a, u, t)).val = mobBack a ((Real.tanh (t / 2) : ℂ) * u.val))
    (hline_dist : ∀ (a : Disk) (u : UnitCircle) (s t : ℝ),
      diskDist (line (a, u, s)) (line (a, u, t)) = |t - s|)
    (hline_bot : ∀ (a : Disk) (u : UnitCircle),
      Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atBot (𝓝 (mobBack a (-u.val))))
    (hline_top : ∀ (a : Disk) (u : UnitCircle),
      Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atTop (𝓝 (mobBack a u.val)))
    (hray_uniq : ∀ (a : Disk) (r : C(Ici (0 : ℝ), Disk)), r ⟨0, le_rfl⟩ = a →
      (∀ s t : Ici (0 : ℝ), diskDist (r s) (r t) = |t.val - s.val|) →
      ∀ w : UnitCircle, Tendsto (fun t : Ici (0 : ℝ) ↦ (r t).val) atTop (𝓝 w.val) →
        ∀ t : Ici (0 : ℝ),
          (r t).val = mobBack a ((Real.tanh (t.val / 2) : ℂ) * mobMove a w.val))
    {a₀ b₀ : UnitCircle} {c : Disk} {u : UnitCircle}
    (hc_b : mobMove c b₀.val = u.val) (hc_a : mobMove c a₀.val = -u.val) (δ : Γ) :
    let F : Disk → Disk := fun w ↦
      ⟨mobMove c (act δ ⟨mobBack c w.val, mobBack_mem_disk c w⟩).val, mobMove_mem_disk c _⟩
    let q : Disk := F ⟨0, by simp⟩
    (∀ t : Ici (0 : ℝ),
      (F ⟨(Real.tanh (t.val / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u t.val⟩).val =
        mobBack q ((Real.tanh (t.val / 2) : ℂ) * mobMove q (mobMove c (boundary δ b₀).val))) ∧
    (∀ t : Ici (0 : ℝ),
      (F ⟨(Real.tanh (-t.val / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u (-t.val)⟩).val =
        mobBack q ((Real.tanh (t.val / 2) : ℂ) * mobMove q (mobMove c (boundary δ a₀).val))) ∧
    diskDist (F ⟨(Real.tanh (1 / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u 1⟩)
      (F ⟨(Real.tanh (-1 / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u (-1)⟩) = 2 := by
  intro F q
  have hF_dist : ∀ z w : Disk, diskDist (F z) (F w) = diskDist z w := fun z w ↦ by
    dsimp only [F]; rw [diskDist_mobMove, hact_dist, diskDist_mobBack]
  have hF_cont : Continuous F := by
    have hmb : Continuous (fun w : Disk ↦
        (⟨mobBack c w.val, Metric.ball_subset_closedBall (mobBack_mem_disk c w)⟩ : ClosedDisk)) :=
      Continuous.subtype_mk ((continuous_subtypeVal.add continuous_const).div
        (continuous_const.add (continuous_const.mul continuous_subtypeVal))
        fun w ↦ one_add_star_mul_ne_zero c (norm_lt_one_of_mem_disk w).le) _
    have hact_c : Continuous (fun w : Disk ↦ (act δ ⟨mobBack c w.val, mobBack_mem_disk c w⟩).val) :=
      (continuous_subtypeVal.comp ((deck δ).continuous.comp hmb)).congr
        fun w ↦ hact_deck δ ⟨mobBack c w.val, mobBack_mem_disk c w⟩
    exact Continuous.subtype_mk ((hact_c.sub continuous_const).div
      (continuous_const.sub (continuous_const.mul hact_c))
      fun w ↦ one_sub_star_mul_ne_zero c (norm_lt_one_of_mem_disk _).le) _
  have hsub_atTop : Tendsto (Subtype.val : Ici (0 : ℝ) → ℝ) atTop atTop :=
    tendsto_atTop.mpr fun M ↦ eventually_atTop.mpr
      ⟨⟨max M 0, le_max_right _ _⟩, fun x hx ↦ (le_max_left M 0).trans hx⟩
  have hray_eq (t : ℝ) :
      (⟨mobBack c ((Real.tanh (t / 2) : ℂ) * u.val),
        mobBack_mem_disk c ⟨_, tanh_mul_circle_mem_disk u t⟩⟩ : Disk) =
      line (c, u, t) := Subtype.ext (hline_val c u t).symm
  refine ⟨?_, ?_, ?_⟩
  · let r : C(Ici (0 : ℝ), Disk) :=
      ⟨fun t ↦ F ⟨(Real.tanh (t.val / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u t.val⟩,
        hF_cont.comp (Continuous.subtype_mk ((Complex.continuous_ofReal.comp
          (continuous_tanh_real.comp (continuous_subtypeVal.div_const 2))).mul continuous_const) _)⟩
    have hr0 : r ⟨0, le_rfl⟩ = q := by
      change F ⟨(Real.tanh (0 / 2) : ℂ) * u.val, _⟩ = F ⟨0, _⟩; congr 1; apply Subtype.ext; simp
    have hrd : ∀ s t : Ici (0 : ℝ), diskDist (r s) (r t) = |t.val - s.val| := fun s t ↦ by
      change diskDist (F _) (F _) = _
      rw [hF_dist, ← diskDist_mobBack c, hray_eq s.val, hray_eq t.val, hline_dist]
    have hlim : Tendsto (fun t : Ici (0 : ℝ) ↦ (r t).val) atTop
        (𝓝 (mobMove c (boundary δ b₀).val)) := by
      have htop := hline_top c u
      rw [← hc_b, mobBack_mobMove c (norm_eq_one_of_mem_circle b₀).le] at htop
      simpa only [r, ContinuousMap.coe_mk, F, hray_eq] using
        ray_limit_conj deck boundary act hact_deck hdeck_bdy (htop.comp hsub_atTop)
    exact hray_uniq q r hr0 hrd ⟨_, mobMove_mem_circle c _⟩ hlim
  · let r : C(Ici (0 : ℝ), Disk) :=
      ⟨fun t ↦ F ⟨(Real.tanh (-t.val / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u (-t.val)⟩,
        hF_cont.comp (Continuous.subtype_mk ((Complex.continuous_ofReal.comp
          (continuous_tanh_real.comp (continuous_subtypeVal.neg.div_const 2))).mul
            continuous_const) _)⟩
    have hr0 : r ⟨0, le_rfl⟩ = q := by
      change F ⟨(Real.tanh (-0 / 2) : ℂ) * u.val, _⟩ = F ⟨0, _⟩; congr 1; apply Subtype.ext; simp
    have hrd : ∀ s t : Ici (0 : ℝ), diskDist (r s) (r t) = |t.val - s.val| := fun s t ↦ by
      change diskDist (F _) (F _) = _
      rw [hF_dist, ← diskDist_mobBack c, hray_eq (-s.val), hray_eq (-t.val), hline_dist,
        show -t.val - -s.val = -(t.val - s.val) by ring, abs_neg]
    have hlim : Tendsto (fun t : Ici (0 : ℝ) ↦ (r t).val) atTop
        (𝓝 (mobMove c (boundary δ a₀).val)) := by
      have hbot := hline_bot c u
      rw [← hc_a, mobBack_mobMove c (norm_eq_one_of_mem_circle a₀).le] at hbot
      simpa only [r, ContinuousMap.coe_mk, F, hray_eq, Function.comp_def] using
        ray_limit_conj deck boundary act hact_deck hdeck_bdy
          (hbot.comp (tendsto_neg_atTop_atBot.comp hsub_atTop))
    exact hray_uniq q r hr0 hrd ⟨_, mobMove_mem_circle c _⟩ hlim
  · rw [hF_dist, ← diskDist_mobBack c, hray_eq 1, hray_eq (-1), hline_dist]; norm_num

private lemma stab_diameter_params {q z₁ z₂ : Disk} {u ePos eNeg : UnitCircle}
    (hz₁ : z₁.val = mobBack q ((Real.tanh (1 / 2) : ℂ) * mobMove q ePos.val))
    (hz₂ : z₂.val = mobBack q ((Real.tanh (1 / 2) : ℂ) * mobMove q eNeg.val))
    (hdist : diskDist z₁ z₂ = 2)
    (hswap : (ePos.val = u.val ∧ eNeg.val = -u.val) ∨ (ePos.val = -u.val ∧ eNeg.val = u.val)) :
    ∃ τ : ℝ, q = ⟨((Real.tanh (τ / 2) : ℝ) : ℂ) * u.val, tanh_mul_circle_mem_disk u τ⟩ ∧
      mobMove q u.val = u.val ∧ mobMove q (-u.val) = -u.val := by
  let w₁ : UnitCircle := ⟨mobMove q ePos.val, mobMove_mem_circle q ePos⟩
  let w₂ : UnitCircle := ⟨mobMove q eNeg.val, mobMove_mem_circle q eNeg⟩
  have hw_opp : w₂.val = -w₁.val := by
    apply eq_neg_of_diskDist_tanh_eq_two (tanh_mul_circle_mem_disk w₁ 1)
      (tanh_mul_circle_mem_disk w₂ 1)
    rw [← diskDist_mobBack q]
    have hp1' : (⟨mobBack q _, mobBack_mem_disk q ⟨_, tanh_mul_circle_mem_disk w₁ 1⟩⟩ : Disk) =
        z₁ := Subtype.ext hz₁.symm
    have hn1' : (⟨mobBack q _, mobBack_mem_disk q ⟨_, tanh_mul_circle_mem_disk w₂ 1⟩⟩ : Disk) =
        z₂ := Subtype.ext hz₂.symm
    rw [hp1', hn1']; exact hdist
  have hmove_neg : mobMove q (-u.val) = -mobMove q u.val := by
    rcases hswap with ⟨hP, hN⟩ | ⟨hP, hN⟩
    · simpa [w₁, w₂, hP, hN] using hw_opp
    · exact neg_eq_iff_eq_neg.mp (by simpa [w₁, w₂, hP, hN] using hw_opp :
        mobMove q u.val = -mobMove q (-u.val)).symm
  obtain ⟨s, hs_mem, hq_su, hq_u, hq_nu⟩ := eq_real_mul_of_mobMove_neg_eq_neg q u hmove_neg
  refine ⟨2 * Real.artanh s, Subtype.ext ?_, hq_u, hq_nu⟩
  have hτ : Real.tanh (2 * Real.artanh s / 2) = s := by
    rw [mul_div_cancel_left₀ _ two_ne_zero]; exact Real.tanh_artanh hs_mem
  change q.val = ((Real.tanh (2 * Real.artanh s / 2) : ℝ) : ℂ) * u.val
  rw [hτ, hq_su]

private lemma stab_acts_by_translation {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : Γ →* (UnitCircle ≃ₜ UnitCircle))
    (act : Γ →* Equiv.Perm Disk)
    (hact_deck : ∀ (δ : Γ) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val)
    (hdeck_bdy : ∀ (δ : Γ) (w : UnitCircle),
      (deck δ ⟨w.val, Metric.sphere_subset_closedBall w.property⟩).val = (boundary δ w).val)
    (hact_dist : ∀ (δ : Γ) (z w : Disk), diskDist (act δ z) (act δ w) = diskDist z w)
    (hfree : ∀ (δ : Γ) (z : Disk), act δ z = z → δ = 1)
    (line : C(Disk × UnitCircle × ℝ, Disk))
    (hline_val : ∀ (a : Disk) (u : UnitCircle) (t : ℝ),
      (line (a, u, t)).val = mobBack a ((Real.tanh (t / 2) : ℂ) * u.val))
    (hline_dist : ∀ (a : Disk) (u : UnitCircle) (s t : ℝ),
      diskDist (line (a, u, s)) (line (a, u, t)) = |t - s|)
    (hline_bot : ∀ (a : Disk) (u : UnitCircle),
      Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atBot (𝓝 (mobBack a (-u.val))))
    (hline_top : ∀ (a : Disk) (u : UnitCircle),
      Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atTop (𝓝 (mobBack a u.val)))
    (hray_uniq : ∀ (a : Disk) (r : C(Ici (0 : ℝ), Disk)), r ⟨0, le_rfl⟩ = a →
      (∀ s t : Ici (0 : ℝ), diskDist (r s) (r t) = |t.val - s.val|) →
      ∀ w : UnitCircle, Tendsto (fun t : Ici (0 : ℝ) ↦ (r t).val) atTop (𝓝 w.val) →
        ∀ t : Ici (0 : ℝ),
          (r t).val = mobBack a ((Real.tanh (t.val / 2) : ℂ) * mobMove a w.val))
    {a₀ b₀ : UnitCircle} (hab : a₀ ≠ b₀) {c : Disk} {u : UnitCircle}
    (hc_b : mobMove c b₀.val = u.val) (hc_a : mobMove c a₀.val = -u.val)
    {δ : Γ}
    (hstab : (boundary δ a₀ = a₀ ∧ boundary δ b₀ = b₀) ∨
      (boundary δ a₀ = b₀ ∧ boundary δ b₀ = a₀)) :
    (boundary δ a₀ = a₀ ∧ boundary δ b₀ = b₀) ∧
      ∃ τ : ℝ, ∀ t : ℝ, act δ (line (c, u, t)) = line (c, u, t + τ) := by
  obtain ⟨hpos_r, hneg_r, hdist_one⟩ := conj_ray_formulas deck boundary act hact_deck hdeck_bdy
    hact_dist line hline_val hline_dist hline_bot hline_top hray_uniq hc_b hc_a δ
  let F : Disk → Disk := fun w ↦
    ⟨mobMove c (act δ ⟨mobBack c w.val, mobBack_mem_disk c w⟩).val, mobMove_mem_disk c _⟩
  let q : Disk := F ⟨0, by simp⟩
  have hray_eq (t : ℝ) :
      (⟨mobBack c ((Real.tanh (t / 2) : ℂ) * u.val),
        mobBack_mem_disk c ⟨_, tanh_mul_circle_mem_disk u t⟩⟩ : Disk) =
      line (c, u, t) := Subtype.ext (hline_val c u t).symm
  have hact_of (t s : ℝ)
      (hF : (F ⟨(Real.tanh (t / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u t⟩).val =
        (Real.tanh (s / 2) : ℂ) * u.val) : act δ (line (c, u, t)) = line (c, u, s) := by
    apply Subtype.ext; rw [hline_val c u s, ← hF]; dsimp only [F]
    rw [hray_eq t, mobBack_mobMove c (norm_lt_one_of_mem_disk (act δ (line (c, u, t)))).le]
  have hneg_tanh (t : ℝ) :
      (Real.tanh ((-t) / 2) : ℂ) * (-u.val) = (Real.tanh (t / 2) : ℂ) * u.val := by
    rw [neg_div, Real.tanh_neg]; push_cast; ring
  obtain ⟨τ, hq_eq, hq_u, hq_nu⟩ := stab_diameter_params (q := q)
    (ePos := ⟨mobMove c (boundary δ b₀).val, mobMove_mem_circle c _⟩)
    (eNeg := ⟨mobMove c (boundary δ a₀).val, mobMove_mem_circle c _⟩)
    (hpos_r ⟨1, by norm_num⟩) (hneg_r ⟨1, by norm_num⟩) hdist_one
    (by rcases hstab with ⟨hfa, hfb⟩ | ⟨hfa, hfb⟩
        · exact Or.inl ⟨by change mobMove c (boundary δ b₀).val = u.val; rw [hfb, hc_b],
            by change mobMove c (boundary δ a₀).val = -u.val; rw [hfa, hc_a]⟩
        · exact Or.inr ⟨by change mobMove c (boundary δ b₀).val = -u.val; rw [hfb, hc_a],
            by change mobMove c (boundary δ a₀).val = u.val; rw [hfa, hc_b]⟩)
  rcases hstab with ⟨hfa, hfb⟩ | ⟨hfa, hfb⟩
  · refine ⟨⟨hfa, hfb⟩, τ, fun t ↦ hact_of t (t + τ) ?_⟩
    by_cases ht : 0 ≤ t
    · have hp : (F ⟨(Real.tanh (t / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u t⟩).val =
          mobBack q ((Real.tanh (t / 2) : ℂ) * mobMove q (mobMove c (boundary δ b₀).val)) :=
        hpos_r ⟨t, ht⟩
      rw [hfb, hc_b, hq_u, hq_eq] at hp; exact hp.trans (mobBack_tanh_mul_unit u t τ)
    · have hn :
          (F ⟨(Real.tanh (-(-t) / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u (-(-t))⟩).val =
          mobBack q ((Real.tanh ((-t) / 2) : ℂ) * mobMove q (mobMove c (boundary δ a₀).val)) :=
        hneg_r ⟨-t, show 0 ≤ -t by linarith⟩
      rw [hfa, hc_a, hq_nu, hq_eq, hneg_tanh] at hn
      simpa only [neg_neg] using hn.trans (mobBack_tanh_mul_unit u t τ)
  · exfalso
    let t₀ : ℝ := τ / 2
    have hnt : (-t₀ + τ) / 2 = t₀ / 2 := by dsimp only [t₀]; ring
    have hfix : act δ (line (c, u, t₀)) = line (c, u, t₀) := hact_of t₀ t₀ <| by
      by_cases ht : 0 ≤ t₀
      · have hp : (F ⟨(Real.tanh (t₀ / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u t₀⟩).val =
            mobBack q ((Real.tanh (t₀ / 2) : ℂ) * mobMove q (mobMove c (boundary δ b₀).val)) :=
          hpos_r ⟨t₀, ht⟩
        rw [hfb, hc_a, hq_nu, hq_eq, show (Real.tanh (t₀ / 2) : ℂ) * (-u.val) =
          (Real.tanh ((-t₀) / 2) : ℂ) * u.val from by simpa using hneg_tanh (-t₀)] at hp
        simpa only [hnt] using hp.trans (mobBack_tanh_mul_unit u (-t₀) τ)
      · have hn :
            (F ⟨(Real.tanh (-(-t₀) / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u (-(-t₀))⟩).val =
            mobBack q ((Real.tanh ((-t₀) / 2) : ℂ) * mobMove q (mobMove c (boundary δ a₀).val)) :=
          hneg_r ⟨-t₀, show 0 ≤ -t₀ by linarith⟩
        rw [hfa, hc_b, hq_u, hq_eq] at hn
        simpa only [neg_neg, hnt] using hn.trans (mobBack_tanh_mul_unit u (-t₀) τ)
    have hδ1 : δ = 1 := hfree δ (line (c, u, t₀)) hfix
    rw [hδ1, map_one, Homeomorph.one_apply] at hfa; exact hab hfa

/-- Iterated translation formula for integer powers of a deck element shifting a curve `l`. -/
lemma zpow_translation {Γ : Type*} [Group Γ] (act : Γ →* Equiv.Perm Disk)
    (l : ℝ → Disk) {δ : Γ} {τ : ℝ} (hδ : ∀ t : ℝ, act δ (l t) = l (t + τ)) (k : ℤ) (t : ℝ) :
    act (δ ^ k) (l t) = l (t + (k : ℝ) * τ) := by
  have hnat (n : ℕ) : ∀ s, act (δ ^ n) (l s) = l (s + (n : ℝ) * τ) := by
    induction n with
    | zero => intro s; simp
    | succ n ih =>
      intro s; rw [pow_succ, map_mul, Equiv.Perm.mul_apply, hδ, ih, Nat.cast_succ]
      congr 1; ring
  rcases Int.eq_nat_or_neg k with ⟨n, rfl | rfl⟩
  · simpa using hnat n t
  · rw [Int.cast_neg, Int.cast_natCast]
    have h1 := hnat n (t + -(n : ℝ) * τ)
    have heq : t + -(n : ℝ) * τ + (n : ℝ) * τ = t := by ring
    rw [heq] at h1
    calc act (δ ^ (-(n : ℤ))) (l t)
        = act (δ ^ (-(n : ℤ))) (act (δ ^ n) (l (t + -(n : ℝ) * τ))) := by rw [h1]
      _ = l (t + -(n : ℝ) * τ) := by
            rw [← Equiv.Perm.mul_apply, ← map_mul, zpow_neg, zpow_natCast, inv_mul_cancel,
              map_one, Equiv.Perm.one_apply]

private lemma discrete_translation_subgroup_cyclic {Γ : Type*} [Group Γ]
    (act : Γ →* Equiv.Perm Disk)
    (hfree : ∀ (δ : Γ) (z : Disk), act δ z = z → δ = 1)
    (hproper : ∀ K : Set Disk, IsCompact K → {δ : Γ | ∃ z ∈ K, act δ z ∈ K}.Finite)
    (l : C(ℝ, Disk)) (hl_inj : Function.Injective l)
    (Stab : Subgroup Γ)
    (htrans : ∀ δ ∈ Stab, ∃ τ : ℝ, ∀ t : ℝ, act δ (l t) = l (t + τ))
    {b : Γ} (hb_mem : b ∈ Stab) (hb_ne : b ≠ 1)
    (hb_prim : ∀ (r : Γ) (n : ℕ), r ^ n = b → n = 1) :
    ∀ δ : Γ, δ ∈ Stab ↔ ∃ k : ℤ, b ^ k = δ := by
  classical
  let shiftOf (δ : Γ) : ℝ := if h : δ ∈ Stab then (htrans δ h).choose else 0
  have hshift_spec : ∀ δ ∈ Stab, ∀ t, act δ (l t) = l (t + shiftOf δ) := fun δ hδ ↦ by
    simp only [shiftOf, hδ, ↓reduceDIte]; exact (htrans δ hδ).choose_spec
  have hshift_uniq : ∀ δ ∈ Stab, ∀ τ : ℝ, (∀ t, act δ (l t) = l (t + τ)) → shiftOf δ = τ :=
    fun δ hδ τ hτ ↦ by
      have := hl_inj ((hshift_spec δ hδ 0).symm.trans (hτ 0)); linarith
  have hτ_b_ne : shiftOf b ≠ 0 := by
    intro h0; exact hb_ne (hfree b (l 0) (by simpa [h0] using hshift_spec b hb_mem 0))
  obtain ⟨δ₀, hδ₀_st, hτ₀_pos⟩ : ∃ δ₀ ∈ Stab, 0 < shiftOf δ₀ := by
    rcases lt_or_gt_of_ne hτ_b_ne with hlt | hgt
    · refine ⟨b⁻¹, Stab.inv_mem hb_mem, ?_⟩
      have h1 := zpow_translation act l (hshift_spec b hb_mem) (-1)
      have h2 := hshift_uniq b⁻¹ (Stab.inv_mem hb_mem) (-shiftOf b) (fun t ↦ by simpa using h1 t)
      linarith
    · exact ⟨b, hb_mem, hgt⟩
  let S_fin : Set Γ := {δ ∈ Stab | 0 < shiftOf δ ∧ shiftOf δ ≤ shiftOf δ₀}
  have hS_fin : S_fin.Finite := by
    let K : Set Disk := l '' Icc 0 (shiftOf δ₀)
    refine (hproper K (isCompact_Icc.image l.continuous)).subset fun δ hδ ↦ ?_
    refine ⟨l 0, ⟨0, ⟨le_rfl, hτ₀_pos.le⟩, rfl⟩, ?_⟩
    rw [hshift_spec δ hδ.1 0, zero_add]; exact ⟨shiftOf δ, ⟨hδ.2.1.le, hδ.2.2⟩, rfl⟩
  obtain ⟨gen, hgen_fin, hgen_min'⟩ :=
    hS_fin.toFinset.exists_min_image shiftOf
      ⟨δ₀, hS_fin.mem_toFinset.mpr ⟨hδ₀_st, hτ₀_pos, le_rfl⟩⟩
  have hgen_mem : gen ∈ S_fin := hS_fin.mem_toFinset.mp hgen_fin
  have hgen_min : ∀ δ ∈ S_fin, shiftOf gen ≤ shiftOf δ := fun δ hδ ↦
    hgen_min' δ (hS_fin.mem_toFinset.mpr hδ)
  have hgen_all : ∀ δ ∈ Stab, ∃ k : ℤ, gen ^ k = δ := by
    intro δ hδ
    let k : ℤ := ⌊shiftOf δ / shiftOf gen⌋
    let rem : Γ := δ * (gen ^ k)⁻¹
    have hrem_st : rem ∈ Stab := Stab.mul_mem hδ (Stab.inv_mem (Stab.zpow_mem hgen_mem.1 k))
    let r_val : ℝ := shiftOf δ - (k : ℝ) * shiftOf gen
    have hrem_eq : ∀ t, act rem (l t) = l (t + r_val) := fun t ↦ by
      dsimp only [rem]
      rw [← zpow_neg, map_mul, Equiv.Perm.mul_apply,
        zpow_translation act l (hshift_spec gen hgen_mem.1) (-k), hshift_spec δ hδ]
      congr 1; dsimp only [r_val]; push_cast; ring
    have hr0 : 0 ≤ r_val := by
      have := (le_div_iff₀ hgen_mem.2.1).mp (Int.floor_le (shiftOf δ / shiftOf gen))
      dsimp only [r_val, k]; linarith
    have hr_lt : r_val < shiftOf gen := by
      have := (div_lt_iff₀ hgen_mem.2.1).mp (Int.lt_floor_add_one (shiftOf δ / shiftOf gen))
      dsimp only [r_val, k]; linarith
    have hr_zero : r_val = 0 := by
      by_contra hne
      have hsh_rem := hshift_uniq rem hrem_st r_val hrem_eq
      have hrem_in : rem ∈ S_fin :=
        ⟨hrem_st, hsh_rem ▸ lt_of_le_of_ne hr0 (Ne.symm hne),
          hsh_rem ▸ hr_lt.le.trans hgen_mem.2.2⟩
      linarith [hgen_min rem hrem_in]
    have hrem_one : rem = 1 := hfree rem (l 0) (by rw [hrem_eq 0, hr_zero, add_zero])
    exact ⟨k, (mul_inv_eq_one.mp hrem_one).symm⟩
  obtain ⟨kb, hkb⟩ := hgen_all b hb_mem
  have hb_gen : b = gen ∨ b = gen⁻¹ := by
    rcases Int.eq_nat_or_neg kb with ⟨n, rfl | rfl⟩
    · have hn := hb_prim gen n (by simpa using hkb)
      exact Or.inl (by rw [← hkb, hn]; simp)
    · have hn := hb_prim gen⁻¹ n (by rw [inv_pow, ← zpow_natCast, ← zpow_neg]; exact hkb)
      exact Or.inr (by rw [← hkb, hn]; simp)
  intro δ; constructor
  · intro hδ
    obtain ⟨k, hk⟩ := hgen_all δ hδ
    rcases hb_gen with rfl | rfl
    · exact ⟨k, hk⟩
    · exact ⟨-k, by rw [inv_zpow, zpow_neg, inv_inv, hk]⟩
  · rintro ⟨k, rfl⟩; exact Stab.zpow_mem hb_mem k

private lemma cyclic_ideal_stabilizer {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : Γ →* (UnitCircle ≃ₜ UnitCircle))
    (act : Γ →* Equiv.Perm Disk)
    (hact_deck : ∀ (δ : Γ) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val)
    (hdeck_bdy : ∀ (δ : Γ) (w : UnitCircle),
      (deck δ ⟨w.val, Metric.sphere_subset_closedBall w.property⟩).val = (boundary δ w).val)
    (hact_dist : ∀ (δ : Γ) (z w : Disk), diskDist (act δ z) (act δ w) = diskDist z w)
    (hfree : ∀ (δ : Γ) (z : Disk), act δ z = z → δ = 1)
    (hproper : ∀ K : Set Disk, IsCompact K → {δ : Γ | ∃ z ∈ K, act δ z ∈ K}.Finite)
    {a₀ b₀ : UnitCircle} (hab : a₀ ≠ b₀)
    {b : Γ} (hb_ne : b ≠ 1) (hb_prim : ∀ (r : Γ) (n : ℕ), r ^ n = b → n = 1)
    (hba : boundary b a₀ = a₀) (hbb : boundary b b₀ = b₀) :
    (∀ δ : Γ, mkE (boundary δ a₀) (boundary δ b₀) (fun h ↦ hab ((boundary δ).injective h)) =
      mkE a₀ b₀ hab ↔ ∃ k : ℤ, b ^ k = δ) ∧
    ∃ (c : Disk) (u : UnitCircle) (line : C(Disk × UnitCircle × ℝ, Disk)) (τ_b : ℝ),
      τ_b ≠ 0 ∧
      (∀ (a : Disk) (v : UnitCircle),
        Tendsto (fun t : ℝ ↦ (line (a, v, t)).val) atBot (𝓝 (mobBack a (-v.val)))) ∧
      (∀ (a : Disk) (v : UnitCircle),
        Tendsto (fun t : ℝ ↦ (line (a, v, t)).val) atTop (𝓝 (mobBack a v.val))) ∧
      mobMove c b₀.val = u.val ∧ mobMove c a₀.val = -u.val ∧
      ∀ k : ℤ, act (b ^ k) (line (c, u, 0)) = line (c, u, (k : ℝ) * τ_b) := by
  obtain ⟨_, _, line, hline_val, hline_props, _, hray_props⟩ := GrassmannianYangyang.diskGeometry
  obtain ⟨c, u, hc_b, hc_a⟩ := exists_center_antipodal hab
  let Stab : Subgroup Γ :=
    { carrier := {δ | mkE (boundary δ a₀) (boundary δ b₀)
        (fun h ↦ hab ((boundary δ).injective h)) = mkE a₀ b₀ hab}
      one_mem' := (mkE_eq_iff _ hab).mpr (Or.inl ⟨by simp, by simp⟩)
      mul_mem' := fun {δ₁ δ₂} h₁ h₂ ↦ by
        rcases (mkE_eq_iff _ hab).mp h₁ with ⟨ha₁, hb₁⟩ | ⟨ha₁, hb₁⟩ <;>
        rcases (mkE_eq_iff _ hab).mp h₂ with ⟨ha₂, hb₂⟩ | ⟨ha₂, hb₂⟩
        · exact (mkE_eq_iff _ hab).mpr (Or.inl ⟨by simp [ha₂, ha₁], by simp [hb₂, hb₁]⟩)
        · exact (mkE_eq_iff _ hab).mpr (Or.inr ⟨by simp [ha₂, hb₁], by simp [hb₂, ha₁]⟩)
        · exact (mkE_eq_iff _ hab).mpr (Or.inr ⟨by simp [ha₂, ha₁], by simp [hb₂, hb₁]⟩)
        · exact (mkE_eq_iff _ hab).mpr (Or.inl ⟨by simp [ha₂, hb₁], by simp [hb₂, ha₁]⟩)
      inv_mem' := fun {δ} hδ ↦ by
        rcases (mkE_eq_iff _ hab).mp hδ with ⟨ha, hb⟩ | ⟨ha, hb⟩
        · exact (mkE_eq_iff _ hab).mpr (Or.inl
            ⟨by simpa using congrArg (boundary δ⁻¹) ha.symm,
             by simpa using congrArg (boundary δ⁻¹) hb.symm⟩)
        · exact (mkE_eq_iff _ hab).mpr (Or.inr
            ⟨by simpa using congrArg (boundary δ⁻¹) hb.symm,
             by simpa using congrArg (boundary δ⁻¹) ha.symm⟩) }
  let l : C(ℝ, Disk) :=
    ⟨fun t ↦ line (c, u, t),
      line.continuous.comp (continuous_const.prodMk (continuous_const.prodMk continuous_id))⟩
  have hl_inj : Function.Injective l := fun s t heq ↦ by
    have h0 : |t - s| = 0 := by
      have h1 := (hline_props c u).2.1 s t
      change diskDist (l s) (l t) = |t - s| at h1
      rw [← h1, heq]; unfold diskDist; simp
    linarith [abs_eq_zero.mp h0]
  have htrans : ∀ δ ∈ Stab, ∃ τ : ℝ, ∀ t : ℝ, act δ (l t) = l (t + τ) := fun δ hδ ↦
    (stab_acts_by_translation deck boundary act hact_deck hdeck_bdy hact_dist hfree line
      hline_val (fun a v s t ↦ (hline_props a v).2.1 s t)
      (fun a v ↦ (hline_props a v).2.2.2.2.1) (fun a v ↦ (hline_props a v).2.2.2.2.2)
      (fun a r hr0 hrd w hlim ↦ (hray_props a r hr0 hrd).2 w hlim) hab hc_b hc_a
      ((mkE_eq_iff _ hab).mp hδ)).2
  have hb_mem : b ∈ Stab := (mkE_eq_iff _ hab).mpr (Or.inl ⟨hba, hbb⟩)
  obtain ⟨τ_b, hτ_b⟩ := htrans b hb_mem
  have hτ_b_ne : τ_b ≠ 0 := fun h0 ↦
    hb_ne (hfree b (l 0) (by simpa [h0] using hτ_b 0))
  exact ⟨discrete_translation_subgroup_cyclic act hfree hproper l hl_inj Stab htrans hb_mem
    hb_ne hb_prim, c, u, line, τ_b, hτ_b_ne,
    fun a v ↦ (hline_props a v).2.2.2.2.1, fun a v ↦ (hline_props a v).2.2.2.2.2, hc_b, hc_a,
    fun k ↦ by simpa [l] using zpow_translation act l hτ_b k 0⟩

/-! ### Endpoint identification and actual-line stabilizer -/

private lemma identify_lift_endpoints {Γ : Type*} [Group Γ]
    (act : Γ →* Equiv.Perm Disk)
    (hact_dist : ∀ (δ : Γ) (z w : Disk), diskDist (act δ z) (act δ w) = diskDist z w)
    {c_ax : Disk} {u_ax : UnitCircle} (line : C(Disk × UnitCircle × ℝ, Disk))
    {a₀ b₀ a_c b_c : UnitCircle} (hab₀ : a₀ ≠ b₀) (hab_c : a_c ≠ b_c)
    (hline_bot : Tendsto (fun t : ℝ ↦ (line (c_ax, u_ax, t)).val) atBot
      (𝓝 (mobBack c_ax (-u_ax.val))))
    (hline_top : Tendsto (fun t : ℝ ↦ (line (c_ax, u_ax, t)).val) atTop
      (𝓝 (mobBack c_ax u_ax.val)))
    (hc_b : mobMove c_ax b₀.val = u_ax.val) (hc_a : mobMove c_ax a₀.val = -u_ax.val)
    {δ₁ b : Γ} {m : ℕ} (hm_pos : 0 < m) (hbm : b ^ m = δ₁ ∨ b ^ m = δ₁⁻¹)
    {τ_b : ℝ} (hτ_b_ne : τ_b ≠ 0)
    (hbk : ∀ k : ℤ, act (b ^ k) (line (c_ax, u_ax, 0)) = line (c_ax, u_ax, (k : ℝ) * τ_b))
    {T : ℝ} (hT : 0 < T) (c₀ : C(ℝ, Disk))
    (hc_eqv : ∀ (k : ℤ) (t : ℝ), act (δ₁ ^ k) (c₀ t) = c₀ (t + (k : ℝ) * T))
    (ha_c : Tendsto (fun t ↦ (c₀ t).val) atBot (𝓝 a_c.val))
    (hb_c : Tendsto (fun t ↦ (c₀ t).val) atTop (𝓝 b_c.val)) :
    mkE a_c b_c hab_c = mkE a₀ b₀ hab₀ := by
  classical
  let sgn : ℤ := if b ^ m = δ₁ then (m : ℤ) else -(m : ℤ)
  have hsgn_eq : δ₁ = b ^ sgn := by
    dsimp only [sgn]; split_ifs with h1
    · rw [zpow_natCast]; exact h1.symm
    · rcases hbm with h2 | h2
      · exact absurd h2 h1
      · rw [zpow_neg, zpow_natCast, h2, inv_inv]
  have hsgn_ne : (sgn : ℝ) * τ_b ≠ 0 := by
    have hm_ne : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hm_pos.ne'
    exact mul_ne_zero (by dsimp only [sgn]; split_ifs <;> simp [hm_ne]) hτ_b_ne
  have hdist_const (k : ℤ) :
      diskDist (c₀ ((k : ℝ) * T)) (line (c_ax, u_ax, ((k * sgn : ℤ) : ℝ) * τ_b)) =
        diskDist (c₀ 0) (line (c_ax, u_ax, 0)) := by
    have h1 := hc_eqv k 0; rw [zero_add] at h1
    rw [← h1, hsgn_eq, ← zpow_mul, mul_comm sgn k, ← hbk (k * sgn), hact_dist]
  have hpos_lim (dir : ℝ) (hdir : 0 < dir) :
      Tendsto (fun n : ℕ ↦ (line (c_ax, u_ax, (n : ℝ) * dir)).val) atTop (𝓝 b₀.val) := by
    have ht := hline_top.comp (Tendsto.atTop_mul_const hdir tendsto_natCast_atTop_atTop)
    rwa [← hc_b, mobBack_mobMove c_ax (norm_eq_one_of_mem_circle b₀).le] at ht
  have hneg_lim (dir : ℝ) (hdir : dir < 0) :
      Tendsto (fun n : ℕ ↦ (line (c_ax, u_ax, (n : ℝ) * dir)).val) atTop (𝓝 a₀.val) := by
    have ht := hline_bot.comp (Tendsto.atTop_mul_const_of_neg hdir tendsto_natCast_atTop_atTop)
    rwa [← hc_a, mobBack_mobMove c_ax (norm_eq_one_of_mem_circle a₀).le] at ht
  have hc_pos : Tendsto (fun n : ℕ ↦ (c₀ ((n : ℝ) * T)).val) atTop (𝓝 b_c.val) :=
    hb_c.comp (Tendsto.atTop_mul_const hT tendsto_natCast_atTop_atTop)
  have hc_neg : Tendsto (fun n : ℕ ↦ (c₀ ((-(n : ℤ) : ℝ) * T)).val) atTop (𝓝 a_c.val) := by
    have h1 := tendsto_neg_atTop_atBot.comp (Tendsto.atTop_mul_const hT tendsto_natCast_atTop_atTop)
    exact ha_c.comp (h1.congr fun n ↦ by simp [neg_mul])
  have hdist_neg (n : ℕ) : diskDist (c₀ ((-(n : ℤ) : ℝ) * T))
      (line (c_ax, u_ax, (n : ℝ) * (-((sgn : ℝ) * τ_b)))) ≤
      diskDist (c₀ 0) (line (c_ax, u_ax, 0)) := by
    have harg : (n : ℝ) * (-((sgn : ℝ) * τ_b)) = ((-(n : ℤ) * sgn : ℤ) : ℝ) * τ_b := by
      push_cast; ring
    rw [harg]; simpa using (hdist_const (-(n : ℤ))).le
  rcases lt_or_gt_of_ne hsgn_ne with hlt | hgt
  · have hb_eq : b_c = a₀ := Subtype.ext <| tendsto_nhds_unique hc_pos <|
      tendsto_of_diskDist_bounded (fun n ↦ by simpa [mul_assoc] using (hdist_const n).le)
        (by simpa [mul_assoc] using hneg_lim ((sgn : ℝ) * τ_b) hlt)
    have ha_eq : a_c = b₀ := Subtype.ext <| tendsto_nhds_unique hc_neg <|
      tendsto_of_diskDist_bounded hdist_neg (hpos_lim (-((sgn : ℝ) * τ_b)) (by linarith))
    exact (mkE_eq_iff hab_c hab₀).mpr (Or.inr ⟨ha_eq, hb_eq⟩)
  · have hb_eq : b_c = b₀ := Subtype.ext <| tendsto_nhds_unique hc_pos <|
      tendsto_of_diskDist_bounded (fun n ↦ by simpa [mul_assoc] using (hdist_const n).le)
        (by simpa [mul_assoc] using hpos_lim ((sgn : ℝ) * τ_b) hgt)
    have ha_eq : a_c = a₀ := Subtype.ext <| tendsto_nhds_unique hc_neg <|
      tendsto_of_diskDist_bounded hdist_neg (hneg_lim (-((sgn : ℝ) * τ_b)) (by linarith))
    exact (mkE_eq_iff hab_c hab₀).mpr (Or.inl ⟨ha_eq, hb_eq⟩)

private lemma actual_stabilizer_cyclic {Γ : Type*} [Group Γ]
    (act : Γ →* Equiv.Perm Disk) (c₀ : C(ℝ, Disk)) (hc_inj : Function.Injective c₀)
    {δ₁ b : Γ} {m : ℕ} (hm_pos : 0 < m) (hbm : b ^ m = δ₁ ∨ b ^ m = δ₁⁻¹)
    {T : ℝ} (hT : 0 < T)
    (hc_eqv : ∀ (k : ℤ) (t : ℝ), act (δ₁ ^ k) (c₀ t) = c₀ (t + (k : ℝ) * T))
    (hAct_sub : ∀ δ : Γ, (∃ s : ℝ, ∀ t : ℝ, act δ (c₀ t) = c₀ (t + s)) → ∃ k : ℤ, b ^ k = δ) :
    ∃ (n q : ℕ) (L : ℝ) (g_act : Γ),
      0 < n ∧ 0 < q ∧ m = n * q ∧ 0 < L ∧ T = (q : ℝ) * L ∧
      (g_act = b ^ n ∨ g_act = (b ^ n)⁻¹) ∧
      (∀ t : ℝ, act g_act (c₀ t) = c₀ (t + L)) ∧
      (∀ δ : Γ, (∃ s : ℝ, ∀ t : ℝ, act δ (c₀ t) = c₀ (t + s)) ↔ ∃ k : ℤ, g_act ^ k = δ) ∧
      (∀ k : ℤ, (∃ s : ℝ, ∀ t : ℝ, act (b ^ k) (c₀ t) = c₀ (t + s)) ↔ (n : ℤ) ∣ k) := by
  classical
  let StabAct : Subgroup Γ :=
    { carrier := {δ | ∃ s : ℝ, ∀ t : ℝ, act δ (c₀ t) = c₀ (t + s)}
      one_mem' := ⟨0, fun t ↦ by simp⟩
      mul_mem' := fun ⟨s₁, h₁⟩ ⟨s₂, h₂⟩ ↦
        ⟨s₂ + s₁, fun t ↦ by rw [map_mul, Equiv.Perm.mul_apply, h₂, h₁, add_assoc]⟩
      inv_mem' := fun {δ} ⟨s, h₁⟩ ↦ ⟨-s, fun t ↦ by
        have := congrArg (act δ⁻¹) (h₁ (t + -s))
        simpa [← Equiv.Perm.mul_apply, ← map_mul] using this.symm⟩ }
  have hδ₁_act : δ₁ ∈ StabAct := ⟨T, fun t ↦ by simpa using hc_eqv 1 t⟩
  have hbm_act : b ^ m ∈ StabAct := by
    rcases hbm with h1 | h1
    · rwa [h1]
    · rw [h1]; exact StabAct.inv_mem hδ₁_act
  have hex_n : ∃ k : ℕ, 0 < k ∧ b ^ k ∈ StabAct := ⟨m, hm_pos, hbm_act⟩
  let n : ℕ := Nat.find hex_n
  have hn_pos : 0 < n := (Nat.find_spec hex_n).1
  have hn_act : b ^ n ∈ StabAct := (Nat.find_spec hex_n).2
  have hbk_iff : ∀ k : ℤ, b ^ k ∈ StabAct ↔ (n : ℤ) ∣ k := fun k ↦ by
    constructor
    · intro hk
      let r : ℤ := k % (n : ℤ)
      have hr0 : 0 ≤ r := Int.emod_nonneg k (Int.natCast_ne_zero.mpr hn_pos.ne')
      have hr_lt : r < (n : ℤ) := Int.emod_lt_of_pos k (Int.natCast_pos.mpr hn_pos)
      have hbr_act : b ^ r ∈ StabAct := by
        have hdiv : (n : ℤ) * (k / (n : ℤ)) + r = k := Int.mul_ediv_add_emod k (n : ℤ)
        have hr_eq : b ^ r = b ^ k * ((b ^ n) ^ (k / (n : ℤ)))⁻¹ := by
          rw [← zpow_natCast b n, ← zpow_mul, ← zpow_neg, ← zpow_add]; congr 1; linarith
        rw [hr_eq]; exact StabAct.mul_mem hk (StabAct.inv_mem (StabAct.zpow_mem hn_act _))
      have hr_zero : r = 0 := by
        by_contra hne
        have hpow : b ^ r.toNat ∈ StabAct := by rwa [← zpow_natCast, Int.toNat_of_nonneg hr0]
        exact Nat.find_min hex_n (by omega) ⟨by omega, hpow⟩
      exact Int.dvd_of_emod_eq_zero hr_zero
    · rintro ⟨j, rfl⟩
      rw [zpow_mul, zpow_natCast]; exact StabAct.zpow_mem hn_act j
  have hnm : n ∣ m := Int.natCast_dvd_natCast.mp ((hbk_iff (m : ℤ)).mp (by simpa using hbm_act))
  let q : ℕ := m / n
  have hmq : m = n * q := (Nat.mul_div_cancel' hnm).symm
  have hq_pos : 0 < q := Nat.pos_of_ne_zero fun h0 ↦ by rw [h0, mul_zero] at hmq; omega
  obtain ⟨s₀, hs₀⟩ := (Nat.find_spec hex_n).2
  have hqs₀ : (q : ℝ) * s₀ = T ∨ (q : ℝ) * s₀ = -T := by
    have hpow_m : (b ^ n) ^ q = b ^ m := by rw [← pow_mul, ← hmq]
    have hq_sh := zpow_translation act c₀ hs₀ (q : ℤ) 0
    rw [zpow_natCast, hpow_m] at hq_sh
    rcases hbm with h1 | h1
    · left; rw [h1] at hq_sh
      have h3 := hc_eqv 1 0; simp only [zpow_one, Int.cast_one, one_mul, zero_add] at h3
      simpa using hc_inj (hq_sh.symm.trans h3)
    · right; rw [h1] at hq_sh
      have h3 := hc_eqv (-1) 0
      simp only [zpow_neg, zpow_one, Int.cast_neg, Int.cast_one, neg_mul, one_mul, zero_add] at h3
      simpa using hc_inj (hq_sh.symm.trans h3)
  let L : ℝ := T / (q : ℝ)
  have hq_r : (0 : ℝ) < (q : ℝ) := Nat.cast_pos.mpr hq_pos
  have hL_pos : 0 < L := div_pos hT hq_r
  let g_act : Γ := if 0 < s₀ then b ^ n else (b ^ n)⁻¹
  have hg_sh : ∀ t : ℝ, act g_act (c₀ t) = c₀ (t + L) := by
    dsimp only [g_act]; split_ifs with hs
    · have hsL : s₀ = L := by
        rcases hqs₀ with h1 | h1
        · dsimp only [L]; rw [← h1, mul_div_cancel_left₀ _ hq_r.ne']
        · exfalso; linarith [mul_pos hq_r hs]
      intro t; rw [← hsL]; exact hs₀ t
    · have hsL : -s₀ = L := by
        rcases hqs₀ with h1 | h1
        · exfalso; nlinarith
        · dsimp only [L]; rw [show T = (q : ℝ) * (-s₀) by linarith,
            mul_div_cancel_left₀ _ hq_r.ne']
      intro t; simpa [← hsL] using zpow_translation act c₀ hs₀ (-1) t
  refine ⟨n, q, L, g_act, hn_pos, hq_pos, hmq, hL_pos, (mul_div_cancel₀ _ hq_r.ne').symm,
    by dsimp only [g_act]; split_ifs <;> simp, hg_sh,
    fun δ ↦ ⟨fun hδ ↦ ?_, fun ⟨k, hk⟩ ↦ ?_⟩, hbk_iff⟩
  · obtain ⟨j, hj⟩ := hAct_sub δ hδ
    obtain ⟨k, hk⟩ := (hbk_iff j).mp (by rwa [hj])
    have h1 : (b ^ n) ^ k = δ := by rw [← hj, hk, ← zpow_natCast b n, ← zpow_mul]
    dsimp only [g_act]; split_ifs
    · exact ⟨k, h1⟩
    · exact ⟨-k, by rw [inv_zpow, zpow_neg, inv_inv, h1]⟩
  · subst hk; dsimp only [g_act]; split_ifs
    · exact StabAct.zpow_mem hn_act k
    · rw [inv_zpow, ← zpow_neg]; exact StabAct.zpow_mem hn_act (-k)

private lemma act_shift_fixes_ends {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : Γ →* (UnitCircle ≃ₜ UnitCircle))
    (act : Γ →* Equiv.Perm Disk)
    (hact_deck : ∀ (δ : Γ) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val)
    (hdeck_bdy : ∀ (δ : Γ) (w : UnitCircle),
      (deck δ ⟨w.val, Metric.sphere_subset_closedBall w.property⟩).val = (boundary δ w).val)
    {c₀ : C(ℝ, Disk)} {a₀ b₀ a_c b_c : UnitCircle} {hab₀ : a₀ ≠ b₀} {hab_c : a_c ≠ b_c}
    (ha_c : Tendsto (fun t ↦ (c₀ t).val) atBot (𝓝 a_c.val))
    (hb_c : Tendsto (fun t ↦ (c₀ t).val) atTop (𝓝 b_c.val))
    (hmk_eq : mkE a_c b_c hab_c = mkE a₀ b₀ hab₀)
    {δ : Γ} {s : ℝ} (hδ : ∀ t : ℝ, act δ (c₀ t) = c₀ (t + s)) :
    mkE (boundary δ a₀) (boundary δ b₀) (fun heq ↦ hab₀ ((boundary δ).injective heq)) =
      mkE a₀ b₀ hab₀ := by
  have hdk_top : Tendsto (fun t : ℝ ↦ (act δ (c₀ t)).val) atTop (𝓝 (boundary δ b_c).val) := by
    have hcl : Tendsto (fun t : ℝ ↦
        (⟨(c₀ t).val, Metric.ball_subset_closedBall (c₀ t).property⟩ : ClosedDisk))
        atTop (𝓝 ⟨b_c.val, Metric.sphere_subset_closedBall b_c.property⟩) :=
      tendsto_subtype_rng.mpr hb_c
    have h1 := continuous_subtypeVal.continuousAt.tendsto.comp
      (((deck δ).continuous.tendsto _).comp hcl)
    simpa only [Function.comp_def, hact_deck, hdeck_bdy] using h1
  have hfb_c : boundary δ b_c = b_c := Subtype.ext <| tendsto_nhds_unique hdk_top
    (by simpa only [Function.comp_def, id_eq, hδ] using
      hb_c.comp (tendsto_id.atTop_add tendsto_const_nhds))
  have hdk_bot : Tendsto (fun t : ℝ ↦ (act δ (c₀ t)).val) atBot (𝓝 (boundary δ a_c).val) := by
    have hcl : Tendsto (fun t : ℝ ↦
        (⟨(c₀ t).val, Metric.ball_subset_closedBall (c₀ t).property⟩ : ClosedDisk))
        atBot (𝓝 ⟨a_c.val, Metric.sphere_subset_closedBall a_c.property⟩) :=
      tendsto_subtype_rng.mpr ha_c
    have h1 := continuous_subtypeVal.continuousAt.tendsto.comp
      (((deck δ).continuous.tendsto _).comp hcl)
    simpa only [Function.comp_def, hact_deck, hdeck_bdy] using h1
  have hfa_c : boundary δ a_c = a_c := Subtype.ext <| tendsto_nhds_unique hdk_bot
    (by simpa only [Function.comp_def, id_eq, hδ] using
      ha_c.comp (tendsto_id.atBot_add tendsto_const_nhds))
  rcases (mkE_eq_iff hab_c hab₀).mp hmk_eq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact (mkE_eq_iff _ hab₀).mpr (Or.inl ⟨hfa_c, hfb_c⟩)
  · exact (mkE_eq_iff _ hab₀).mpr (Or.inl ⟨hfb_c, hfa_c⟩)

/-- Identify the ideal endpoints of `c₀` with `{a₀, b₀}`, compute the cyclic ideal stabilizer, and
extract the actual-line stabilizer generator `g_act`, divisor `n ∣ m`, quotient `q = m / n`, and
least oriented period `L = γ.period / q`. -/
lemma orbit_stabilizer_and_period
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    ∀ (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal (diskDist (e x) (e y))) →
      ∀ (deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk))
        (boundary : FundamentalGroup M o →* (UnitCircle ≃ₜ UnitCircle))
        (act : FundamentalGroup M o →* Equiv.Perm Disk),
        (∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = e (δ • e.symm z)) →
        (∀ (δ : FundamentalGroup M o) (z : Disk),
          (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val) →
        (∀ (δ : FundamentalGroup M o) (z : UnitCircle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (z w : Disk),
          diskDist (act δ z) (act δ w) = diskDist z w) →
        (∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = z → δ = 1) →
        (∀ K : Set Disk, IsCompact K →
          {δ : FundamentalGroup M o | ∃ z ∈ K, act δ z ∈ K}.Finite) →
        ∀ (γ : MarkedOrbit g) (δ₁ b : FundamentalGroup M o) (m : ℕ)
          (a₀ b₀ : UnitCircle) (hab₀ : a₀ ≠ b₀),
          b ≠ 1 → (∀ (r : FundamentalGroup M o) (k : ℕ), r ^ k = b → k = 1) →
          0 < m → (b ^ m = δ₁ ∨ b ^ m = δ₁⁻¹) →
          boundary b a₀ = a₀ → boundary b b₀ = b₀ →
          ∀ c₀ : C(ℝ, Disk),
            (∀ t : ℝ, p (c₀ t) = baseProjection g (geodesicFlow g t γ.point)) →
            (∀ (k : ℤ) (t : ℝ), act (δ₁ ^ k) (c₀ t) = c₀ (t + (k : ℝ) * γ.period)) →
            ∃ (a_c b_c : UnitCircle) (hab_c : a_c ≠ b_c)
              (n q : ℕ) (L : ℝ) (g_act : FundamentalGroup M o),
              Tendsto (fun t ↦ (c₀ t).val) atBot (𝓝 a_c.val) ∧
              Tendsto (fun t ↦ (c₀ t).val) atTop (𝓝 b_c.val) ∧
              Function.Injective c₀ ∧
              mkE a_c b_c hab_c = mkE a₀ b₀ hab₀ ∧
              (∀ δ : FundamentalGroup M o,
                mkE (boundary δ a₀) (boundary δ b₀) (fun heq ↦ hab₀ ((boundary δ).injective heq)) =
                  mkE a₀ b₀ hab₀ ↔ ∃ k : ℤ, b ^ k = δ) ∧
              0 < n ∧ 0 < q ∧ m = n * q ∧ 0 < L ∧ γ.period = (q : ℝ) * L ∧
              (g_act = b ^ n ∨ g_act = (b ^ n)⁻¹) ∧
              (∀ t : ℝ, act g_act (c₀ t) = c₀ (t + L)) ∧
              (∀ t : ℝ, geodesicFlow g (t + L) γ.point = geodesicFlow g t γ.point) ∧
              (∀ δ : FundamentalGroup M o,
                (∃ s : ℝ, ∀ t : ℝ, act δ (c₀ t) = c₀ (t + s)) ↔ ∃ k : ℤ, g_act ^ k = δ) ∧
              (∀ k : ℤ, (∃ s : ℝ, ∀ t : ℝ, act (b ^ k) (c₀ t) = c₀ (t + s)) ↔ (n : ℤ) ∣ k) ∧
              (∀ (δ : FundamentalGroup M o) (s : ℝ), ¬ ∀ t : ℝ, act δ (c₀ t) = c₀ (-(t + s))) := by
  have _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  have _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let _ : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  intro e p hpe he deck boundary act hact hact_deck hdeck_bdy hact_dist hfree hproper
    γ δ₁ b m a₀ b₀ hab₀ hb_ne hb_prim hm_pos hbm hba hbb c₀ hc_proj hc_eqv
  obtain ⟨hideal, c_ax, u_ax, line, τ_b, hτ_b_ne, hline_bot, hline_top, hc_b, hc_a, hbk⟩ :=
    cyclic_ideal_stabilizer deck boundary act hact_deck hdeck_bdy hact_dist hfree hproper
      hab₀ hb_ne hb_prim hba hbb
  obtain ⟨scale, _, hscale, _, _, htrack⟩ :=
    GrassmannianYangyang.uniformHyperbolicTracking o h g (fun _ ↦ g) hg (fun _ ↦ hg)
      tendsto_const_nhds e he
  have hc_proj_uc : ∀ t : ℝ, UniversalCover.proj (e.symm (c₀ t)) =
      baseProjection g (geodesicFlow g t γ.point) := fun t ↦ by
    rw [← hpe, Homeomorph.apply_symm_apply]; exact hc_proj t
  obtain ⟨hqi, a_c, b_c, hab_c, ha_c, hb_c, _, _⟩ :=
    htrack g (mem_insert g _) γ.point c₀ hc_proj_uc
  have hc_inj : Function.Injective c₀ := fun s t heq ↦ by
    have h1 : |t - s| / scale ≤ 0 := by simpa [heq] using (hqi s t).1
    rw [div_le_iff₀ (by linarith), zero_mul] at h1
    linarith [abs_eq_zero.mp (le_antisymm h1 (abs_nonneg _))]
  have hmk_eq : mkE a_c b_c hab_c = mkE a₀ b₀ hab₀ :=
    identify_lift_endpoints act hact_dist line hab₀ hab_c (hline_bot c_ax u_ax)
      (hline_top c_ax u_ax) hc_b hc_a hm_pos hbm hτ_b_ne hbk γ.period_pos c₀ hc_eqv ha_c hb_c
  have hAct_sub : ∀ δ : FundamentalGroup M o,
      (∃ s : ℝ, ∀ t : ℝ, act δ (c₀ t) = c₀ (t + s)) → ∃ k : ℤ, b ^ k = δ := by
    rintro δ ⟨s, hδ⟩
    exact (hideal δ).mp (act_shift_fixes_ends deck boundary act hact_deck hdeck_bdy ha_c hb_c
      hmk_eq hδ)
  obtain ⟨n, q, L, g_act, hn_pos, hq_pos, hmq, hL_pos, hT_eq, hg_pow, hg_sh, hAct_iff, hbk_iff⟩ :=
    actual_stabilizer_cyclic act c₀ hc_inj hm_pos hbm γ.period_pos hc_eqv hAct_sub
  have hflow_L : ∀ t : ℝ, geodesicFlow g (t + L) γ.point = geodesicFlow g t γ.point := by
    have hper : Function.Periodic (g.geodesic γ.point.val) L := fun t ↦ by
      rw [g.geodesic_unit, g.geodesic_unit, ← hc_proj (t + L), ← hc_proj t, ← hg_sh t, hact, hpe,
        UniversalCover.isQuotientCoveringMap.map_smul, ← hpe, Homeomorph.apply_symm_apply]
    have hret : geodesicFlow g L γ.point = γ.point := (g.periodic_iff_return γ.point L).mp hper
    intro t; rw [(geodesicFlow g).map_add, hret]
  have hno_rev : ∀ (δ : FundamentalGroup M o) (s : ℝ),
      ¬ ∀ t : ℝ, act δ (c₀ t) = c₀ (-(t + s)) := fun δ s hrev ↦ by
    have hδ1 : δ = 1 := hfree δ (c₀ (-s / 2)) (by convert hrev (-s / 2) using 2; ring)
    have h1 := hrev (1 - s / 2)
    rw [hδ1, map_one, Equiv.Perm.one_apply] at h1
    linarith [hc_inj h1]
  exact ⟨a_c, b_c, hab_c, n, q, L, g_act, ha_c, hb_c, hc_inj, hmk_eq, hideal, hn_pos, hq_pos, hmq,
    hL_pos, hT_eq, hg_pow, hg_sh, hflow_L, hAct_iff, hbk_iff, hno_rev⟩

end AxisTranslation

end GrassmannianYangyang.Provider.OrbitalCurrent
