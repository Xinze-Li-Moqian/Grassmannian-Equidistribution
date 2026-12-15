module

public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff

@[expose] public noncomputable section

open Set Filter
open scoped Topology ContDiff
namespace Grassmannian.Surfaces

/-- GE-X-abbondandoloMajer. Spectral splitting in the adapted maximum norm. -/
theorem externalStableGraph
    {A B : Type*} [NormedAddCommGroup A] [NormedSpace ℝ A] [CompleteSpace A]
    [NormedAddCommGroup B] [NormedSpace ℝ B] [CompleteSpace B]
    (k : WithTop ℕ∞) (hk : 1 ≤ k) (f : OpenPartialHomeomorph (A × B) (A × B))
    (h : (0:A × B) ∈ f.source) (h₀ : f 0 = 0) (hf : ContDiffOn ℝ k f f.source)
    (hi : ContDiffOn ℝ k f.symm f.target) (a : A ≃L[ℝ] A) (b : B ≃L[ℝ] B)
    (hd : ∀ p : A × B, fderiv ℝ f 0 p = (a p.1, b p.2))
    (ha : ‖a.toContinuousLinearMap‖ < 1) (hb : ‖b.symm.toContinuousLinearMap‖ < 1) :
    ∃ r₀ : ℝ, 0 < r₀ ∧ ∀ r : ℝ, r ∈ Ioc 0 r₀ → Metric.closedBall 0 r ⊆ f.source ∧
      ∃ w : A → B, ContDiffOn ℝ k w (Metric.closedBall 0 r) ∧ w 0 = 0 ∧ fderiv ℝ w 0 = 0 ∧
        ∀ p : A × B, (p.1 ∈ Metric.closedBall 0 r ∧ p.2 = w p.1) ↔
          (∀ n : ℕ, f^[n] p ∈ Metric.closedBall 0 r) ∧
            Tendsto (fun n : ℕ ↦ f^[n] p) atTop (𝓝 0) := by sorry

end Grassmannian.Surfaces
