module

public import GrassmannianYangyang.Frozen.Paper.ClosedCurveCurrent
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.DiskGeometry
import GrassmannianYangyang.Provider.Paper.OrientationCoverAxisCounting.DiskAlgebra
import Mathlib.Analysis.SpecialFunctions.Artanh
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance
import TauCeti.Topology.Homotopy.Covering

/-!
# Provider for `GE-S4-axes`: Index-two axis counting

Proves `GrassmannianYangyang.Provider.orientationCoverAxisCounting` from `GE-S4-diskGeometry`
(`GrassmannianYangyang.diskGeometry`) and covering-space properties of the orientation double cover
and based universal cover, using the Möbius algebra and index-two helpers in
`OrientationCoverAxisCounting.DiskAlgebra`.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti TauCeti.Manifold
  GrassmannianYangyang.Provider.OrientationCoverAxisCounting
open scoped ContDiff ENNReal Manifold Topology

namespace GrassmannianYangyang.Provider

universe u v

/-! ### Section 1: Axis translation homomorphism on the stabilizer -/

section StabilizerTranslation

private lemma continuous_tanh_real : Continuous Real.tanh := by
  have h : Real.tanh = fun t ↦ Real.sinh t / Real.cosh t := funext Real.tanh_eq_sinh_div_cosh
  rw [h]
  exact Real.continuous_sinh.div Real.continuous_cosh fun t ↦ (Real.cosh_pos t).ne'

private lemma tanh_mul_circle_mem_disk (u : Circle) (t : ℝ) :
    ((Real.tanh (t / 2) : ℝ) : ℂ) * u.val ∈ Disk := by
  rw [Metric.mem_ball, dist_zero_right, norm_mul, Complex.norm_real,
    norm_eq_one_of_mem_circle u, mul_one, Real.norm_eq_abs]
  exact abs_lt.mpr ⟨Real.neg_one_lt_tanh _, Real.tanh_lt_one _⟩

private lemma conjDiskMap_continuous {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk)) (act : Γ →* Equiv.Perm Disk)
    (hact_deck : ∀ (δ : Γ) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val)
    (c : Disk) (δ : Γ) :
    Continuous (fun w : Disk ↦
      (⟨mobMove c (act δ ⟨mobBack c w.val, mobBack_mem_disk c w⟩).val,
        mobMove_mem_disk c _⟩ : Disk)) := by
  refine Continuous.subtype_mk ?_ _
  have hback_c : Continuous (fun w : Disk ↦
      (⟨mobBack c w.val, Metric.ball_subset_closedBall (mobBack_mem_disk c w)⟩ : ClosedDisk)) :=
    Continuous.subtype_mk
      ((continuous_subtypeVal.add continuous_const).div
        (continuous_const.add (continuous_const.mul continuous_subtypeVal))
        fun w ↦ one_add_star_mul_ne_zero c (norm_lt_one_of_mem_disk w).le) _
  have hdeck_c : Continuous (fun w : Disk ↦
      (act δ ⟨mobBack c w.val, mobBack_mem_disk c w⟩).val) :=
    (continuous_subtypeVal.comp ((deck δ).continuous.comp hback_c)).congr fun w ↦
      hact_deck δ ⟨mobBack c w.val, mobBack_mem_disk c w⟩
  exact (hdeck_c.sub continuous_const).div
    (continuous_const.sub (continuous_const.mul hdeck_c))
    fun w ↦ one_sub_star_mul_ne_zero c (norm_lt_one_of_mem_disk _).le

private lemma conjDiskMap_ray_limit {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : Γ →* (Circle ≃ₜ Circle))
    (act : Γ →* Equiv.Perm Disk)
    (hact_deck : ∀ (δ : Γ) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val)
    (hdeck_bdy : ∀ (δ : Γ) (w : Circle),
      (deck δ ⟨w.val, Metric.sphere_subset_closedBall w.property⟩).val = (boundary δ w).val)
    (c : Disk) (δ : Γ) {p : Circle} {γ : Ici (0 : ℝ) → Disk}
    (hlim : Tendsto (fun t : Ici (0 : ℝ) ↦ (γ t).val) atTop (𝓝 p.val)) :
    Tendsto (fun t : Ici (0 : ℝ) ↦ mobMove c (act δ (γ t)).val)
      atTop (𝓝 (mobMove c (boundary δ p).val)) := by
  have hmove_cont : ContinuousOn (mobMove c) ClosedDisk :=
    (continuousOn_id.sub continuousOn_const).div
      (continuousOn_const.sub (continuousOn_const.mul continuousOn_id))
      fun w hw ↦ one_sub_star_mul_ne_zero c (norm_le_one_of_mem_closedDisk hw)
  have h1 : Tendsto (fun t : Ici (0 : ℝ) ↦
      (⟨(γ t).val, Metric.ball_subset_closedBall (γ t).property⟩ : ClosedDisk))
      atTop (𝓝 ⟨p.val, Metric.sphere_subset_closedBall p.property⟩) := by
    rw [tendsto_subtype_rng]; exact hlim
  have h3 : Tendsto (fun t : Ici (0 : ℝ) ↦
      (deck δ ⟨(γ t).val, Metric.ball_subset_closedBall (γ t).property⟩).val)
      atTop (𝓝 (boundary δ p).val) := by
    have h3' := (continuous_subtypeVal.tendsto _).comp (((deck δ).continuous.tendsto _).comp h1)
    rw [hdeck_bdy] at h3'
    exact h3'.congr fun _ ↦ rfl
  exact ((hmove_cont.continuousWithinAt
    (Metric.sphere_subset_closedBall (boundary δ p).property)).tendsto.comp
    (tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ h3
      (Eventually.of_forall fun _ ↦ (deck δ _).property))).congr fun t ↦ by
    change mobMove c (deck δ ⟨(γ t).val, _⟩).val = mobMove c (act δ (γ t)).val
    rw [hact_deck δ (γ t)]

