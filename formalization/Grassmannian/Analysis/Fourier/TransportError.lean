module

public import Grassmannian.Analysis.Fourier.WeakInvariance
public import Mathlib.MeasureTheory.Integral.Prod

/-!
# Smooth transport error

An inhomogeneous transport equation with smooth source intertwines
the values on two translated tests up to a smooth density. Its sign
comes from moving the translation onto the source in the integral.
-/

@[expose] public noncomputable section

open Bundle Filter Set MeasureTheory
open scoped ContDiff Manifold Topology Interval

namespace Grassmannian.Surface

private theorem integrable_on_slab {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [MeasurableSpace Y] [BorelSpace Y] [SecondCountableTopology Y]
    (μ : Measure Y) [IsFiniteMeasure μ] {a : ℝ → Y → ℂ}
    (ha : Continuous (Function.uncurry a)) (T : ℝ) :
    Integrable (Function.uncurry a) ((volume.restrict (Set.uIoc 0 T)).prod μ) := by
  have h : IntegrableOn (Function.uncurry a) (uIcc 0 T ×ˢ univ) (volume.prod μ) :=
    ha.continuousOn.integrableOn_compact (isCompact_uIcc.prod isCompact_univ)
  have h' := h.mono_set (Set.prod_mono uIoc_subset_uIcc Subset.rfl)
  rw [IntegrableOn,← Measure.prod_restrict,Measure.restrict_univ] at h'
  exact h'

/-- Move a finite time average to the other factor in a bilinear integral. -/
theorem integrate_adjoint_flow {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [MeasurableSpace Y] [BorelSpace Y] [SecondCountableTopology Y]
    (φ : Flow ℝ Y) {μ : Measure Y} [IsFiniteMeasure μ] (hi : ∀ s, μ.map (φ s) = μ)
    {r f : Y → ℂ} (hr : Continuous r) (hf : Continuous f) (T : ℝ) :
    (∫ z, r z * (∫ t in (0:ℝ)..T, f (φ t z)) ∂μ) =
      ∫ z, (∫ t in (0:ℝ)..T, r (φ (-t) z)) * f z ∂μ := by
  let a := fun (t : ℝ) z ↦ r z * f (φ t z)
  let b := fun (t : ℝ) z ↦ r (φ (-t) z) * f z
  have ha : Continuous (Function.uncurry a) :=
    (hr.comp continuous_snd).mul (hf.comp φ.cont')
  have hb : Continuous (Function.uncurry b) :=
    (hr.comp (φ.continuous continuous_fst.neg continuous_snd)).mul (hf.comp continuous_snd)
  have he (t : ℝ) : (∫ z, a t z ∂μ) = ∫ z, b t z ∂μ := by
    have hbt : Continuous (b t) :=
      (hr.comp (φ.continuous_toFun (-t))).mul hf
    calc
      _ = ∫ z, b t (φ t z) ∂μ := by
        simp only [a,b,← φ.map_add,neg_add_cancel, Flow.map_zero_apply]
      _ = _ := by
        rw [← integral_map (φ.continuous_toFun t).measurable.aemeasurable
          hbt.aestronglyMeasurable, hi]
  have e := congrArg (fun j : ℝ → ℂ ↦ ∫ t in (0:ℝ)..T, j t) (funext he)
  rw [intervalIntegral_integral_swap (integrable_on_slab μ ha T),
      intervalIntegral_integral_swap (integrable_on_slab μ hb T)] at e
  simpa only [a,b,intervalIntegral.integral_const_mul,intervalIntegral.integral_mul_const] using e

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [CompactSpace M] [T2Space M]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}

local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

variable [MeasurableSpace (UnitTangent 𝓘(ℝ,B) M)] [BorelSpace (UnitTangent 𝓘(ℝ,B) M)]
  [SecondCountableTopology (UnitTangent 𝓘(ℝ,B) M)]
  {m : Measure (UnitTangent 𝓘(ℝ,B) M)} [IsFiniteMeasure m]
  {u : (UnitTangent 𝓘(ℝ,B) M → ℂ) → ℂ} {r : UnitTangent 𝓘(ℝ,B) M → ℂ}

private theorem reverse_time_average (j : ℝ → ℂ) (T : ℝ) :
    (∫ t in (0 : ℝ)..T, j (-t)) = (-1 : ℂ) * (∫ t in (0 : ℝ)..(-T), j t) := by
  rw [intervalIntegral.integral_comp_neg j,neg_zero,neg_one_mul,intervalIntegral.integral_symm]

/-- An error smooth in space can be integrated over each fixed time interval. -/
theorem IsDistribution.translate_mod_smooth (hu : IsDistribution o u)
    (hi : ∀ t : ℝ, m.map (Φ t) = m) (hr : SmoothTest o r)
    (hX : ∀ f, SmoothTest o f → u (flowDerivative f) = functionPairing m r f) (T : ℝ) :
    ∃ a, SmoothTest o a ∧ ∀ f, SmoothTest o f →
      u (fun z ↦ f (Φ T z)) - u f = functionPairing m a f := by
  have := UnitTangent.compactSpace 𝓘(ℝ,B) M
  let a := fun z ↦ ∫ t in (0:ℝ)..T, r (Φ (-t) z)
  have ha : SmoothTest o a := by
    have he : a = fun z ↦ (-1 : ℂ) * (∫ t in (0:ℝ)..(-T), r (Φ t z)) := by
      funext z
      exact reverse_time_average (fun t ↦ r (Φ t z)) T
    have htr := hr.integral_translate (-T)
    have hprod := (smoothTest_const (o := o) (-1 : ℂ)).mul htr
    exact he.symm ▸ hprod
  refine ⟨a,ha,fun f hf ↦ ?_⟩
  have h := hX _ (hf.integral_translate T)
  rw [flowDerivative_integral_translate hf] at h
  have he : (fun z ↦ f (Φ T z) - f z) =
      fun z ↦ f (Φ T z) + (-1:ℂ) * f z := by funext z; ring
  rw [he,hu.1 _ _ (hf.translate T) ((smoothTest_const (-1)).mul hf),
    hu.2.1 _ _ hf,neg_one_mul,← sub_eq_add_neg] at h
  exact h.trans (integrate_adjoint_flow Φ hi hr.continuous hf.continuous T)

end Grassmannian.Surface

