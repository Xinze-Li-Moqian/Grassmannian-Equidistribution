module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront

@[expose] public noncomputable section

open Set Filter Module TopologicalSpace
open scoped ContDiff RealInnerProductSpace Distributions Topology Manifold
namespace GrassmannianYangyang

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- Analytic operator rule in each chart, in words of constant directions. -/
theorem externalWaveOperator (U : Opens E) (u w : 𝓓'(U, ℂ))
    (m n : ℕ) (a : Fin n → E → ℂ) (v : Fin n → List E)
    (ha : ∀ i : Fin n, AnalyticOnNhd ℝ (a i) U ∧ (v i).length ≤ m)
    (hw : ∀ φ : 𝓓(U, ℂ), ∃ ψ : Fin n → 𝓓(U, ℂ),
      (∀ i : Fin n, ⇑(ψ i) = (v i).foldl
        (fun f d x ↦ -fderiv ℝ f x d) (fun x ↦ a i x * φ x)) ∧
      w.complexPairing φ = ∑ i, u.complexPairing (ψ i)) :
    ∀ p ξ : E, (p, ξ) ∈ analyticWaveFront u →
      (p, ξ) ∈ analyticWaveFront w ∨
      ∑ i, (if (v i).length = m then a i p *
        ((v i).map (fun d ↦ Complex.I * (⟪ξ,d⟫ : ℂ))).prod else 0) = 0 := by sorry

end GrassmannianYangyang
