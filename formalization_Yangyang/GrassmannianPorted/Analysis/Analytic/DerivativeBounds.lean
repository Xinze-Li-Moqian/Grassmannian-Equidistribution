-- Ported from formalization/GrassmannianEquidistribution/Analysis/Analytic/DerivativeBounds.lean (last changed d40ad8a47, sha256 7bebac2443ea58c99799791435d154154ef64350aa44a6fdbcb97a6507630400).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.Analytic.IteratedFDeriv

/-!
# Local factorial bounds from a real power series

The center of expansion is allowed to move. A uniform majorant comes from
the absolutely summable change-of-origin series at two positive radii.
-/

public section

open Filter Metric
open scoped Topology ENNReal NNReal

namespace GrassmannianEquidistribution.Microlocal

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

omit [CompleteSpace F] in
private theorem uniform_change_origin (p : FormalMultilinearSeries ℝ E F)
    {r s : ℝ≥0} (h : (r + s : ℝ≥0∞) < p.radius) :
    ∃ M : ℝ≥0, ∀ y : E, ‖y‖₊ ≤ r → ∀ k, ‖p.changeOrigin y k‖₊ * s ^ k ≤ M := by
  let b (k : ℕ) (t : Σ l : ℕ, {a : Finset (Fin (k + l)) // a.card = l}) :=
    ‖p (k + t.1)‖₊ * r ^ t.1
  have hr : (r : ℝ≥0∞) < p.radius := (le_add_right le_rfl).trans_lt h
  have hs : Summable (fun k : ℕ ↦ (∑' t, b k t) * s ^ k) := by
    simpa only [b, ← NNReal.tsum_mul_right] using
      (NNReal.summable_sigma.mp (p.changeOriginSeries_summable_aux₁ h)).2
  refine ⟨_, fun y hy k ↦ le_trans ?_ (hs.le_tsum k (fun _ _ ↦ zero_le))⟩
  have hy' : (‖y‖₊ : ℝ≥0∞) < p.radius := (ENNReal.coe_le_coe.mpr hy).trans_lt hr
  refine mul_le_mul_left (p.nnNorm_changeOrigin_le k hy' |>.trans ?_) _
  exact (p.changeOriginSeries_summable_aux₂ hy' k).tsum_le_tsum
    (fun _ ↦ by unfold b; gcongr) (p.changeOriginSeries_summable_aux₂ hr k)

private theorem norm_jet_of_series {p : FormalMultilinearSeries ℝ E F}
    {f : E → F} {x : E} {R : ℝ≥0∞} (h : HasFPowerSeriesOnBall f p x R) (n : ℕ) :
    ‖iteratedFDeriv ℝ n f x‖ ≤ n.factorial * ‖p n‖ := by
  apply ContinuousMultilinearMap.opNorm_le_bound (by positivity)
  intro v
  rw [h.iteratedFDeriv_eq_sum_of_completeSpace]
  calc
    _ ≤ ∑ _σ : Equiv.Perm (Fin n), ‖p n‖ * ∏ i, ‖v i‖ := by
      apply (norm_sum_le _ _).trans
      refine Finset.sum_le_sum fun σ _ ↦ ?_
      simpa only [Equiv.prod_comp σ (fun i ↦ ‖v i‖)] using
        (p n).le_opNorm (fun i ↦ v (σ i))
    _ = _ := by simp [Fintype.card_perm, mul_assoc]

/-- A real analytic germ has one factorial derivative estimate valid on
a whole neighborhood, uniformly in the order of differentiation. -/
theorem factorial_bound_of_analyticAt {f : E → F} {p : E} (h : AnalyticAt ℝ f p) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ᶠ x in 𝓝 p, ∀ j : ℕ,
      ‖iteratedFDeriv ℝ j f x‖ ≤ C * C ^ j * j.factorial := by
  obtain ⟨q, R, hq⟩ := h
  obtain ⟨r, hr, hrR⟩ := ENNReal.lt_iff_exists_nnreal_btwn.mp hq.r_pos
  obtain ⟨s, hs, hrs⟩ := ENNReal.lt_iff_exists_add_pos_lt.mp hrR
  obtain ⟨M, hM⟩ := uniform_change_origin q (hrs.trans_le hq.r_le)
  let C : ℝ := max 1 (max M (s : ℝ)⁻¹)
  have hC : 1 ≤ C := le_max_left _ _
  have hMC : (M : ℝ) ≤ C := (le_max_left _ _).trans (le_max_right _ _)
  have hsC : (s : ℝ)⁻¹ ≤ C := (le_max_right _ _).trans (le_max_right _ _)
  have hr' : 0 < (r : ℝ) := by exact_mod_cast hr
  have hs' : 0 < (s : ℝ) := by exact_mod_cast hs
  refine ⟨C, hC, ?_⟩
  filter_upwards [ball_mem_nhds p hr'] with x hx
  intro j
  have hxp : ‖x - p‖₊ ≤ r := by
    exact NNReal.coe_le_coe.mp (by simpa [dist_eq_norm] using (mem_ball.mp hx).le)
  have he := hq.changeOrigin ((ENNReal.coe_le_coe.mpr hxp).trans_lt hrR)
  rw [add_sub_cancel] at he
  have ht : ‖q.changeOrigin (x - p) j‖ * (s : ℝ) ^ j ≤ M := by
    exact_mod_cast hM (x - p) hxp j
  have hu : ‖q.changeOrigin (x - p) j‖ ≤ C * C ^ j := by
    calc
      _ ≤ (M : ℝ) / s ^ j := (le_div_iff₀ (by positivity)).mpr ht
      _ = (M : ℝ) * (s : ℝ)⁻¹ ^ j := by rw [div_eq_mul_inv, inv_pow]
      _ ≤ _ := by gcongr
  rw [mul_comm _ (j.factorial : ℝ)]
  exact (norm_jet_of_series he j).trans (mul_le_mul_of_nonneg_left hu (by positivity))

end GrassmannianEquidistribution.Microlocal
