module

public import TauCeti.Analysis.Calculus.ContDiff.Differentiable
public import Mathlib.Analysis.Calculus.ContDiff.RCLike
public import Mathlib.Analysis.Calculus.ContDiff.Basic
public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Analysis.Calculus.Deriv.Prod
public import Mathlib.Analysis.Calculus.Deriv.Comp

/-! Uniform first-order control from a derivative in a local chart.
Use strict differentiability with both endpoints moving. -/

open Filter Topology
open scoped ContDiff
@[expose] public noncomputable section
namespace Grassmannian.NoWidth

variable {E V : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup V] [NormedSpace ℝ V]

def difference (F : ℝ × V → E) (q : ℝ × V) : E :=
  if q.1 = 0 then deriv (fun t ↦ F (t,q.2)) 0 else q.1⁻¹ • (F q - F (0,q.2))

theorem partial_hasDeriv {F : ℝ × V → E} {u : V} (h : DifferentiableAt ℝ F (0,u)) :
    HasDerivAt (fun t ↦ F (t,u)) (fderiv ℝ F (0,u) (1,0)) 0 :=
  h.hasFDerivAt.comp_hasDerivAt 0 ((hasDerivAt_id' (0:ℝ)).prodMk (hasDerivAt_const _ u))

private theorem strict_bound {F : ℝ × V → E} (h : ContDiffAt ℝ 1 F 0)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ q : ℝ × V in 𝓝 0, q.1 ≠ 0 →
      dist (q.1⁻¹ • (F q - F (0,q.2))) (fderiv ℝ F 0 (1,0)) < ε := by
  have hh := h.hasStrictFDerivAt (h.differentiableAt one_ne_zero).hasFDerivAt one_ne_zero
  have ht : Tendsto (fun p : ℝ × V ↦ (p,((0:ℝ),p.2))) (𝓝 0) (𝓝 (0,0)) :=
    tendsto_id.prodMk_nhds (tendsto_const_nhds.prodMk_nhds (continuous_snd.tendsto _))
  filter_upwards [ht.eventually (hh.isLittleO.def (half_pos hε))] with q hq hn
  let L := fderiv ℝ F 0
  change ‖F q - F (0,q.2) - L (q - (0,q.2))‖ ≤ ε / 2 * ‖q - (0,q.2)‖ at hq
  have he : q - (0,q.2) = q.1 • ((1,0) : ℝ × V) := by ext <;> simp
  have hm : ‖q - (0,q.2)‖ = ‖q.1‖ := by simp [he,Prod.norm_def]
  rw [hm,he,map_smul] at hq
  rw [dist_eq_norm, show q.1⁻¹ • (F q - F (0,q.2)) - L (1,0) =
      q.1⁻¹ • (F q - F (0,q.2) - q.1 • L (1,0)) by rw [smul_sub _ (F q - F (0,q.2)),inv_smul_smul₀ hn],
    norm_smul,norm_inv]
  apply lt_of_le_of_lt (mul_le_mul_of_nonneg_left hq (by positivity : 0 ≤ ‖q.1‖⁻¹))
  rw [mul_comm (ε / 2),← mul_assoc, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hn),one_mul]
  exact half_lt_self hε

theorem difference_cont {F : ℝ × V → E} (h : ContDiffAt ℝ 1 F 0) :
    ContinuousAt (difference F) 0 := by
  have ht : Tendsto (fun q : ℝ × V ↦ ((0:ℝ),q.2)) (𝓝 0) (𝓝 0) :=
    tendsto_const_nhds.prodMk_nhds (continuous_snd.tendsto _)
  have hc : ContinuousAt (fun q ↦ fderiv ℝ F q (1,0)) 0 :=
    (h.continuousAt_fderiv one_ne_zero).clm_apply continuousAt_const
  have hz : difference F 0 = fderiv ℝ F 0 (1,0) := by
    simp only [difference, Prod.fst_zero, Prod.snd_zero, ↓reduceIte]
    exact (partial_hasDeriv (u := (0:V)) (h.differentiableAt one_ne_zero)).deriv
  rw [Metric.continuousAt_iff']
  intro ε hε
  filter_upwards [strict_bound h hε,
    ht.eventually (h.eventually_differentiableAt le_rfl),
    ht.eventually (Metric.continuousAt_iff'.mp hc ε hε)] with q hne hq hq'
  rw [hz,difference]
  split
  · rwa [(partial_hasDeriv hq).deriv]
  · exact hne ‹_›

end Grassmannian.NoWidth
