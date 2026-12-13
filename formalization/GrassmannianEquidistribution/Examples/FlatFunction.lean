module

public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.SingularSupport
import TauCeti.Analysis.Distribution.Gluing

/-!
# Smooth and analytic wave front sets can differ

The function equal to exp(-1/x) for positive x and zero otherwise is
smooth but fails to be analytic at zero. The associated distribution
therefore tests the distinction between the two microlocal notions.
-/

public section

open Filter Set MeasureTheory TopologicalSpace Distribution
open scoped Distributions Topology ContDiff

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] {Ω : Opens E} {p : E}

/-- A continuous function that represents the distribution is analytic
at every point where an analytic representative exists. -/
theorem hasAnalyticRepresentative_ofFun_iff {f : E → ℂ} (hf : ContinuousOn f Ω)
    (hp : p ∈ Ω) : HasAnalyticRepresentative (ofFun Ω f volume ⊤) p ↔ AnalyticAt ℝ f p := by
  have hi := hf.locallyIntegrableOn (μ := volume) Ω.isOpen.measurableSet
  constructor
  · rintro ⟨V, ho, hpV, hs, g, hg, hu⟩
    have he : EqOn g f V :=
      ho.eqOn_of_integral_smul_eq (μ := volume) hs hg.continuousOn (hf.mono hs) fun φ hφ ↦
        (hu φ hφ).symm.trans (ofFun_apply hi)
    exact (hg p hpV).congr ((ho.eventually_mem hpV).mono fun _ hx ↦ he hx)
  · intro ha
    obtain ⟨V, hs, ho, hpV⟩ := mem_nhds_iff.mp
      (inter_mem (Ω.isOpen.mem_nhds hp) ha.eventually_analyticAt)
    exact ⟨V, ho, hpV, fun _ hx ↦ (hs hx).1, f, fun _ hx ↦ (hs hx).2,
      fun _ _ ↦ ofFun_apply hi⟩

/-- An explicit witness to strict inclusion. -/
theorem smooth_but_analytic_waveFront_nonempty :
    ∃ u : 𝓓'((⊤ : Opens ℝ), ℂ), u.waveFrontSet = ∅ ∧
      ∃ ξ : ℝ, (0, ξ) ∈ chartAnalyticWaveFrontSet u := by
  let f := fun x ↦ (expNegInvGlue x : ℂ)
  have hf : ContDiff ℝ ∞ f :=
    Complex.ofRealCLM.contDiff.comp expNegInvGlue.contDiff
  let u := ofFun (⊤ : Opens ℝ) f volume ⊤
  refine ⟨u, waveFrontSet_ofFun_eq_empty hf.contDiffOn, ?_⟩
  by_contra! h
  have hr := hasAnalyticRepresentative_of_no_waveFront (Set.mem_univ _) (u := u) h
  have ha := (hasAnalyticRepresentative_ofFun_iff hf.continuous.continuousOn
    (show (0 : ℝ) ∈ (⊤ : Opens ℝ) from trivial)).mp hr
  have hb : AnalyticAt ℝ (Complex.reCLM ∘ f) 0 :=
    (Complex.reCLM.analyticAt _).comp ha
  exact expNegInvGlue.not_analyticAt_zero hb

end GrassmannianEquidistribution.Microlocal
