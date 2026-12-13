module

public import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.BoundaryValue
import Mathlib.MeasureTheory.Measure.OpenPos
import Mathlib.Analysis.Calculus.Deriv.Prod

/-!
# From the conditional identity to a pointwise vertical inequality

Fubini first fixes the base point. Continuity in the angle then identifies
the two functions throughout the slice. Only after differentiating on that
slice do we extend the inequality to exceptional base points.
-/

@[expose] public noncomputable section

open Filter Set MeasureTheory TopologicalSpace ProbabilityTheory Real
open scoped Distributions ContDiff Topology

namespace GrassmannianEquidistribution
open Microlocal

local notation "Θ" => AddCircle (2 * π)

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {Ω : Opens E} {e : (B × ℝ) ≃L[ℝ] E}

open Distribution

variable {κ : Kernel B Θ} [IsMarkovKernel κ] {J K : Set Θ} {f : E → ℂ}

private theorem vertical_slices (he : MeasurePreserving e volume volume)
    (hJ : IsOpen J) (hK : IsCompact K) (hKJ : K ⊆ J)
    (ha : ∀ z ∈ Ω, (angleCoord e z : Θ) ∈ K)
    (hgap : ∀ᵐ x ∂volume, x ∈ baseCoord e '' (Ω : Set E) → ∀ᵐ φ ∂κ x, φ ∉ J)
    (hf : ContDiffOn ℝ 1 f Ω)
    (hf' : angularSeries Ω e (positiveCoefficients κ) = ofFun Ω f volume ⊤) :
    ∀ᵐ x ∂volume, ∀ t : ℝ, e (x, t) ∈ Ω →
      (fderiv ℝ f (e (x, t)) (e (0, 1))).im ≤ -(1 / 2) := by
  obtain ⟨hi, heq⟩ := angularIntegral_distribution_eq κ he hJ hK hKJ ha hgap
  have h := ofFun_injective (hf.continuousOn.locallyIntegrableOn Ω.isOpen.measurableSet)
    hi (hf'.symm.trans heq)
  have he' := he.quasiMeasurePreserving.ae (ae_imp_of_ae_restrict h)
  rw [Measure.volume_eq_prod] at he'
  filter_upwards [Measure.ae_ae_of_ae_prod he', hgap] with x hx hx' t htx
  have hbase : x ∈ baseCoord e '' (Ω : Set E) := ⟨e (x, t), htx, baseCoord_apply _ _ _⟩
  let U := {s : ℝ | e (x, s) ∈ Ω}
  have hU : IsOpen U := Ω.isOpen.preimage (show Continuous (fun s : ℝ ↦ e (x, s)) by fun_prop)
  let q (s : ℝ) := ∫ φ, radialHerglotz 1 ((s : Θ) - φ) ∂κ x
  have hh (s : ℝ) (hs : s ∈ U) : (s : Θ) ∈ J := by
    simpa only [angleCoord_apply] using hKJ (ha (e (x, s)) hs)
  have hc : ContinuousOn q U := fun s hs ↦
    (boundary_herglotz_derivative hJ (hx' hbase) (hh s hs)).2.continuousAt.continuousWithinAt
  have he₁ : EqOn (fun s ↦ f (e (x, s))) (fun s ↦ q s - 1) U := by
    refine Measure.eqOn_open_of_ae_eq (μ := volume) ?_ hU
      (hf.continuousOn.comp (by fun_prop) (fun _ h ↦ h)) (hc.sub continuousOn_const)
    apply (ae_restrict_iff' hU.measurableSet).mpr
    filter_upwards [hx] with s hs hsu
    have e' : f (e (x, s)) = angularIntegral κ e 1 (e (x, s)) := hs hsu
    simpa only [angularIntegral, baseCoord_apply, angleCoord_apply, q] using e'
  have hp : HasDerivAt (fun s : ℝ ↦ e (x, s)) (e (0, 1)) t :=
    e.hasFDerivAt.comp_hasDerivAt t ((hasDerivAt_const t x).prodMk (hasDerivAt_id' t))
  have hdiff := ((hf.differentiableOn one_ne_zero _ htx).differentiableAt
    (Ω.isOpen.mem_nhds htx)).hasFDerivAt
  have hd : HasDerivAt (fun s ↦ f (e (x, s))) (fderiv ℝ f (e (x, t)) (e (0, 1))) t :=
    hdiff.comp_hasDerivAt t hp
  have hg : (fun s ↦ f (e (x, s))) =ᶠ[𝓝 t] (fun s ↦ q s - 1) :=
    Filter.Eventually.mono (hU.mem_nhds (show t ∈ U from htx)) fun _ hs ↦ he₁ hs
  rw [← hd.deriv, hg.deriv_eq, deriv_sub_const]
  exact im_herglotz_derivative_le hJ (hx' hbase) (hh t htx)

/-- The local form of `eq:gap` for a smooth representative of F−1.
There is no exceptional set of directions in the conclusion. -/
theorem vertical_im_le_on_gap (he : MeasurePreserving e volume volume)
    (hJ : IsOpen J) (hK : IsCompact K) (hKJ : K ⊆ J)
    (ha : ∀ z ∈ Ω, (angleCoord e z : Θ) ∈ K)
    (hgap : ∀ᵐ x ∂volume, x ∈ baseCoord e '' (Ω : Set E) → ∀ᵐ φ ∂κ x, φ ∉ J)
    (hf : ContDiffOn ℝ 1 f Ω)
    (hf' : angularSeries Ω e (positiveCoefficients κ) = ofFun Ω f volume ⊤)
    (z : E) (hz : z ∈ Ω) :
    (fderiv ℝ f z (e (0, 1))).im ≤ -(1 / 2) := by
  obtain ⟨⟨x, t⟩, rfl⟩ := e.surjective z
  let U := {y : B | e (y, t) ∈ Ω}
  let q (y : B) := (fderiv ℝ f (e (y, t)) (e (0, 1))).im
  have hc : Continuous (fun y ↦ e (y, t)) := by fun_prop
  have hU : IsOpen U := Ω.isOpen.preimage hc
  have hq : ContinuousOn q U :=
    (Complex.continuous_im.comp_continuousOn
      ((hf.continuousOn_fderiv_of_isOpen Ω.isOpen le_rfl).clm_apply
        (continuousOn_const (c := e (0, 1))))).comp hc.continuousOn (fun _ h ↦ h)
  have heq : EqOn (fun y ↦ min (q y) (-(1/2))) q U := by
    apply Measure.eqOn_open_of_ae_eq (μ := volume) _ hU (continuous_min.comp_continuousOn (hq.prodMk continuousOn_const)) hq
    apply (ae_restrict_iff' hU.measurableSet).mpr
    exact (vertical_slices he hJ hK hKJ ha hgap hf hf').mono fun y hy hyu ↦ min_eq_left (hy t hyu)
  exact min_eq_left_iff.mp (heq (show x ∈ U from hz))

end GrassmannianEquidistribution
