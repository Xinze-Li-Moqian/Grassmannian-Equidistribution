-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/PhaseDirection.lean (last changed d40ad8a472, sha256 525840d5c5e424980ce7b790d60af5d7594755f2d08151966b97f8c5beca3498).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.WaveFrontSet.Analytic.Symbol
public import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.Calculus

/-!
# Choosing directions for analytic nonstationary phase

For a frequency pair (ζ,η) the phase is ⟪f(x),ζ⟫ - ⟪x,η⟫. On a compact
set of normalized pairs away from stationarity we choose a direction v
and the reciprocal of the directional derivative. The direction may
depend on the pair. The spatial neighborhood and bounds do not.
-/

@[expose] public section

noncomputable section

open Filter Set
open scoped Topology InnerProduct RealInnerProductSpace ContDiff

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {f : E → E} {p : E}

/-- Directional derivative of the change-of-variables phase. -/
def phaseSlope (f : E → E) (v : E) (z : E × (E × E)) : ℝ :=
  ⟪fderiv ℝ f z.1 v, z.2.1⟫ - ⟪v, z.2.2⟫

private theorem slope_regular (hf : ContDiff ℝ ∞ f) (ha : AnalyticAt ℝ f p)
    (v : E) (q : E × E) :
    ContDiff ℝ ∞ (phaseSlope f v) ∧ AnalyticAt ℝ (phaseSlope f v) (p, q) := by
  let A : (E →L[ℝ] E) →L[ℝ] E := ContinuousLinearMap.apply ℝ E v
  have hd : ContDiff ℝ ∞ (fderiv ℝ f) := hf.fderiv_right (by simp)
  have hdv : AnalyticAt ℝ (fun z : E × (E × E) ↦ fderiv ℝ f z.1 v) (p, q) := by
    change AnalyticAt ℝ (A ∘ fderiv ℝ f ∘ Prod.fst) (p, q)
    exact (A.analyticAt _).comp (ha.fderiv.comp analyticAt_fst)
  constructor
  · unfold phaseSlope
    exact (((hd.comp contDiff_fst).clm_apply contDiff_const).inner ℝ
      (contDiff_fst.comp contDiff_snd)).sub
        ((innerSL ℝ v).contDiff.comp (contDiff_snd.comp contDiff_snd))
  · exact (((innerSL ℝ).analyticAt_bilinear _).comp₂ hdv
      (analyticAt_fst.comp analyticAt_snd)).sub
        (((innerSL ℝ v).analyticAt _).comp (analyticAt_snd.comp analyticAt_snd))

/-- The amplitude used in a directional integration by parts. -/
def HasPhaseDirection (f : E → E) (U : Set E) (C : ℝ) (q : E × E) : Prop :=
  ∃ (v : E) (g : E → ℝ), ‖v‖ ≤ C ∧ ContDiff ℝ ∞ g ∧ ∀ x ∈ U,
    phaseSlope f v (x, q) * g x = 1 ∧
    ∀ j : ℕ, ‖iteratedFDeriv ℝ j g x‖ ≤ C * C ^ j * j.factorial

