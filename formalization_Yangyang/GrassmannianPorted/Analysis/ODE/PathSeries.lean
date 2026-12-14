-- Ported from formalization/GrassmannianEquidistribution/Analysis/ODE/PathSeries.lean (last changed d40ad8a47, sha256 1041d9062adf057e83c67c69f343e796da8101a7b6262bac367230885d07dd2a).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Analysis.Analytic.ContinuousMap

/-!
# Analytic superposition near a constant path

A power series at x acts on the Banach space of continuous paths by
pointwise application of its multilinear coefficients. The coefficient
norms do not increase. This is the analytic input to the local ODE argument.
-/

public section

noncomputable section

open Set Metric
open scoped NNReal ENNReal

namespace GrassmannianEquidistribution.Microlocal

variable {K E F : Type*} [TopologicalSpace K] [CompactSpace K]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

omit [CompactSpace K] [NormedSpace ℝ E] in
private theorem eval_update {n : ℕ} [DecidableEq (Fin n)]
    (m : Fin n → C(K, E)) (i : Fin n) (x : C(K, E)) (z : K) :
    (fun j ↦ Function.update m i x j z) = Function.update (fun j ↦ m j z) i (x z) := by
  funext j
  by_cases h : j = i <;> simp [h]

private def pointwise (K : Type*) [TopologicalSpace K] [CompactSpace K] {n : ℕ}
    (L : E [×n]→L[ℝ] F) : (Fin n → C(K, E)) →ₘₗ[ℝ] C(K, F) where
  toFun m := ⟨fun z ↦ L (fun j ↦ m j z), by fun_prop⟩
  map_update_add' m i x y := by
    ext z
    change L (fun j ↦ Function.update m i (x + y) j z) =
      L (fun j ↦ Function.update m i x j z) + L (fun j ↦ Function.update m i y j z)
    simp only [eval_update, add_apply, L.map_update_add]
  map_update_smul' m i c x := by
    ext z
    change L (fun j ↦ Function.update m i (c • x) j z) =
      c • L (fun j ↦ Function.update m i x j z)
    simp only [eval_update, smul_apply, L.map_update_smul]

private theorem norm_pointwise_le {n : ℕ} (L : E [×n]→L[ℝ] F) (m : Fin n → C(K, E)) :
    ‖pointwise K L m‖ ≤ ‖L‖ * ∏ i, ‖m i‖ := by
  apply (ContinuousMap.norm_le _ (by positivity)).mpr
  intro z
  refine (L.le_opNorm (fun i ↦ m i z)).trans ?_
  gcongr with i
  exact (m i).norm_coe_le_norm z

/-- The superposition operator is analytic at each constant path whose
value is a point of analyticity. No regularity outside this germ is used. -/
theorem analyticAt_path_comp [CompleteSpace F] {f : E → F} {x : E}
    (hf : AnalyticAt ℝ f x) (K : Type*) [TopologicalSpace K] [CompactSpace K] :
    AnalyticAt ℝ (fun g : C(K, E) ↦ ContinuousMap.mkD (fun z ↦ f (g z)) 0)
      (ContinuousMap.const K x) := by
  obtain ⟨p, r, hp⟩ := hf
  obtain ⟨s, hs, hr⟩ := ENNReal.lt_iff_exists_nnreal_btwn.mp hp.r_pos
  let q : FormalMultilinearSeries ℝ C(K, E) C(K, F) :=
    fun n ↦ (pointwise K (p n)).mkContinuous ‖p n‖ (norm_pointwise_le (p n))
  have hnorm (n : ℕ) : ‖q n‖ ≤ ‖p n‖ :=
    (pointwise K (p n)).mkContinuous_norm_le (norm_nonneg _) _
  obtain ⟨C, _, hC⟩ := p.norm_mul_pow_le_of_lt_radius (hr.trans_le hp.r_le)
  refine ⟨q, s, q.le_radius_of_bound C (fun n ↦
    (mul_le_mul_of_nonneg_right (hnorm n) (by positivity)).trans (hC n)), hs, ?_⟩
  intro g hg
  have hg' : ‖g‖ < (s : ℝ) := by simpa [Metric.mem_eball] using hg
  let w := ContinuousMap.const K x + g
  have hw (z : K) : ‖w z - x‖ ≤ (s : ℝ) := by
    simpa [w] using (g.norm_coe_le_norm z).trans hg'.le
  have hsum := hp.hasSum_compact w hr hw
  have hc : Continuous (fun z ↦ f (w z)) := by
    apply hp.continuousOn.comp_continuous w.continuous
    intro z
    rw [Metric.mem_eball, eDist_eq_eNorm_sub]
    exact lt_of_le_of_lt (by exact_mod_cast hw z) hr
  convert hsum using 1
  · funext n
    ext z
    change p n (fun _ ↦ g z) = p n (fun _ ↦ w z - x)
    simp [w]
  · ext z
    exact ContinuousMap.mkD_apply_of_continuous hc

end GrassmannianEquidistribution.Microlocal
