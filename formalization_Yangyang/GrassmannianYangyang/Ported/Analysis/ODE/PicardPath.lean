-- Ported from formalization/GrassmannianEquidistribution/Analysis/ODE/PicardPath.lean (last changed d40ad8a47, sha256 5bd4db2bff488ccf91467ffbdb8675f21705bc72a21fb2eacab983534877ddc3).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.ODE.PicardInverse

/-!
# Analytic endpoints of short trajectories

The endpoint formula is valid for either sign of the time step. The
trajectory only needs to stay in the ball where the inverse is defined.
-/

public section

noncomputable section

open Filter Set Metric
open scoped Topology

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {X : E → E} {x : E} {d : ℝ} {y : ℝ → E}

theorem picard_eq_of_trajectory
    (hy : ∀ s ∈ Icc (0 : ℝ) 1, HasDerivAt y (d • X (y s)) s)
    (hc : ∀ s ∈ Icc (0 : ℝ) 1, ContinuousAt X (y s)) :
    ∃ w : C(Icc (0 : ℝ) 1, E), (∀ u, w u = y u) ∧
      w - d • picardIntegral X w = ContinuousMap.const _ (y 0) := by
  have hh : ContinuousOn y (Icc (0 : ℝ) 1) :=
    fun s hs ↦ (hy s hs).continuousAt.continuousWithinAt
  let w : C(Icc (0 : ℝ) 1, E) := ⟨fun u ↦ y u, hh.domRestrict⟩
  have hx : Continuous (fun u ↦ X (w u)) := continuous_iff_continuousAt.mpr fun u ↦
    (show ContinuousAt X (w u) from hc u u.property).comp w.continuous.continuousAt
  refine ⟨w, fun _ ↦ rfl, ?_⟩
  ext u
  have hu : uIcc (0 : ℝ) u.val ⊆ Icc 0 1 := by
    rw [uIcc_of_le u.property.1]
    exact Icc_subset_Icc le_rfl u.property.2
  have hi : ContinuousOn (fun s ↦ d • X (y s)) (uIcc 0 u.val) :=
    fun s hs ↦ (continuousAt_const.smul ((hc s (hu hs)).comp
      (hy s (hu hs)).continuousAt)).continuousWithinAt
  have he := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun s hs ↦ hy s (hu hs)) hi.intervalIntegrable
  have herr : (∫ s in (0 : ℝ)..u.val,
      d • ContinuousMap.mkD (fun w' ↦ X (w w')) 0 (projIcc 0 1 zero_le_one s)) =
      ∫ s in (0 : ℝ)..u.val, d • X (y s) := by
    apply intervalIntegral.integral_congr
    intro s hs
    dsimp only
    rw [ContinuousMap.mkD_apply_of_continuous hx, projIcc_of_mem zero_le_one (hu hs)]
    rfl
  change y u.val - d • picardIntegral X w u = y 0
  rw [picardIntegral, ContinuousMap.unitIntervalIntegral_apply, ← intervalIntegral.integral_smul,
    herr, he, sub_sub_cancel]

/-- Uniform endpoint formula in a neighborhood of the constant path. -/
theorem analytic_endpoint_of_trajectory (hX : AnalyticAt ℝ X x) :
    ∃ (F : ℝ × E → E) (ε : ℝ), AnalyticAt ℝ F (0, x) ∧ 0 < ε ∧
      ∀ (d : ℝ) (y : ℝ → E), dist d 0 < ε →
      (∀ s ∈ Icc (0 : ℝ) 1, dist (y s) x < ε) →
      (∀ s ∈ Icc (0 : ℝ) 1, HasDerivAt y (d • X (y s)) s) →
      F (d, y 0) = y 1 := by
  obtain ⟨F, ha, he⟩ := analytic_picard_endpoint hX
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp he
  obtain ⟨r, hr, hc⟩ := Metric.mem_nhds_iff.mp hX.eventually_continuousAt
  refine ⟨F, min δ r, ha, lt_min hδ hr, fun d y h hy hv ↦ ?_⟩
  obtain ⟨w, hw, hp⟩ := picard_eq_of_trajectory hv (fun s hs ↦ hc (lt_min_iff.mp (hy s hs)).2)
  have hh : (d, w) ∈ ball (0, ContinuousMap.const _ x) δ := by
    rw [mem_ball, Prod.dist_eq, max_lt_iff]
    exact ⟨(lt_min_iff.mp h).1, (ContinuousMap.dist_lt_iff hδ).mpr fun u ↦
      (hw u).symm ▸ (lt_min_iff.mp (hy u u.property)).1⟩
  exact (hd hh _ hp).trans (hw _)

end GrassmannianEquidistribution.Microlocal