omit [FiniteDimensional ℝ E] in
private theorem HasPhaseDirection.mono {U U' : Set E} {C D : ℝ} {q : E × E}
    (h : HasPhaseDirection f U C q) (hu : U' ⊆ U) (hcd : C ≤ D) :
    HasPhaseDirection f U' D q := by
  obtain ⟨v, g, hv, hg, h⟩ := h
  have hc := (norm_nonneg v).trans hv
  have hd := hc.trans hcd
  refine ⟨v, g, hv.trans hcd, hg, fun x hx ↦ ⟨(h x (hu hx)).1, fun j ↦ ?_⟩⟩
  exact ((h x (hu hx)).2 j).trans (by gcongr)

private theorem local_direction (hf : ContDiff ℝ ∞ f) (ha : AnalyticAt ℝ f p)
    {q : E × E} (hne : ((fderiv ℝ f p)†) q.1 - q.2 ≠ 0) :
    ∃ W ∈ 𝓝 q, ∃ U ∈ 𝓝 p, ∃ C : ℝ, 1 ≤ C ∧ ∀ w ∈ W, HasPhaseDirection f U C w := by
  let v := ((fderiv ℝ f p)†) q.1 - q.2
  have hn : phaseSlope f v (p, q) ≠ 0 := by
    change ⟪fderiv ℝ f p v, q.1⟫ - ⟪v, q.2⟫ ≠ 0
    rw [← ContinuousLinearMap.adjoint_inner_right, ← inner_sub_right]
    exact (inner_self_eq_zero.not.mpr hne)
  obtain ⟨hd, hat⟩ := slope_regular hf ha v q
  obtain ⟨g, hg, hga, hgi⟩ := smooth_reciprocal hn
  let b := g ∘ phaseSlope f v
  have hb : ContDiff ℝ ∞ b := hg.comp hd
  obtain ⟨A, hA, h⟩ := factorial_bound_of_analyticAt (hga.comp hat)
  obtain ⟨U, hU, W, hW, hh⟩ := mem_nhds_prod_iff.mp
    (h.and (hat.continuousAt.eventually hgi))
  refine ⟨W, hW, U, hU, max A ‖v‖, hA.trans (le_max_left _ _), fun w hw ↦
    ⟨v, fun x ↦ b (x, w), le_max_right _ _, hb.comp (contDiff_id.prodMk contDiff_const),
      fun x hx ↦ ?_⟩⟩
  obtain ⟨hnorm, hid⟩ := hh (show (x, w) ∈ U ×ˢ W from ⟨hx, hw⟩)
  refine ⟨hid, fun j ↦ ((slice_bound hb x w j).trans (hnorm j)).trans ?_⟩
  have := zero_le_one.trans hA
  have hle : A ≤ max A ‖v‖ := le_max_left _ _
  gcongr

/-- Compactness makes the integration-by-parts constants uniform in direction. -/
theorem uniform_phase_direction (hf : ContDiff ℝ ∞ f) (ha : AnalyticAt ℝ f p)
    {Q : Set (E × E)} (hQ : IsCompact Q) (hne : ∀ q ∈ Q, ((fderiv ℝ f p)†) q.1 - q.2 ≠ 0) :
    ∃ U ∈ 𝓝 p, ∃ C : ℝ, 1 ≤ C ∧ ∀ q ∈ Q, HasPhaseDirection f U C q := by
  refine hQ.induction_on ?_ ?_ ?_ ?_
  · exact ⟨univ, univ_mem, 1, le_rfl, by simp⟩
  · rintro s t h ⟨U, hU, C, hC, hh⟩
    exact ⟨U, hU, C, hC, fun q hq ↦ hh q (h hq)⟩
  · rintro s t ⟨U, hU, C, hC, h⟩ ⟨V, hV, D, _, h'⟩
    refine ⟨U ∩ V, inter_mem hU hV, max C D, hC.trans (le_max_left _ _), ?_⟩
    rintro q (hq | hq)
    · exact (h q hq).mono inter_subset_left (le_max_left _ _)
    · exact (h' q hq).mono inter_subset_right (le_max_right _ _)
  · intro q hq
    obtain ⟨W, hW, h⟩ := local_direction hf ha (hne q hq)
    exact ⟨W, mem_nhdsWithin_of_mem_nhds hW, h⟩

/-- Remove the normalization. The multiplier now makes the directional
derivative equal to the norm of the pair (the product uses the max norm).
At the vertex the identity is trivial. -/
theorem separated_phase_direction (hf : ContDiff ℝ ∞ f) (ha : AnalyticAt ℝ f p)
    {c : ℝ} (hc : 0 < c) :
    ∃ U ∈ 𝓝 p, ∃ C : ℝ, 1 ≤ C ∧ ∀ ζ η : E,
      c * (‖η‖ + ‖ζ‖) ≤ ‖((fderiv ℝ f p)†) ζ - η‖ →
      ∃ (v : E) (g : E → ℝ), ‖v‖ ≤ C ∧ ContDiff ℝ ∞ g ∧ ∀ x ∈ U,
        phaseSlope f v (x, ζ, η) * g x = ‖(ζ, η)‖ ∧
        ∀ j : ℕ, ‖iteratedFDeriv ℝ j g x‖ ≤ C * C ^ j * j.factorial := by
  let B := (fderiv ℝ f p)†
  let Q : Set (E × E) := Metric.sphere 0 1 ∩ {q | c ≤ ‖B q.1 - q.2‖}
  have hQ : IsCompact Q := (isCompact_sphere _ _).inter_right (isClosed_le
    continuous_const (((B.continuous.comp continuous_fst).sub continuous_snd).norm))
  have hn (q : E × E) (hq : q ∈ Q) : B q.1 - q.2 ≠ 0 :=
    norm_pos_iff.mp (hc.trans_le hq.2)
  obtain ⟨U, hU, C, hC, h⟩ := uniform_phase_direction hf ha hQ hn
  refine ⟨U, hU, C, hC, fun ζ η hsep ↦ ?_⟩
  let r := ‖(ζ, η)‖
  have hC' := zero_le_one.trans hC
  by_cases h0 : (ζ, η) = (0 : E × E)
  · refine ⟨0, 0, by simpa using hC', contDiff_const, fun x _ ↦ ⟨?_, ?_⟩⟩
    · simp [h0]
    · intro j
      rw [iteratedFDeriv_zero, Pi.zero_apply, norm_zero]
      positivity
  have hr : 0 < r := norm_pos_iff.mpr h0
  have ht : r ≤ ‖η‖ + ‖ζ‖ := by
    rw [show r = max ‖ζ‖ ‖η‖ from Prod.norm_def _]
    exact max_le (le_add_of_nonneg_left (norm_nonneg _)) (le_add_of_nonneg_right (norm_nonneg _))
  have hu : r⁻¹ • (ζ, η) ∈ Q := by
    constructor
    · rw [Metric.mem_sphere, dist_zero_right, norm_smul, Real.norm_eq_abs,
        abs_of_pos (inv_pos.mpr hr)]
      exact inv_mul_cancel₀ hr.ne'
    · change c ≤ ‖B (r⁻¹ • ζ) - r⁻¹ • η‖
      rw [map_smul, ← smul_sub, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hr),
        le_inv_mul_iff₀ hr, mul_comm]
      exact (mul_le_mul_of_nonneg_left ht hc.le).trans hsep
  obtain ⟨v, g, hv, hg, hdir⟩ := h _ hu
  refine ⟨v, g, hv, hg, fun x hx ↦ ⟨?_, (hdir x hx).2⟩⟩
  have hz := (hdir x hx).1
  simp only [phaseSlope, Prod.smul_fst, Prod.smul_snd, real_inner_smul_right,
    ← mul_sub, mul_assoc] at hz
  have hmul := congrArg (r * ·) hz
  rw [mul_inv_cancel_left₀ hr.ne', mul_one] at hmul
  exact hmul

end GrassmannianEquidistribution.Microlocal
