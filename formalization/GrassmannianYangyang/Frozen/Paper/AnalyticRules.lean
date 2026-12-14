module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.SingularSupport
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.ChangeOfVariables
import GrassmannianYangyang.Provider.Paper.AnalyticRules

@[expose] public noncomputable section

open Set TopologicalSpace Distribution MeasureTheory
open scoped Distributions ContDiff Topology InnerProduct RealInnerProductSpace
open GrassmannianEquidistribution.Microlocal
namespace GrassmannianYangyang

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {Ω : Opens E} (u : 𝓓'(Ω, ℂ))

/-- GE-L2.9. All chart rules including arbitrary finite-order operators. -/
theorem analyticRules [MeasurableSpace E] [BorelSpace E] :
    ((∀ p ξ : E, p ∈ Ω → ξ ≠ 0 →
      ((p, ξ) ∉ analyticWaveFront u ↔ IsAnalyticDirection u p ξ)) ∧
    ∀ p : E, p ∈ Ω → (∀ ξ : E, (p, ξ) ∉ analyticWaveFront u) →
      HasAnalyticRepresentative u p) ∧
    (∀ (U Ω' : Opens E) (w : 𝓓'(Ω', ℂ)) (e : OpenPartialHomeomorph E E)
      (he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source) (hi : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target)
      (hs : (U : Set E) ⊆ e.source) (hm : MapsTo e U Ω'), U ≤ Ω →
      (restrictCLM u : 𝓓'(U, ℂ)) = compCLMOfOpenPartialHomeomorph e he hi hs hm w →
      ∀ p ξ : E, p ∈ U → AnalyticAt ℝ e p → AnalyticAt ℝ e.symm (e p) →
        ((p, ξ) ∈ analyticWaveFront u ↔
          (e p, ((fderiv ℝ e.symm (e p))†) ξ) ∈ analyticWaveFront w)) ∧
    ∀ (m n : ℕ) (a : Fin n → E → ℂ) (v : Fin n → List E),
      (∀ i : Fin n, AnalyticOnNhd ℝ (a i) Ω ∧ (v i).length ≤ m) →
      (∀ φ : 𝓓(Ω, ℂ), ∃ ψ : Fin n → 𝓓(Ω, ℂ),
        (∀ i : Fin n, ⇑(ψ i) = (v i).foldl
          (fun f d x ↦ -fderiv ℝ f x d) (fun x ↦ a i x * φ x)) ∧
        ∑ i, u.complexPairing (ψ i) = 0) →
      ∀ p ξ : E, (p, ξ) ∈ analyticWaveFront u →
        ∑ i, (if (v i).length = m then a i p *
          ((v i).map (fun d ↦ Complex.I * (⟪ξ,d⟫ : ℂ))).prod else 0) = 0 :=
  Provider.analyticRules u

end GrassmannianYangyang
