module

public import GrassmannianEquidistribution.Dynamics.Iteration.Tangent
public import GrassmannianEquidistribution.Analysis.Calculus.FlatJet
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity

/-! # Uniform tangent-map estimates on the inverse-square-root scale -/

@[expose] public noncomputable section

open Filter Set Metric Function
open scoped Topology ContDiff

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

open Asymptotics

def radialScale (n : ℕ) : ℝ := (Real.sqrt n)⁻¹

theorem radialScale_pos {n : ℕ} (hn : 0 < n) : 0 < radialScale n := by
  unfold radialScale
  positivity

theorem radialScale_sq (n : ℕ) : radialScale n ^ 2 = (n : ℝ)⁻¹ := by
  rw [radialScale,inv_pow,Real.sq_sqrt (by positivity)]

theorem radialScale_zero : Tendsto radialScale atTop (𝓝 0) :=
  (Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop).inv_tendsto_atTop

theorem eventually_on_shrinking_ball {P : E → Prop} (h : ∀ᶠ x in 𝓝 0, P x) (R : ℝ) :
    ∀ᶠ n in atTop, ∀ x : E, ‖x‖ ≤ R → P (radialScale n • x) := by
  obtain ⟨r,hr,hb⟩ := Metric.eventually_nhds_iff.mp h
  have ht : Tendsto (fun n ↦ radialScale n * R) atTop (𝓝 0) := by
    simpa only [zero_mul] using radialScale_zero.mul_const R
  filter_upwards [ht.eventually (gt_mem_nhds hr),eventually_gt_atTop 0] with n hn hn'
  intro x hx
  have hp := radialScale_pos hn'
  apply hb
  rw [dist_zero_right,norm_smul,Real.norm_eq_abs,abs_of_pos hp]
  exact (mul_le_mul_of_nonneg_left hx hp.le).trans_lt hn

theorem scaled_tangent_error {F G : E → E} (h : FlatJetThree (F - G))
    (hd : ∀ᶠ x in 𝓝 0, ContDiffAt ℝ 3 F x ∧ ContDiffAt ℝ 3 G x)
    (R : ℝ) (hR : 0 < R) (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ z : E × E, ‖z‖ ≤ R →
      (n : ℝ) * dist (tangentStep (rescaled (radialScale n) F) z)
        (tangentStep (rescaled (radialScale n) G) z) ≤ ε := by
  let c := ε / R^3
  have hc : 0 < c := by unfold c; positivity
  obtain ⟨h₁,h₂⟩ := h.estimates (hd.mono fun _ hx ↦ hx.1.sub hx.2)
  have hp := eventually_on_shrinking_ball
    (hd.and ((h₁.def hc).and (h₂.def hc))) R
  filter_upwards [hp,eventually_gt_atTop 0] with n hstep hn
  rintro ⟨x,v⟩ hz
  obtain ⟨hx,hv⟩ : ‖x‖ ≤ R ∧ ‖v‖ ≤ R := max_le_iff.mp hz
  let s := radialScale n
  have hs : 0 < s := radialScale_pos hn
  have hsn : (n : ℝ) * s^2 = 1 := by
    unfold s
    rw [radialScale_sq,mul_inv_cancel₀ (by positivity)]
  obtain ⟨⟨hF,hG⟩,ha,hb⟩ := hstep x hx
  simp only [norm_pow,norm_norm] at ha hb
  have hf := hF.differentiableAt (by norm_num)
  have hg := hG.differentiableAt (by norm_num)
  have hxr : ‖s • x‖ ≤ s * R := by
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos hs]
    exact mul_le_mul_of_nonneg_left hx hs.le
  have ht : (n : ℝ) * (c * s^2 * R^3) = ε := by
    rw [show (n : ℝ) * (c * s^2 * R^3) = c * (n * s^2) * R^3 by ring,
      hsn,mul_one,div_mul_cancel₀ _ (by positivity)]
  refine le_trans (b := (n : ℝ) * (c * s^2 * R^3)) ?_ ht.le
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  rw [Prod.dist_eq]
  apply max_le
  · change dist (s⁻¹ • F (s • x)) (s⁻¹ • G (s • x)) ≤ _
    rw [dist_eq_norm_sub,← smul_sub,norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hs)]
    calc
      _ ≤ s⁻¹ * (c * (s * R)^3) :=
        mul_le_mul_of_nonneg_left (ha.trans
          (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) hxr _) hc.le))
          (inv_pos.mpr hs).le
      _ = c * s^2 * R^3 := by field_simp
  · change dist (fderiv ℝ (rescaled s F) x v) (fderiv ℝ (rescaled s G) x v) ≤ _
    rw [(rescaled_deriv hs.ne' hf).fderiv,(rescaled_deriv hs.ne' hg).fderiv,dist_eq_norm_sub]
    change ‖(fderiv ℝ F (s • x) - fderiv ℝ G (s • x)) v‖ ≤ _
    rw [← fderiv_sub hf hg]
    calc
      _ ≤ ‖fderiv ℝ (F - G) (s • x)‖ * ‖v‖ := ContinuousLinearMap.le_opNorm _ _
      _ ≤ c * (s * R)^2 * R :=
        mul_le_mul (hb.trans (mul_le_mul_of_nonneg_left
          (pow_le_pow_left₀ (norm_nonneg _) hxr _) hc.le)) hv (norm_nonneg _) (by positivity)
      _ = c * s^2 * R^3 := by ring

end GrassmannianEquidistribution

