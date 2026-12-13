module

public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.SingularSupport
import TauCeti.Analysis.Distribution.Gluing

/-! # Evaluation of an analytic distribution germ -/

@[expose] public noncomputable section

open Filter Set TopologicalSpace MeasureTheory Distribution TestFunction
open scoped Distributions ContDiff Topology

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  {Ω : Opens E} {u : 𝓓'(Ω, ℂ)} {p : E}

open Classical in
/-- Value on the analytic locus. Values outside it will never be used. -/
def analyticValue (u : 𝓓'(Ω, ℂ)) (p : E) : ℂ :=
  if h : HasAnalyticRepresentative u p then h.choose_spec.2.2.2.choose p else 0

theorem HasAnalyticRepresentative.value_spec (h : HasAnalyticRepresentative u p) :
    ∃ V : Set E, IsOpen V ∧ p ∈ V ∧ V ⊆ Ω ∧ ∃ f : E → ℂ, ContinuousOn f V ∧
      (∀ φ : 𝓓(Ω, ℝ), tsupport φ ⊆ V → u φ = ∫ x, φ x • f x) ∧ analyticValue u p = f p := by
  have hs := h.choose_spec
  exact ⟨h.choose,hs.1,hs.2.1,hs.2.2.1,hs.2.2.2.choose,
    hs.2.2.2.choose_spec.1.continuousOn,hs.2.2.2.choose_spec.2,dite_eq_left h⟩

theorem HasAnalyticRepresentative.value_eq (h : HasAnalyticRepresentative u p)
    {V : Set E} (ho : IsOpen V) (hp : p ∈ V) {f : E → ℂ} (hf : ContinuousOn f V)
    (he : ∀ φ : 𝓓(Ω, ℝ), tsupport φ ⊆ V → u φ = ∫ x, φ x • f x) :
    analyticValue u p = f p := by
  obtain ⟨U,hu,hm,hs,g,hg,he',hv⟩ := h.value_spec
  refine hv.trans ((hu.inter ho).eqOn_of_integral_smul_eq (μ := volume) (Ω := Ω)
    (inter_subset_left.trans hs) (hg.mono inter_subset_left) (hf.mono inter_subset_right)
    (fun φ ht ↦ (he' φ (ht.trans inter_subset_left)).symm.trans
      (he φ (ht.trans inter_subset_right))) (show p ∈ U ∩ V from ⟨hm,hp⟩))

end GrassmannianEquidistribution.Microlocal