private lemma conjDiskMap_ray_formulas {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : Γ →* (Circle ≃ₜ Circle))
    (act : Γ →* Equiv.Perm Disk)
    (hact_deck : ∀ (δ : Γ) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val)
    (hdeck_bdy : ∀ (δ : Γ) (w : Circle),
      (deck δ ⟨w.val, Metric.sphere_subset_closedBall w.property⟩).val = (boundary δ w).val)
    (hact_dist : ∀ (δ : Γ) (z w : Disk), diskDist (act δ z) (act δ w) = diskDist z w)
    (line : C(Disk × Circle × ℝ, Disk))
    (hline_val : ∀ (a : Disk) (u : Circle) (t : ℝ),
      (line (a, u, t)).val = mobBack a ((Real.tanh (t / 2) : ℂ) * u.val))
    (hline_dist : ∀ (a : Disk) (u : Circle) (s t : ℝ),
      diskDist (line (a, u, s)) (line (a, u, t)) = |t - s|)
    (hline_bot : ∀ (a : Disk) (u : Circle),
      Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atBot (𝓝 (mobBack a (-u.val))))
    (hline_top : ∀ (a : Disk) (u : Circle),
      Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atTop (𝓝 (mobBack a u.val)))
    (hray_uniq : ∀ (a : Disk) (r : C(Ici (0 : ℝ), Disk)), r ⟨0, le_rfl⟩ = a →
      (∀ s t : Ici (0 : ℝ), diskDist (r s) (r t) = |t.val - s.val|) →
      ∀ w : Circle, Tendsto (fun t : Ici (0 : ℝ) ↦ (r t).val) atTop (𝓝 w.val) →
        ∀ t : Ici (0 : ℝ),
          (r t).val = mobBack a ((Real.tanh (t.val / 2) : ℂ) * mobMove a w.val))
    {a₀ b₀ : Circle} {c : Disk} {u : Circle}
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
  have hb_eq : mobBack c u.val = b₀.val := by
    rw [← hc_b, mobBack_mobMove c (norm_eq_one_of_mem_circle b₀).le]
  have ha_eq : mobBack c (-u.val) = a₀.val := by
    rw [← hc_a, mobBack_mobMove c (norm_eq_one_of_mem_circle a₀).le]
  let F : Disk → Disk := fun w ↦
    ⟨mobMove c (act δ ⟨mobBack c w.val, mobBack_mem_disk c w⟩).val, mobMove_mem_disk c _⟩
  have hF_dist : ∀ z w : Disk, diskDist (F z) (F w) = diskDist z w := fun z w ↦ by
    dsimp only [F]; rw [diskDist_mobMove, hact_dist, diskDist_mobBack]
  have hF_cont : Continuous F := conjDiskMap_continuous deck act hact_deck c δ
  have hsub_atTop : Tendsto (Subtype.val : Ici (0 : ℝ) → ℝ) atTop atTop :=
    tendsto_atTop_atTop.mpr fun M ↦
      ⟨⟨max M 0, le_max_right _ _⟩, fun t ht ↦ le_trans (le_max_left _ _) ht⟩
  let q : Disk := F ⟨0, by simp⟩
  let rayPos : C(Ici (0 : ℝ), Disk) :=
    ⟨fun t ↦ F ⟨(Real.tanh (t.val / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u t.val⟩,
      hF_cont.comp (Continuous.subtype_mk
        ((Complex.continuous_ofReal.comp
          (continuous_tanh_real.comp (continuous_subtypeVal.div_const 2))).mul continuous_const)
        fun t ↦ tanh_mul_circle_mem_disk u t.val)⟩
  let rayNeg : C(Ici (0 : ℝ), Disk) :=
    ⟨fun t ↦ F ⟨(Real.tanh (-t.val / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u (-t.val)⟩,
      hF_cont.comp (Continuous.subtype_mk
        ((Complex.continuous_ofReal.comp
          (continuous_tanh_real.comp (continuous_subtypeVal.neg.div_const 2))).mul
            continuous_const)
        fun t ↦ tanh_mul_circle_mem_disk u (-t.val))⟩
  have hray_eq (t : ℝ) :
      (⟨mobBack c ((Real.tanh (t / 2) : ℂ) * u.val),
        mobBack_mem_disk c ⟨_, tanh_mul_circle_mem_disk u t⟩⟩ : Disk) =
      line (c, u, t) := Subtype.ext (hline_val c u t).symm
  have hrayPos_dist (s t : Ici (0 : ℝ)) : diskDist (rayPos s) (rayPos t) = |t.val - s.val| := by
    change diskDist (F _) (F _) = _; rw [hF_dist, ← diskDist_mobBack c]
    simpa only [hray_eq] using hline_dist c u s.val t.val
  have hrayNeg_dist (s t : Ici (0 : ℝ)) : diskDist (rayNeg s) (rayNeg t) = |t.val - s.val| := by
    change diskDist (F _) (F _) = _; rw [hF_dist, ← diskDist_mobBack c]
    have h1 := hline_dist c u (-s.val) (-t.val)
    rw [show -t.val - -s.val = -(t.val - s.val) by ring, abs_neg] at h1
    simpa only [hray_eq] using h1
  have hlim_pos := conjDiskMap_ray_limit deck boundary act hact_deck hdeck_bdy c δ (p := b₀)
    (γ := fun t : Ici (0 : ℝ) ↦ line (c, u, t.val))
    (by have h1 := (hline_top c u).comp hsub_atTop; rw [hb_eq] at h1; exact h1.congr fun _ ↦ rfl)
  have hlim_neg := conjDiskMap_ray_limit deck boundary act hact_deck hdeck_bdy c δ (p := a₀)
    (γ := fun t : Ici (0 : ℝ) ↦ line (c, u, -t.val))
    (by
      have h1 := (hline_bot c u).comp (tendsto_neg_atTop_atBot.comp hsub_atTop)
      rw [ha_eq] at h1; exact h1.congr fun _ ↦ rfl)
  refine ⟨hray_uniq q rayPos (by simp [rayPos, q]) hrayPos_dist
      ⟨mobMove c (boundary δ b₀).val, mobMove_mem_circle c _⟩
      (hlim_pos.congr fun t ↦ by simp only [rayPos, ContinuousMap.coe_mk, F, hray_eq]),
    hray_uniq q rayNeg (by simp [rayNeg, q]) hrayNeg_dist
      ⟨mobMove c (boundary δ a₀).val, mobMove_mem_circle c _⟩
      (hlim_neg.congr fun t ↦ by simp only [rayNeg, ContinuousMap.coe_mk, F, hray_eq]), ?_⟩
  rw [hF_dist, ← diskDist_mobBack c]
  have h1 := hline_dist c u 1 (-1); norm_num at h1; simpa only [hray_eq] using h1

private lemma stab_diameter_params {c q : Disk} {u : Circle} {a₀ b₀ ePos eNeg : Circle}
    (hc_b : mobMove c b₀.val = u.val) (hc_a : mobMove c a₀.val = -u.val)
    {p1 n1 : Disk} (hp1 : p1.val = mobBack q ((Real.tanh (1 / 2) : ℂ) * mobMove q ePos.val))
    (hn1 : n1.val = mobBack q ((Real.tanh (1 / 2) : ℂ) * mobMove q eNeg.val))
    (hdist_one : diskDist p1 n1 = 2)
    (hswap : (ePos.val = u.val ∧ eNeg.val = -u.val) ∨ (ePos.val = -u.val ∧ eNeg.val = u.val)) :
    ∃ τ : ℝ, q = ⟨((Real.tanh (τ / 2) : ℝ) : ℂ) * u.val, tanh_mul_circle_mem_disk u τ⟩ ∧
      mobMove q u.val = u.val ∧ mobMove q (-u.val) = -u.val := by
  let _ := hc_b; let _ := hc_a
  let wPos : Circle := ⟨mobMove q ePos.val, mobMove_mem_circle q ePos⟩
  let wNeg : Circle := ⟨mobMove q eNeg.val, mobMove_mem_circle q eNeg⟩
  have hw_opp : wNeg.val = -wPos.val := by
    apply eq_neg_of_diskDist_tanh_eq_two (tanh_mul_circle_mem_disk wPos 1)
      (tanh_mul_circle_mem_disk wNeg 1)
    rw [← diskDist_mobBack q]
    have hp1' : (⟨mobBack q _, mobBack_mem_disk q ⟨_, tanh_mul_circle_mem_disk wPos 1⟩⟩ : Disk) =
        p1 := Subtype.ext hp1.symm
    have hn1' : (⟨mobBack q _, mobBack_mem_disk q ⟨_, tanh_mul_circle_mem_disk wNeg 1⟩⟩ : Disk) =
        n1 := Subtype.ext hn1.symm
    rw [hp1', hn1']; exact hdist_one
  have hmove_neg : mobMove q (-u.val) = -mobMove q u.val := by
    rcases hswap with ⟨hP, hN⟩ | ⟨hP, hN⟩
    · simpa [wPos, wNeg, hP, hN] using hw_opp
    · exact neg_eq_iff_eq_neg.mp (by simpa [wPos, wNeg, hP, hN] using hw_opp :
        mobMove q u.val = -mobMove q (-u.val)).symm
  obtain ⟨s, hs_mem, hq_su, hq_u, hq_nu⟩ := eq_real_mul_of_mobMove_neg_eq_neg q u hmove_neg
  refine ⟨2 * Real.artanh s, ?_, hq_u, hq_nu⟩
  have hτ_tanh : Real.tanh (2 * Real.artanh s / 2) = s := by
    rw [mul_div_cancel_left₀ _ (by norm_num : (2 : ℝ) ≠ 0)]; exact Real.tanh_artanh hs_mem
  exact Subtype.ext (by
    change q.val = ((Real.tanh (2 * Real.artanh s / 2) : ℝ) : ℂ) * u.val
    rw [hτ_tanh, hq_su])

private lemma stab_acts_by_translation {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : Γ →* (Circle ≃ₜ Circle))
    (act : Γ →* Equiv.Perm Disk)
    (hact_deck : ∀ (δ : Γ) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val)
    (hdeck_bdy : ∀ (δ : Γ) (w : Circle),
      (deck δ ⟨w.val, Metric.sphere_subset_closedBall w.property⟩).val = (boundary δ w).val)
    (hact_dist : ∀ (δ : Γ) (z w : Disk), diskDist (act δ z) (act δ w) = diskDist z w)
    (hfree : ∀ (δ : Γ) (z : Disk), act δ z = z → δ = 1)
    (line : C(Disk × Circle × ℝ, Disk))
    (hline_val : ∀ (a : Disk) (u : Circle) (t : ℝ),
      (line (a, u, t)).val = mobBack a ((Real.tanh (t / 2) : ℂ) * u.val))
    (hline_dist : ∀ (a : Disk) (u : Circle) (s t : ℝ),
      diskDist (line (a, u, s)) (line (a, u, t)) = |t - s|)
    (hline_bot : ∀ (a : Disk) (u : Circle),
      Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atBot (𝓝 (mobBack a (-u.val))))
    (hline_top : ∀ (a : Disk) (u : Circle),
      Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atTop (𝓝 (mobBack a u.val)))
    (hray_uniq : ∀ (a : Disk) (r : C(Ici (0 : ℝ), Disk)), r ⟨0, le_rfl⟩ = a →
      (∀ s t : Ici (0 : ℝ), diskDist (r s) (r t) = |t.val - s.val|) →
      ∀ w : Circle, Tendsto (fun t : Ici (0 : ℝ) ↦ (r t).val) atTop (𝓝 w.val) →
        ∀ t : Ici (0 : ℝ),
          (r t).val = mobBack a ((Real.tanh (t.val / 2) : ℂ) * mobMove a w.val))
    {a₀ b₀ : Circle} (hab : a₀ ≠ b₀) {c : Disk} {u : Circle}
    (hc_b : mobMove c b₀.val = u.val) (hc_a : mobMove c a₀.val = -u.val)
    {δ : Γ}
    (hstab : (boundary δ a₀ = a₀ ∧ boundary δ b₀ = b₀) ∨
      (boundary δ a₀ = b₀ ∧ boundary δ b₀ = a₀)) :
    (boundary δ a₀ = a₀ ∧ boundary δ b₀ = b₀) ∧
      ∃ τ : ℝ, ∀ t : ℝ, act δ (line (c, u, t)) = line (c, u, t + τ) := by
  obtain ⟨hpos_form, hneg_form, hdist_one⟩ :=
    conjDiskMap_ray_formulas deck boundary act hact_deck hdeck_bdy hact_dist line hline_val
      hline_dist hline_bot hline_top hray_uniq hc_b hc_a δ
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
  obtain ⟨τ, hq_eq, hq_u, hq_nu⟩ := stab_diameter_params hc_b hc_a (q := q)
    (ePos := ⟨mobMove c (boundary δ b₀).val, mobMove_mem_circle c _⟩)
    (eNeg := ⟨mobMove c (boundary δ a₀).val, mobMove_mem_circle c _⟩)
    (hpos_form ⟨1, by norm_num⟩) (hneg_form ⟨1, by norm_num⟩) hdist_one
    (by rcases hstab with ⟨hfa, hfb⟩ | ⟨hfa, hfb⟩
        · exact Or.inl ⟨by simp [hfb, hc_b], by simp [hfa, hc_a]⟩
        · exact Or.inr ⟨by simp [hfb, hc_a], by simp [hfa, hc_b]⟩)
  rcases hstab with ⟨hfa, hfb⟩ | ⟨hfa, hfb⟩
  · refine ⟨⟨hfa, hfb⟩, τ, fun t ↦ hact_of t (t + τ) ?_⟩
    by_cases ht : 0 ≤ t
    · have hp : (F ⟨(Real.tanh (t / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u t⟩).val =
          mobBack q ((Real.tanh (t / 2) : ℂ) * mobMove q (mobMove c (boundary δ b₀).val)) :=
        hpos_form ⟨t, ht⟩
      rw [hfb, hc_b, hq_u, hq_eq] at hp; exact hp.trans (mobBack_tanh_mul_unit u t τ)
    · have hn :
          (F ⟨(Real.tanh (-(-t) / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u (-(-t))⟩).val =
          mobBack q ((Real.tanh ((-t) / 2) : ℂ) * mobMove q (mobMove c (boundary δ a₀).val)) :=
        hneg_form ⟨-t, show 0 ≤ -t by linarith⟩
      rw [hfa, hc_a, hq_nu, hq_eq, hneg_tanh] at hn
      simpa only [neg_neg] using hn.trans (mobBack_tanh_mul_unit u t τ)
  · exfalso
    let t₀ : ℝ := τ / 2
    have hnt : (-t₀ + τ) / 2 = t₀ / 2 := by dsimp only [t₀]; ring
    have hfix : act δ (line (c, u, t₀)) = line (c, u, t₀) := hact_of t₀ t₀ <| by
      by_cases ht : 0 ≤ t₀
      · have hp : (F ⟨(Real.tanh (t₀ / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u t₀⟩).val =
            mobBack q ((Real.tanh (t₀ / 2) : ℂ) * mobMove q (mobMove c (boundary δ b₀).val)) :=
          hpos_form ⟨t₀, ht⟩
        rw [hfb, hc_a, hq_nu, hq_eq, show (Real.tanh (t₀ / 2) : ℂ) * (-u.val) =
          (Real.tanh ((-t₀) / 2) : ℂ) * u.val from by simpa using hneg_tanh (-t₀)] at hp
        simpa only [hnt] using hp.trans (mobBack_tanh_mul_unit u (-t₀) τ)
      · have hn :
            (F ⟨(Real.tanh (-(-t₀) / 2) : ℂ) * u.val, tanh_mul_circle_mem_disk u (-(-t₀))⟩).val =
            mobBack q ((Real.tanh ((-t₀) / 2) : ℂ) * mobMove q (mobMove c (boundary δ a₀).val)) :=
          hneg_form ⟨-t₀, show 0 ≤ -t₀ by linarith⟩
        rw [hfa, hc_b, hq_u, hq_eq] at hn
        simpa only [neg_neg, hnt] using hn.trans (mobBack_tanh_mul_unit u (-t₀) τ)
    have hδ1 : δ = 1 := hfree δ (line (c, u, t₀)) hfix
    rw [hδ1, map_one, Homeomorph.one_apply] at hfa; exact hab hfa

end StabilizerTranslation

/-! ### Section 2: Cyclic generator and primitivity of the axis stabilizer -/

section CyclicStabilizer

private lemma stabilizer_cyclic_of_translation {Γ : Type*} [Group Γ]
    (action : Γ →* (EndpointPair ≃ₜ EndpointPair))
    (act : Γ →* Equiv.Perm Disk)
    (hfree : ∀ (δ : Γ) (z : Disk), act δ z = z → δ = 1)
    (hproper : ∀ K : Set Disk, IsCompact K → {δ : Γ | ∃ z ∈ K, act δ z ∈ K}.Finite)
    (L : ℝ → Disk) (hL_cont : Continuous L) (hL_inj : Function.Injective L)
    (z : EndpointPair)
    (htrans : ∀ δ : Γ, action δ z = z → ∃ τ : ℝ, ∀ t : ℝ, act δ (L t) = L (t + τ))
    {g₀ : Γ} (hg₀_ne : g₀ ≠ 1) (hg₀_stab : action g₀ z = z) :
    ∃ (τ : Γ → ℝ) (root : Γ),
      (∀ δ : Γ, action δ z = z → ∀ t : ℝ, act δ (L t) = L (t + τ δ)) ∧
      (∀ {δ : Γ}, action δ z = z → ∀ n : ℤ, action (δ ^ n) z = z ∧ τ (δ ^ n) = n * τ δ) ∧
      root ≠ 1 ∧ 0 < τ root ∧
      (∀ δ : Γ, action δ z = z ↔ ∃ n : ℤ, root ^ n = δ) := by
  classical
  let τ : Γ → ℝ := fun δ ↦ if hδ : action δ z = z then (htrans δ hδ).choose else 0
  have hτ_spec : ∀ δ : Γ, action δ z = z → ∀ t : ℝ, act δ (L t) = L (t + τ δ) := fun δ hδ ↦ by
    simp only [τ, hδ, ↓reduceDIte]
    exact (htrans δ hδ).choose_spec
  have hτ_mul : ∀ {δ₁ δ₂ : Γ}, action δ₁ z = z → action δ₂ z = z →
      τ (δ₁ * δ₂) = τ δ₁ + τ δ₂ := fun {δ₁ δ₂} h1 h2 ↦ by
    have h12 : action (δ₁ * δ₂) z = z := by rw [map_mul, Homeomorph.mul_apply, h2, h1]
    have hL : L (0 + τ (δ₁ * δ₂)) = L (0 + (τ δ₁ + τ δ₂)) := by
      rw [← hτ_spec _ h12 0, map_mul, Equiv.Perm.mul_apply, hτ_spec _ h2 0, hτ_spec _ h1]
      congr 1; ring
    linarith [hL_inj hL]
  have hτ_one : τ 1 = 0 := by
    have h1 : action (1 : Γ) z = z := by simp
    have h := hτ_mul h1 h1; rw [mul_one] at h; linarith
  have hinv_stab : ∀ {δ : Γ}, action δ z = z → action δ⁻¹ z = z := fun {δ} hδ ↦ by
    have := congrArg (action δ⁻¹) hδ
    rw [← Homeomorph.mul_apply, ← map_mul, inv_mul_cancel, map_one, Homeomorph.one_apply] at this
    exact this.symm
  have hτ_inv : ∀ {δ : Γ}, action δ z = z → τ δ⁻¹ = -τ δ := fun {δ} hδ ↦ by
    have h := hτ_mul hδ (hinv_stab hδ); rw [mul_inv_cancel, hτ_one] at h; linarith
  have hτ_zpow : ∀ {δ : Γ}, action δ z = z → ∀ n : ℤ,
      action (δ ^ n) z = z ∧ τ (δ ^ n) = n * τ δ := by
    intro δ hδ n
    induction n using Int.induction_on with
    | zero => simp [hτ_one]
    | succ k ih =>
      refine ⟨by rw [zpow_add, zpow_one, map_mul, Homeomorph.mul_apply, hδ, ih.1], ?_⟩
      rw [zpow_add, zpow_one, hτ_mul ih.1 hδ, ih.2]; push_cast; ring
    | pred k ih =>
      refine ⟨by
        rw [sub_eq_add_neg, zpow_add, zpow_neg_one, map_mul, Homeomorph.mul_apply,
          hinv_stab hδ, ih.1], ?_⟩
      rw [sub_eq_add_neg, zpow_add, zpow_neg_one, hτ_mul ih.1 (hinv_stab hδ), ih.2, hτ_inv hδ]
      push_cast; ring
  have hτ_zero : ∀ {δ : Γ}, action δ z = z → τ δ = 0 → δ = 1 := fun {δ} hδ h0 ↦
    hfree δ (L 0) (by rw [hτ_spec δ hδ 0, h0, add_zero])
  have hg₀_τ : τ g₀ ≠ 0 := fun h0 ↦ hg₀_ne (hτ_zero hg₀_stab h0)
  let R : ℝ := |τ g₀|
  let S : Set Γ := {δ : Γ | action δ z = z ∧ 0 < τ δ ∧ τ δ ≤ R}
  have hS_fin : S.Finite := by
    refine (hproper (L '' Icc (-R) R) (isCompact_Icc.image hL_cont)).subset
      fun δ ⟨hδ, hpos, hle⟩ ↦ ⟨L 0, ⟨0, ⟨by linarith [abs_pos.mpr hg₀_τ],
        (abs_pos.mpr hg₀_τ).le⟩, rfl⟩, ?_⟩
    rw [hτ_spec δ hδ 0, zero_add]
    exact ⟨τ δ, ⟨by linarith, hle⟩, rfl⟩
  have hS_ne : S.Nonempty := by
    rcases lt_or_gt_of_ne hg₀_τ with hlt | hgt
    · exact ⟨g₀⁻¹, hinv_stab hg₀_stab, by rw [hτ_inv hg₀_stab]; linarith,
        by rw [hτ_inv hg₀_stab]; exact le_of_eq (abs_of_neg hlt).symm⟩
    · exact ⟨g₀, hg₀_stab, hgt, le_of_eq (abs_of_pos hgt).symm⟩
  obtain ⟨root, hroot_mem, hroot_min⟩ :=
    hS_fin.toFinset.exists_min_image τ (by simpa [Set.Finite.mem_toFinset] using hS_ne)
  have hrootS : root ∈ S := hS_fin.mem_toFinset.mp hroot_mem
  have hroot_pos : 0 < τ root := hrootS.2.1
  refine ⟨τ, root, hτ_spec, hτ_zpow,
    fun h1 ↦ by rw [h1, hτ_one] at hroot_pos; exact lt_irrefl 0 hroot_pos, hroot_pos, fun δ ↦ ⟨?_,
      fun ⟨n, hn⟩ ↦ hn ▸ (hτ_zpow hrootS.1 n).1⟩⟩
  intro hδ
  let n : ℤ := ⌊τ δ / τ root⌋
  let rem : Γ := δ * (root ^ n)⁻¹
  have hrn : action (root ^ n)⁻¹ z = z := by simpa [zpow_neg] using (hτ_zpow hrootS.1 (-n)).1
  have hrem_stab : action rem z = z := by rw [map_mul, Homeomorph.mul_apply, hrn, hδ]
  have hrem_τ : τ rem = τ δ - n * τ root := by
    rw [hτ_mul hδ hrn, hτ_inv (hτ_zpow hrootS.1 n).1, (hτ_zpow hrootS.1 n).2]; ring
  have hrem_ge : 0 ≤ τ rem := by
    rw [hrem_τ]; linarith [(le_div_iff₀ hroot_pos).mp (Int.floor_le (τ δ / τ root))]
  have hrem_lt : τ rem < τ root := by
    rw [hrem_τ]; linarith [(div_lt_iff₀ hroot_pos).mp (Int.lt_floor_add_one (τ δ / τ root))]
  have hrem0 : τ rem = 0 := by
    by_contra hne
    have hmem : rem ∈ hS_fin.toFinset :=
      hS_fin.mem_toFinset.mpr ⟨hrem_stab, lt_of_le_of_ne hrem_ge (Ne.symm hne),
        hrem_lt.le.trans hrootS.2.2⟩
    linarith [hroot_min rem hmem]
  exact ⟨n, (eq_of_mul_inv_eq_one (hτ_zero hrem_stab hrem0)).symm⟩

private lemma stabilizer_attracting_limit {Γ : Type*} [Group Γ]
    (act : Γ →* Equiv.Perm Disk)
    (hact_dist : ∀ (δ : Γ) (z w : Disk), diskDist (act δ z) (act δ w) = diskDist z w)
    (L : ℝ → Disk) {a₀ b₀ : Circle}
    (hL_bot : Tendsto (fun t : ℝ ↦ (L t).val) atBot (𝓝 a₀.val))
    (hL_top : Tendsto (fun t : ℝ ↦ (L t).val) atTop (𝓝 b₀.val))
    {root : Γ} {τ₀ : ℝ} (hτ₀_pos : 0 < τ₀)
    (hroot_L : ∀ n : ℤ, act (root ^ n) (L 0) = L (n * τ₀))
    (p : Disk) (dir : ℤ) (hdir : dir = 1 ∨ dir = -1) :
    Tendsto (fun k : ℕ ↦ (act (root ^ (dir * (k : ℤ))) p).val) atTop
      (𝓝 (if dir = 1 then b₀.val else a₀.val)) := by
  let zseq : ℕ → Disk := fun k ↦ act (root ^ (dir * (k : ℤ))) (L 0)
  have hzseq_eq : ∀ k : ℕ, zseq k = L ((dir : ℝ) * (k : ℝ) * τ₀) := fun k ↦ by
    dsimp only [zseq]; rw [hroot_L]; push_cast; ring_nf
  have hzseq_lim : Tendsto (fun k : ℕ ↦ (zseq k).val) atTop
      (𝓝 (if dir = 1 then b₀.val else a₀.val)) := by
    rcases hdir with rfl | rfl
    · simp only [↓reduceIte]
      have ht : Tendsto (fun k : ℕ ↦ ((1 : ℤ) : ℝ) * (k : ℝ) * τ₀) atTop atTop := by
        simpa using (tendsto_natCast_atTop_atTop (R := ℝ)).atTop_mul_const hτ₀_pos
      exact (hL_top.comp ht).congr fun k ↦ by simp only [Function.comp_apply, hzseq_eq]
    · simp only [Int.reduceNeg, reduceCtorEq, ↓reduceIte]
      have ht : Tendsto (fun k : ℕ ↦ ((-1 : ℤ) : ℝ) * (k : ℝ) * τ₀) atTop atBot :=
        (tendsto_neg_atTop_atBot.comp
          ((tendsto_natCast_atTop_atTop (R := ℝ)).atTop_mul_const hτ₀_pos)).congr
          fun k ↦ by dsimp only [Function.comp_apply]; push_cast; ring
      exact (hL_bot.comp ht).congr fun k ↦ by simp only [Function.comp_apply, hzseq_eq]
  let C : ℝ := diskDist p (L 0)
  have hdiff_lim : Tendsto (fun k : ℕ ↦
      (act (root ^ (dir * (k : ℤ))) p).val - (zseq k).val) atTop (𝓝 0) := by
    have hnorm_lim : Tendsto (fun k : ℕ ↦
        Real.sinh (C / 2) * Real.sqrt (1 - ‖(zseq k).val‖ ^ 2)) atTop (𝓝 0) := by
      have h1 : Tendsto (fun k : ℕ ↦ 1 - ‖(zseq k).val‖ ^ 2) atTop (𝓝 0) := by
        have hnorm := (continuous_norm.tendsto _).comp hzseq_lim
        have h1' : ‖if dir = 1 then b₀.val else a₀.val‖ = 1 := by
          split_ifs
          · exact norm_eq_one_of_mem_circle b₀
          · exact norm_eq_one_of_mem_circle a₀
        rw [h1'] at hnorm
        have hsub := (tendsto_const_nhds (x := (1 : ℝ))).sub (hnorm.pow 2)
        norm_num at hsub
        exact hsub
      simpa using tendsto_const_nhds.mul ((Real.continuous_sqrt.tendsto 0).comp h1)
    rw [tendsto_zero_iff_norm_tendsto_zero]
    refine squeeze_zero (fun _ ↦ norm_nonneg _) (fun k ↦ ?_) hnorm_lim
    set w := act (root ^ (dir * (k : ℤ))) p
    set y := zseq k
    have hd_eq : diskDist w y = C := hact_dist _ p (L 0)
    have hnw : 0 < 1 - ‖w.val‖ ^ 2 := by
      have := norm_lt_one_of_mem_disk w; nlinarith [norm_nonneg w.val]
    have hny : 0 < 1 - ‖y.val‖ ^ 2 := by
      have := norm_lt_one_of_mem_disk y; nlinarith [norm_nonneg y.val]
    have hars : ‖w.val - y.val‖ / Real.sqrt ((1 - ‖w.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2)) =
        Real.sinh (C / 2) := by
      have : Real.arsinh (‖w.val - y.val‖ /
          Real.sqrt ((1 - ‖w.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2))) = C / 2 := by
        unfold diskDist at hd_eq; linarith
      rw [← this, Real.sinh_arsinh]
    rw [(div_eq_iff (Real.sqrt_pos.mpr (mul_pos hnw hny)).ne').mp hars]
    refine mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt ?_)
      (Real.sinh_nonneg_iff.mpr (div_nonneg (diskDist_nonneg p (L 0)) (by norm_num)))
    have hle1 : 1 - ‖w.val‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg w.val]
    nlinarith
  simpa only [add_zero, add_sub_cancel] using hzseq_lim.add hdiff_lim

private lemma stabilizer_commuting_fixes_ends {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : Γ →* (Circle ≃ₜ Circle))
    (act : Γ →* Equiv.Perm Disk)
    (hact_deck : ∀ (δ : Γ) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val)
    (hdeck_bdy : ∀ (δ : Γ) (w : Circle),
      (deck δ ⟨w.val, Metric.sphere_subset_closedBall w.property⟩).val = (boundary δ w).val)
    (hact_dist : ∀ (δ : Γ) (z w : Disk), diskDist (act δ z) (act δ w) = diskDist z w)
    (L : ℝ → Disk) {a₀ b₀ : Circle}
    (hL_bot : Tendsto (fun t : ℝ ↦ (L t).val) atBot (𝓝 a₀.val))
    (hL_top : Tendsto (fun t : ℝ ↦ (L t).val) atTop (𝓝 b₀.val))
    {root c_el : Γ} {τ₀ : ℝ} (hτ₀_pos : 0 < τ₀)
    (hroot_L : ∀ n : ℤ, act (root ^ n) (L 0) = L (n * τ₀))
    (hcomm : ∀ k : ℤ, c_el * root ^ k = root ^ k * c_el) :
    boundary c_el a₀ = a₀ ∧ boundary c_el b₀ = b₀ := by
  have hc_fix : ∀ (dir : ℤ) (hdir : dir = 1 ∨ dir = -1),
      boundary c_el (if dir = 1 then b₀ else a₀) = (if dir = 1 then b₀ else a₀) := by
    intro dir hdir
    set pt : Circle := if dir = 1 then b₀ else a₀
    have hpt_val : pt.val = if dir = 1 then b₀.val else a₀.val := by
      dsimp only [pt]; split_ifs <;> rfl
    have hlim0 := stabilizer_attracting_limit act hact_dist L hL_bot hL_top hτ₀_pos hroot_L
      (L 0) dir hdir
    have hlimc := stabilizer_attracting_limit act hact_dist L hL_bot hL_top hτ₀_pos hroot_L
      (act c_el (L 0)) dir hdir
    have h0 : Tendsto (fun k : ℕ ↦
        (⟨(act (root ^ (dir * (k : ℤ))) (L 0)).val,
          Metric.ball_subset_closedBall (act _ (L 0)).property⟩ : ClosedDisk))
        atTop (𝓝 ⟨pt.val, Metric.sphere_subset_closedBall pt.property⟩) := by
      rw [tendsto_subtype_rng, hpt_val]; exact hlim0
    have h1 : Tendsto (fun k : ℕ ↦ (act (c_el * root ^ (dir * (k : ℤ))) (L 0)).val)
        atTop (𝓝 (boundary c_el pt).val) := by
      have h2 := (continuous_subtypeVal.tendsto _).comp (((deck c_el).continuous.tendsto _).comp h0)
      rw [hdeck_bdy] at h2
      exact h2.congr fun k ↦ by
        dsimp only [Function.comp_apply]; rw [hact_deck c_el, map_mul, Equiv.Perm.mul_apply]
    have h2 : Tendsto (fun k : ℕ ↦ (act (c_el * root ^ (dir * (k : ℤ))) (L 0)).val)
        atTop (𝓝 pt.val) := by
      rw [hpt_val]
      simpa only [hcomm, map_mul, Equiv.Perm.mul_apply] using hlimc
    exact Subtype.ext (tendsto_nhds_unique h1 h2)
  exact ⟨by simpa using hc_fix (-1) (Or.inr rfl), by simpa using hc_fix 1 (Or.inl rfl)⟩

private lemma exists_cyclic_primitive_stabilizer {Γ : Type*} [Group Γ]
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : Γ →* (Circle ≃ₜ Circle))
    (action : Γ →* (EndpointPair ≃ₜ EndpointPair))
    (act : Γ →* Equiv.Perm Disk)
    (hact_deck : ∀ (δ : Γ) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val)
    (hdeck_bdy : ∀ (δ : Γ) (w : Circle),
      (deck δ ⟨w.val, Metric.sphere_subset_closedBall w.property⟩).val = (boundary δ w).val)
    (haction_mkE : ∀ (δ : Γ) (a b : Circle) (h : a ≠ b),
      action δ (mkE a b h) = mkE (boundary δ a) (boundary δ b)
        (fun heq ↦ h ((boundary δ).injective heq)))
    (hact_dist : ∀ (δ : Γ) (z w : Disk), diskDist (act δ z) (act δ w) = diskDist z w)
    (hfree : ∀ (δ : Γ) (z : Disk), act δ z = z → δ = 1)
    (hproper : ∀ K : Set Disk, IsCompact K → {δ : Γ | ∃ z ∈ K, act δ z ∈ K}.Finite)
    (line : C(Disk × Circle × ℝ, Disk))
    (hline_val : ∀ (a : Disk) (u : Circle) (t : ℝ),
      (line (a, u, t)).val = mobBack a ((Real.tanh (t / 2) : ℂ) * u.val))
    (hline_dist : ∀ (a : Disk) (u : Circle) (s t : ℝ),
      diskDist (line (a, u, s)) (line (a, u, t)) = |t - s|)
    (hline_bot : ∀ (a : Disk) (u : Circle),
      Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atBot (𝓝 (mobBack a (-u.val))))
    (hline_top : ∀ (a : Disk) (u : Circle),
      Tendsto (fun t : ℝ ↦ (line (a, u, t)).val) atTop (𝓝 (mobBack a u.val)))
    (hray_uniq : ∀ (a : Disk) (r : C(Ici (0 : ℝ), Disk)), r ⟨0, le_rfl⟩ = a →
      (∀ s t : Ici (0 : ℝ), diskDist (r s) (r t) = |t.val - s.val|) →
      ∀ w : Circle, Tendsto (fun t : Ici (0 : ℝ) ↦ (r t).val) atTop (𝓝 w.val) →
        ∀ t : Ici (0 : ℝ),
          (r t).val = mobBack a ((Real.tanh (t.val / 2) : ℂ) * mobMove a w.val))
    {a₀ b₀ : Circle} (hab : a₀ ≠ b₀)
    {g₀ : Γ} (hg₀_ne : g₀ ≠ 1) (hg₀_a : boundary g₀ a₀ = a₀) (hg₀_b : boundary g₀ b₀ = b₀) :
    let z := mkE a₀ b₀ hab
    ∃ root : Γ,
      root ≠ 1 ∧ boundary root a₀ = a₀ ∧ boundary root b₀ = b₀ ∧
      (∀ (c : Γ) (n : ℕ), c ^ n = root → n = 1) ∧
      (∀ δ : Γ, action δ z = z ↔ ∃ n : ℤ, root ^ n = δ) := by
  obtain ⟨c, u, hc_b, hc_a⟩ := exists_center_antipodal hab
  have hb_eq : mobBack c u.val = b₀.val := by
    rw [← hc_b, mobBack_mobMove c (norm_eq_one_of_mem_circle b₀).le]
  have ha_eq : mobBack c (-u.val) = a₀.val := by
    rw [← hc_a, mobBack_mobMove c (norm_eq_one_of_mem_circle a₀).le]
  let z := mkE a₀ b₀ hab
  let L : ℝ → Disk := fun t ↦ line (c, u, t)
  have hL_inj : Function.Injective L := fun s t h ↦ by
    have hd := hline_dist c u s t
    change diskDist (L s) (L t) = |t - s| at hd
    rw [h, show diskDist (L t) (L t) = 0 by simp [diskDist]] at hd
    exact (sub_eq_zero.mp (abs_eq_zero.mp hd.symm)).symm
  have hstab_iff : ∀ δ : Γ, action δ z = z ↔
      (boundary δ a₀ = a₀ ∧ boundary δ b₀ = b₀) ∨
        (boundary δ a₀ = b₀ ∧ boundary δ b₀ = a₀) := fun δ ↦ by
    rw [haction_mkE, mkE_eq_iff]
  have htrans : ∀ δ : Γ, action δ z = z →
      (boundary δ a₀ = a₀ ∧ boundary δ b₀ = b₀) ∧
        ∃ τ : ℝ, ∀ t : ℝ, act δ (L t) = L (t + τ) := fun δ hδ ↦
    stab_acts_by_translation deck boundary act hact_deck hdeck_bdy hact_dist hfree
      line hline_val hline_dist hline_bot hline_top hray_uniq hab hc_b hc_a ((hstab_iff δ).mp hδ)
  obtain ⟨τ, root, hτ_spec, hτ_zpow, hroot_ne, hroot_pos, hgen⟩ :=
    stabilizer_cyclic_of_translation action act hfree hproper L
      (line.continuous.comp (continuous_const.prodMk (continuous_const.prodMk continuous_id)))
      hL_inj z (fun δ hδ ↦ (htrans δ hδ).2) hg₀_ne ((hstab_iff g₀).mpr (Or.inl ⟨hg₀_a, hg₀_b⟩))
  have hroot_stab : action root z = z := (hgen root).mpr ⟨1, zpow_one root⟩
  have hroot_fix : boundary root a₀ = a₀ ∧ boundary root b₀ = b₀ := (htrans root hroot_stab).1
  have hroot_L : ∀ n : ℤ, act (root ^ n) (L 0) = L (n * τ root) := fun n ↦ by
    rw [hτ_spec _ (hτ_zpow hroot_stab n).1 0, zero_add, (hτ_zpow hroot_stab n).2]
  refine ⟨root, hroot_ne, hroot_fix.1, hroot_fix.2, ?_, hgen⟩
  intro c_el n hc_pow
  have hcomm : ∀ k : ℤ, c_el * root ^ k = root ^ k * c_el := fun k ↦
    (Commute.zpow_right (by rw [← hc_pow]; exact Commute.pow_right (Commute.refl c_el) n) k).eq
  have hc_fix := stabilizer_commuting_fixes_ends deck boundary act hact_deck hdeck_bdy hact_dist L
    (ha_eq ▸ hline_bot c u) (hb_eq ▸ hline_top c u) hroot_pos hroot_L hcomm
  obtain ⟨k, hk⟩ := (hgen c_el).mp ((hstab_iff c_el).mpr (Or.inl hc_fix))
  have hpow_eq : root ^ (k * (n : ℤ)) = root := by rw [zpow_mul, zpow_natCast, hk, hc_pow]
  have hτ_eq : ((k * (n : ℤ) : ℤ) : ℝ) * τ root = τ root := by
    have := congrArg τ hpow_eq
    rwa [(hτ_zpow hroot_stab (k * (n : ℤ))).2] at this
  have hkn : k * (n : ℤ) = 1 := by
    exact_mod_cast (by nlinarith [hroot_pos] : ((k * (n : ℤ) : ℤ) : ℝ) = 1)
  have hnat : k.natAbs * n = 1 := by
    simpa [Int.natAbs_mul] using congrArg Int.natAbs hkn
  exact Nat.eq_one_of_mul_eq_one_left hnat

end CyclicStabilizer

/-! ### Section 3: Two-sided and one-sided orbit counting and main theorem -/

section OrbitCounting

private lemma deck_action_on_disk_props
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M] [ConnectedSpace M]
    (h : SmoothMetric B M) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun y : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) y) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    ∀ (e : UniversalCover o ≃ₜ Disk),
      (∀ x y : UniversalCover o,
        Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal (diskDist (e x) (e y))) →
      ∀ (deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        ∃ (act : FundamentalGroup M o →* Equiv.Perm Disk),
          (∀ (δ : FundamentalGroup M o) (z : Disk),
            (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val) ∧
          (∀ (δ : FundamentalGroup M o) (z w : Disk),
            diskDist (act δ z) (act δ w) = diskDist z w) ∧
          (∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = z → δ = 1) ∧
          (∀ K : Set Disk, IsCompact K →
            {δ : FundamentalGroup M o | ∃ z ∈ K, act δ z ∈ K}.Finite) := by
  have _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  have _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨h.toRiemannianMetric⟩
  let _ : RiemannianBundle (fun y : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) y) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  intro e he deck hdeck_int
  obtain ⟨⟨μ, hμ_top, hμ_proper, hμ_dist⟩, _⟩ := GrassmannianYangyang.diskGeometry
  let act : FundamentalGroup M o →* Equiv.Perm Disk :=
    { toFun := fun δ ↦ (e.symm.toEquiv.trans (Homeomorph.smul δ).toEquiv).trans e.toEquiv
      map_one' := by ext z; simp
      map_mul' := fun δ₁ δ₂ ↦ by
        apply Equiv.ext
        intro z
        change e ((δ₁ * δ₂) • e.symm z) = e (δ₁ • e.symm (e (δ₂ • e.symm z)))
        rw [Homeomorph.symm_apply_apply, mul_smul] }
  have hact_dist : ∀ (δ : FundamentalGroup M o) (z w : Disk),
      diskDist (act δ z) (act δ w) = diskDist z w := fun δ z w ↦ by
    have hp : IsQuotientCoveringMap (UniversalCover.proj (x₀ := o)) (FundamentalGroup M o) :=
      UniversalCover.isQuotientCoveringMap
    have hloc : IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) (UniversalCover.proj (x₀ := o)) :=
      h.isLocalRiemannianIsometry_universalCoverProj o
    have hed : Manifold.riemannianEDist 𝓘(ℝ, B) (δ • e.symm z) (δ • e.symm w) =
        Manifold.riemannianEDist 𝓘(ℝ, B) (e.symm z) (e.symm w) := by
      simpa using (hp.deckIsometry hloc δ).riemannianEDist_eq (e.symm z) (e.symm w)
    rw [he, he, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply] at hed
    exact (ENNReal.ofReal_eq_ofReal_iff (diskDist_nonneg _ _) (diskDist_nonneg _ _)).mp hed
  have hfree : ∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = z → δ = 1 := fun δ z hz ↦ by
    have h1 : δ • e.symm z = e.symm z := e.injective (hz.trans (e.apply_symm_apply z).symm)
    exact IsCancelSMul.right_cancel δ 1 (e.symm z) (h1.trans (one_smul _ _).symm)
  refine ⟨act, fun δ z ↦ by
    change (deck δ ⟨z.val, _⟩).val = (e (δ • e.symm z)).val
    simpa only [Homeomorph.apply_symm_apply] using hdeck_int δ (e.symm z),
    hact_dist, hfree, fun K hK ↦ ?_⟩
  have hK' : @IsCompact Disk μ.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace K := by
    rwa [hμ_top]
  have hcov' : @IsCoveringMap Disk M μ.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace _
      (UniversalCover.proj (x₀ := o) ∘ e.symm) := by
    rw [hμ_top]
    exact (UniversalCover.isCoveringMap o).comp_homeomorph e.symm
  have hiso : ∀ δ : FundamentalGroup M o,
      @Isometry Disk Disk μ.toPseudoEMetricSpace μ.toPseudoEMetricSpace (act δ) := fun δ ↦
    @Isometry.of_dist_eq Disk Disk μ.toPseudoMetricSpace μ.toPseudoMetricSpace _ fun z w ↦ by
      change μ.toDist.dist (act δ z) (act δ w) = μ.toDist.dist z w
      rw [hμ_dist, hμ_dist]; exact hact_dist δ z w
  exact @finite_deck_translates_on_proper Disk M (FundamentalGroup M o) μ hμ_proper _ _ _
    act (UniversalCover.proj (x₀ := o) ∘ e.symm) hcov'
    (fun δ z ↦ by simp [act, UniversalCover.proj_smul]) hfree hiso ⟨0, by simp⟩ K hK'

private lemma axisCounting_twoSided {G H : Type*} [Group G] [Group H]
    {j : H →* G} (hj_inj : Function.Injective j)
    (action : G →* (EndpointPair ≃ₜ EndpointPair))
    {b root : G} (hb : b ∉ range j) {r g_up γ : H} (hr : j r = root)
    (hg_prim : ∀ (c : H) (n : ℕ), c ^ n = g_up → n = 1)
    {m_up s : ℕ} (hg_pow : g_up ^ m_up = γ ∨ g_up ^ m_up = γ⁻¹)
    (hs_pow : root ^ s = j g_up ∨ root ^ s = (j g_up)⁻¹)
    {z : EndpointPair}
    (hroot_gen : ∀ δ : G, action δ z = z ↔ ∃ n : ℤ, root ^ n = δ) :
    let orbit : Set EndpointPair := range fun η : H ↦ action (j η) z
    (root ^ m_up = j γ ∨ root ^ m_up = (j γ)⁻¹) ∧ Disjoint orbit (action b '' orbit) := by
  have hs1 : s = 1 := by
    rcases hs_pow with h1 | h1
    · exact hg_prim r s (hj_inj (by rw [map_pow, hr, h1]))
    · exact hg_prim r⁻¹ s (hj_inj (by rw [map_pow, map_inv, hr, inv_pow, h1, inv_inv]))
  have hroot_g : root = j g_up ∨ root = (j g_up)⁻¹ := by simpa [hs1] using hs_pow
  refine ⟨?_, ?_⟩
  · rcases hroot_g with h1 | h1 <;> rcases hg_pow with h2 | h2
    · left; rw [h1, ← map_pow, h2]
    · right; rw [h1, ← map_pow, h2, map_inv]
    · right; rw [h1, inv_pow, ← map_pow, h2]
    · left; rw [h1, inv_pow, ← map_pow, h2, map_inv, inv_inv]
  · rw [Set.disjoint_left]
    rintro q ⟨η₁, rfl⟩ ⟨_, ⟨η₂, rfl⟩, heq⟩
    have hstab : action ((j η₁)⁻¹ * (b * j η₂)) z = z := by
      dsimp only at heq
      rw [map_mul, map_inv, map_mul, Homeomorph.mul_apply, Homeomorph.mul_apply, heq,
        ← Homeomorph.mul_apply, inv_mul_cancel, Homeomorph.one_apply]
    obtain ⟨n, hn⟩ := (hroot_gen _).mp hstab
    obtain ⟨η₃, hη₃⟩ : (j η₁)⁻¹ * (b * j η₂) ∈ range j :=
      ⟨r ^ n, by rw [map_zpow, hr, hn]⟩
    have hb_eq : b = j (η₁ * η₃ * η₂⁻¹) := by
      rw [map_mul, map_mul, map_inv, hη₃]; group
    exact hb ⟨η₁ * η₃ * η₂⁻¹, hb_eq.symm⟩

private lemma axisCounting_oneSided {G H : Type*} [Group G] [Group H]
    {j : H →* G} (hj_inj : Function.Injective j)
    (action : G →* (EndpointPair ≃ₜ EndpointPair))
    {b root : G} (hb : b ∉ range j)
    (hcoset : ∀ a : G, a ∈ range j ∨ ∃ γ : H, a = b * j γ)
    (hroot_mem : root ∉ range j)
    {g_up γ : H} (hg_prim : ∀ (c : H) (n : ℕ), c ^ n = g_up → n = 1)
    {m_up s : ℕ} (hg_pow : g_up ^ m_up = γ ∨ g_up ^ m_up = γ⁻¹)
    (hs_pow : root ^ s = j g_up ∨ root ^ s = (j g_up)⁻¹)
    {z : EndpointPair}
    (hroot_gen : ∀ δ : G, action δ z = z ↔ ∃ n : ℤ, root ^ n = δ) :
    let orbit : Set EndpointPair := range fun η : H ↦ action (j η) z
    (root ^ (2 * m_up) = j γ ∨ root ^ (2 * m_up) = (j γ)⁻¹) ∧ action b '' orbit = orbit := by
  obtain ⟨r₂, hr₂⟩ := indexTwo_sq_mem hcoset hroot_mem
  have hs_even : Even s := by
    rw [Nat.even_iff]
    by_contra hodd
    have hdiv : s = 2 * (s / 2) + 1 := by omega
    obtain ⟨ηs, hηs⟩ : root ^ s ∈ range j := by
      rcases hs_pow with h1 | h1
      · exact ⟨g_up, h1.symm⟩
      · exact ⟨g_up⁻¹, by rw [map_inv, h1]⟩
    have hpow2 : root ^ (2 * (s / 2)) = j (r₂ ^ (s / 2)) := by rw [pow_mul, ← hr₂, map_pow]
    have hpow_s : root ^ s = root ^ (2 * (s / 2)) * root := by
      conv_lhs => rw [hdiv]
      rw [pow_succ]
    have hroot_in : root = j ((r₂ ^ (s / 2))⁻¹ * ηs) := by
      rw [map_mul, map_inv, ← hpow2, hηs, hpow_s, inv_mul_cancel_left]
    exact hroot_mem ⟨(r₂ ^ (s / 2))⁻¹ * ηs, hroot_in.symm⟩
  obtain ⟨q, hq⟩ := hs_even
  have hq1 : q = 1 := by
    have hs2q : s = 2 * q := by omega
    rcases hs_pow with h1 | h1
    · exact hg_prim r₂ q (hj_inj (by rw [map_pow, hr₂, ← pow_mul, ← hs2q, h1]))
    · exact hg_prim r₂⁻¹ q
        (hj_inj (by rw [map_pow, map_inv, hr₂, inv_pow, ← pow_mul, ← hs2q, h1, inv_inv]))
  have hs2 : s = 2 := by omega
  have hroot2_g : root ^ 2 = j g_up ∨ root ^ 2 = (j g_up)⁻¹ := by simpa [hs2] using hs_pow
  refine ⟨?_, ?_⟩
  · rw [pow_mul]
    rcases hroot2_g with h1 | h1 <;> rcases hg_pow with h2 | h2
    · left; rw [h1, ← map_pow, h2]
    · right; rw [h1, ← map_pow, h2, map_inv]
    · right; rw [h1, inv_pow, ← map_pow, h2]
    · left; rw [h1, inv_pow, ← map_pow, h2, map_inv, inv_inv]
  · obtain ⟨η₀, hη₀⟩ := indexTwo_left_mul_coset hcoset hroot_mem
    have hb_root : b = root * j η₀⁻¹ := by rw [map_inv, hη₀]; group
    ext w
    constructor
    · rintro ⟨_, ⟨η, rfl⟩, rfl⟩
      obtain ⟨η', hη'⟩ := indexTwo_conj_mem hcoset hroot_mem (η₀⁻¹ * η)
      refine ⟨η', ?_⟩
      have hstep : b * j η = j η' * root := by rw [hb_root, mul_assoc, ← map_mul, hη']; group
      rw [← Homeomorph.mul_apply, ← map_mul, hstep, map_mul, Homeomorph.mul_apply,
        (hroot_gen root).mpr ⟨1, zpow_one root⟩]
    · rintro ⟨η, rfl⟩
      have hbinv_not : b⁻¹ ∉ range j := fun ⟨η₁, hη₁⟩ ↦ hb ⟨η₁⁻¹, by rw [map_inv, hη₁, inv_inv]⟩
      obtain ⟨η₃, hη₃⟩ := indexTwo_conj_mem hcoset hbinv_not η
      have hstep : b * j (η₃ * η₀) = j η * root := by rw [map_mul, hη₃, hη₀]; group
      refine ⟨action (j (η₃ * η₀)) z, ⟨η₃ * η₀, rfl⟩, ?_⟩
      rw [← Homeomorph.mul_apply, ← map_mul, hstep, map_mul, Homeomorph.mul_apply,
        (hroot_gen root).mpr ⟨1, zpow_one root⟩]

private lemma axisCounting_assemble {G H : Type*} [Group G] [Group H]
    {j : H →* G} (hj_inj : Function.Injective j)
    (boundary : G →* (Circle ≃ₜ Circle)) (action : G →* (EndpointPair ≃ₜ EndpointPair))
    (haction_mkE : ∀ (δ : G) (a₁ b₁ : Circle) (h1 : a₁ ≠ b₁),
      action δ (mkE a₁ b₁ h1) = mkE (boundary δ a₁) (boundary δ b₁)
        (fun heq ↦ h1 ((boundary δ).injective heq)))
    {b root : G} (hb : b ∉ range j) (hcoset : ∀ a : G, a ∈ range j ∨ ∃ γ : H, a = b * j γ)
    {g_up γ : H} {m_up : ℕ} {a₀ b₀ : Circle} (hab₀ : a₀ ≠ b₀)
    (hg_prim : ∀ (c : H) (n : ℕ), c ^ n = g_up → n = 1) (hm_up_pos : 0 < m_up)
    (hg_pow : g_up ^ m_up = γ ∨ g_up ^ m_up = γ⁻¹)
    (hfa : boundary (j g_up) a₀ = a₀) (hfb : boundary (j g_up) b₀ = b₀)
    (hroot_ne : root ≠ 1) (hroot_a : boundary root a₀ = a₀) (hroot_b : boundary root b₀ = b₀)
    (hroot_prim : ∀ (c : G) (n : ℕ), c ^ n = root → n = 1)
    (hroot_gen : ∀ δ : G, action δ (mkE a₀ b₀ hab₀) = mkE a₀ b₀ hab₀ ↔ ∃ n : ℤ, root ^ n = δ)
    {up : Measure EndpointPair}
    (hup_eq : up = (m_up : ℝ≥0∞) • Measure.count.restrict (range fun η : H ↦
      mkE (boundary (j η) a₀) (boundary (j η) b₀)
        (fun heq ↦ hab₀ ((boundary (j η)).injective heq)))) :
    let z := mkE a₀ b₀ hab₀
    let orbit := range fun η : H ↦ action (j η) z
    ∃ (down : Measure EndpointPair) (m : ℕ),
      (∃ (b' : G) (m' : ℕ) (x' y' : Circle) (hxy' : x' ≠ y'),
        (b' ≠ 1 ∧ ∀ (c : G) (n : ℕ), c ^ n = b' → n = 1) ∧ 0 < m' ∧
        (b' ^ m' = j γ ∨ b' ^ m' = (j γ)⁻¹) ∧ boundary b' x' = x' ∧ boundary b' y' = y' ∧
        down = (m' : ℝ≥0∞) • Measure.count.restrict (range fun δ : G ↦
          mkE (boundary δ x') (boundary δ y') (fun heq ↦ hxy' ((boundary δ).injective heq)))) ∧
      down = up + up.map (action b) ∧ 0 < m ∧ (root ^ m = j γ ∨ root ^ m = (j γ)⁻¹) ∧
      (root ∈ range j → Disjoint orbit (action b '' orbit)) ∧
      (root ∉ range j → Even m ∧ up.map (action b) = up) := by
  let z : EndpointPair := mkE a₀ b₀ hab₀
  let orbit : Set EndpointPair := range fun η : H ↦ action (j η) z
  have hup_orbit : up = (m_up : ℝ≥0∞) • Measure.count.restrict orbit := by
    rw [hup_eq]
    refine congrArg (fun S : Set EndpointPair ↦ (m_up : ℝ≥0∞) • Measure.count.restrict S) ?_
    ext q
    exact ⟨fun ⟨η, hη⟩ ↦ ⟨η, hη ▸ haction_mkE (j η) a₀ b₀ hab₀⟩,
      fun ⟨η, hη⟩ ↦ ⟨η, hη ▸ (haction_mkE (j η) a₀ b₀ hab₀).symm⟩⟩
  have hfull_orbit : (range fun δ : G ↦ action δ z) = orbit ∪ (action b '' orbit) := by
    ext q
    refine ⟨fun ⟨δ, hδ⟩ ↦ ?_, fun hq ↦ ?_⟩
    · rcases hcoset δ with ⟨η, rfl⟩ | ⟨η, rfl⟩
      · exact Or.inl ⟨η, hδ⟩
      · exact Or.inr ⟨action (j η) z, ⟨η, rfl⟩, by rw [← Homeomorph.mul_apply, ← map_mul]; exact hδ⟩
    · rcases hq with ⟨η, rfl⟩ | ⟨_, ⟨η, rfl⟩, rfl⟩
      · exact ⟨j η, rfl⟩
      · exact ⟨b * j η, by dsimp only; rw [map_mul, Homeomorph.mul_apply]⟩
  have hdown_range (m : ℕ) :
      ((m : ℝ≥0∞) • Measure.count.restrict (range fun δ : G ↦
        mkE (boundary δ a₀) (boundary δ b₀) (fun heq ↦ hab₀ ((boundary δ).injective heq)))) =
      (m : ℝ≥0∞) • Measure.count.restrict (orbit ∪ (action b '' orbit)) := by
    rw [← hfull_orbit]
    refine congrArg (fun S : Set EndpointPair ↦ (m : ℝ≥0∞) • Measure.count.restrict S) ?_
    ext q
    exact ⟨fun ⟨δ, hδ⟩ ↦ ⟨δ, hδ ▸ haction_mkE δ a₀ b₀ hab₀⟩,
      fun ⟨δ, hδ⟩ ↦ ⟨δ, hδ ▸ (haction_mkE δ a₀ b₀ hab₀).symm⟩⟩
  have hup_map : up.map (action b) =
      (m_up : ℝ≥0∞) • Measure.count.restrict (action b '' orbit) := by
    rw [hup_orbit]; ext A hA
    rw [Measure.map_apply (action b).continuous.measurable hA, smul_apply, smul_apply,
      ← Measure.map_apply (action b).continuous.measurable hA, map_count_restrict_homeomorph]
  have hg₀_stab : action (j g_up) z = z := by
    rw [haction_mkE (j g_up) a₀ b₀ hab₀]
    exact Subtype.ext (by
      change ((boundary (j g_up) a₀).val + (boundary (j g_up) b₀).val,
        (boundary (j g_up) a₀).val * (boundary (j g_up) b₀).val) =
        (a₀.val + b₀.val, a₀.val * b₀.val)
      rw [hfa, hfb])
  obtain ⟨k, hk⟩ := (hroot_gen (j g_up)).mp hg₀_stab
  have hs_pow : root ^ k.natAbs = j g_up ∨ root ^ k.natAbs = (j g_up)⁻¹ := by
    rcases Int.natAbs_eq k with hpos | hneg
    · exact Or.inl (by rw [← zpow_natCast, ← hpos, hk])
    · exact Or.inr (by rw [← zpow_natCast, ← inv_inj, ← zpow_neg, ← hneg, hk, inv_inv])
  by_cases hroot_mem : root ∈ range j
  · obtain ⟨r, hr⟩ := hroot_mem
    obtain ⟨hpow_γ, hdisj⟩ :=
      axisCounting_twoSided hj_inj action hb hr hg_prim hg_pow hs_pow hroot_gen
    exact ⟨(m_up : ℝ≥0∞) • Measure.count.restrict (orbit ∪ (action b '' orbit)), m_up,
      ⟨root, m_up, a₀, b₀, hab₀, ⟨hroot_ne, hroot_prim⟩, hm_up_pos, hpow_γ, hroot_a, hroot_b,
        (hdown_range m_up).symm⟩,
      by rw [hup_map, hup_orbit, ← smul_add, ← count_restrict_union_disjoint hdisj],
      hm_up_pos, hpow_γ, fun _ ↦ hdisj, fun hnot ↦ absurd ⟨r, hr⟩ hnot⟩
  · obtain ⟨hpow_γ, horb_eq⟩ :=
      axisCounting_oneSided hj_inj action hb hcoset hroot_mem hg_prim hg_pow hs_pow hroot_gen
    have hup_map_eq : up.map (action b) = up := by rw [hup_map, horb_eq, ← hup_orbit]
    exact ⟨((2 * m_up : ℕ) : ℝ≥0∞) • Measure.count.restrict (orbit ∪ (action b '' orbit)), 2 * m_up,
      ⟨root, 2 * m_up, a₀, b₀, hab₀, ⟨hroot_ne, hroot_prim⟩, by omega, hpow_γ, hroot_a, hroot_b,
        (hdown_range (2 * m_up)).symm⟩,
      by rw [hup_map_eq, hup_orbit, horb_eq, union_self, Nat.cast_mul, Nat.cast_ofNat, two_mul,
        add_smul],
      by omega, hpow_γ, fun hmem ↦ absurd hmem hroot_mem,
      fun _ ↦ ⟨⟨m_up, two_mul m_up⟩, hup_map_eq⟩⟩

/-- Provider proof for `GE-S4-axes` (`GrassmannianYangyang.orientationCoverAxisCounting`). -/
theorem orientationCoverAxisCounting
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    [SecondCountableTopology (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    [ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    (h : SmoothMetric B M) (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) :
    let Cover := TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M
    letI : MeasurableSpace Cover := borel Cover
    letI : BorelSpace Cover := ⟨rfl⟩
    let projection := (orientationCover h).1
    let o := projection x
    let j := FundamentalGroup.map projection x
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ e : UniversalCover o ≃ₜ disk,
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
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : circle) (q : E),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        ∀ b : FundamentalGroup M o, b ∉ range j →
          (∀ a : FundamentalGroup M o, a ∈ range j ∨ ∃ γ : FundamentalGroup Cover x, a = b * j γ) →
          let upstreamBoundary := boundary.comp j
          let hhat := (orientationCover h).2.2.1
          ∀ (γ : FundamentalGroup Cover x) (up : Measure E),
            (closedCurveCurrent hhat x upstreamBoundary).1 γ up →
            ∃ down : Measure E,
              (closedCurveCurrent h o boundary).1 (j γ) down ∧
              down = up + up.map (action b) ∧
              ∃ (root : FundamentalGroup M o) (m : ℕ) (z : E),
                root ≠ 1 ∧ 0 < m ∧ (root ^ m = j γ ∨ root ^ m = (j γ)⁻¹) ∧
                (∀ δ : FundamentalGroup M o, action δ z = z ↔ ∃ n : ℤ, root ^ n = δ) ∧
                let orbit := range fun η : FundamentalGroup Cover x ↦ action (j η) z
                (root ∈ range j → Disjoint orbit (action b '' orbit)) ∧
                (root ∉ range j → Even m ∧ up.map (action b) = up) := by
  dsimp only
  let _ : MeasurableSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) := borel _
  let _ : BorelSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) := ⟨rfl⟩
  have _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  have _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  set o : M := (GrassmannianEquidistribution.OrientationLift.projection B M) x
  set j : FundamentalGroup (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) x →*
      FundamentalGroup M o :=
    FundamentalGroup.map (GrassmannianEquidistribution.OrientationLift.projection B M) x
  intro e he deck boundary action hdeck_int hdeck_bdy haction b hb hcoset γ up hup
  have hj_inj : Function.Injective j :=
    IsCoveringMap.map_injective (OrientationCover.isCoveringMap_proj 𝓘(ℝ, B) M) x
  obtain ⟨_, _, line, hline_val, hline_props, _, hray_props⟩ := GrassmannianYangyang.diskGeometry
  obtain ⟨act, hact_deck, hact_dist, hfree, hproper⟩ :=
    deck_action_on_disk_props h o e he deck hdeck_int
  have haction_mkE : ∀ (δ : FundamentalGroup M o) (a₁ b₁ : Circle) (h1 : a₁ ≠ b₁),
      action δ (mkE a₁ b₁ h1) = mkE (boundary δ a₁) (boundary δ b₁)
        (fun heq ↦ h1 ((boundary δ).injective heq)) := fun δ a₁ b₁ h1 ↦
    Subtype.ext (haction δ a₁ b₁ (mkE a₁ b₁ h1) rfl)
  rcases hup with ⟨g_up, m_up, a₀, b₀, hab₀, ⟨hg_ne, hg_prim⟩, hm_up_pos, hg_pow, hfa, hfb, hup_eq⟩
  obtain ⟨root, hroot_ne, hroot_a, hroot_b, hroot_prim, hroot_gen⟩ :=
    exists_cyclic_primitive_stabilizer deck boundary action act hact_deck hdeck_bdy haction_mkE
      hact_dist hfree hproper line hline_val (fun a u s t ↦ (hline_props a u).2.1 s t)
      (fun a u ↦ (hline_props a u).2.2.2.2.1) (fun a u ↦ (hline_props a u).2.2.2.2.2)
      (fun a r hr0 hrd w hlim ↦ (hray_props a r hr0 hrd).2 w hlim) hab₀
      (fun h1 ↦ hg_ne (hj_inj (h1.trans (map_one j).symm))) hfa hfb
  obtain ⟨down, m, hdown_cur, hdown_eq, hm_pos, hpow_γ, htwo, hone⟩ :=
    axisCounting_assemble hj_inj boundary action haction_mkE hb hcoset hab₀ hg_prim hm_up_pos
      hg_pow hfa hfb hroot_ne hroot_a hroot_b hroot_prim hroot_gen hup_eq
  exact ⟨down, hdown_cur, hdown_eq, root, m, mkE a₀ b₀ hab₀, hroot_ne, hm_pos, hpow_γ, hroot_gen,
    htwo, hone⟩

end OrbitCounting

end GrassmannianYangyang.Provider
