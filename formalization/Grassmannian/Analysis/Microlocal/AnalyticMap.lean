module

public import Grassmannian.Analysis.Microlocal.AnalyticWaveFront
public import Grassmannian.Analysis.Microlocal.Analytic.Pullback
import TauCeti.Analysis.Calculus.FDeriv.Equiv

/-!
# Forward transport of analytic singularities

Only the analytic germ of the forward map is used. The inverse need only be smooth.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace TestFunction Distribution MeasureTheory
open scoped Distributions ContDiff Topology InnerProduct RealInnerProductSpace
open Grassmannian.Microlocal

namespace Grassmannian.Surfaces

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- Forward covariance of `analyticWaveFront` under a local pullback identity. -/
theorem mem_analyticWaveFront_of_pullback {Ω U Ω' : Opens E} {u : 𝓓'(Ω, ℂ)} {w : 𝓓'(Ω', ℂ)}
    {e : OpenPartialHomeomorph E E} {he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source}
    {hi : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target} {hs : (U : Set E) ⊆ e.source}
    {hm : MapsTo e U Ω'} (hU : U ≤ Ω) {p ξ : E} (hp : p ∈ U) (ha : AnalyticAt ℝ e p)
    (h : (restrictCLM u : 𝓓'(U, ℂ)) = compCLMOfOpenPartialHomeomorph e he hi hs hm w)
    (hu : (p, ξ) ∈ analyticWaveFront u) :
    (e p, ((fderiv ℝ e.symm (e p))†) ξ) ∈ analyticWaveFront w := by
  refine ⟨hm hp, fun hz ↦ hu.2.1 ?_, fun hr ↦ hu.2.2 ?_⟩
  · have hinv := e.adjoint_fderiv_apply_adjoint_fderiv_symm_apply_of_contDiffOn
      he hi (by simp) (hs hp) ξ
    change ((fderiv ℝ e.symm (e p))†) ξ = 0 at hz
    rw [hz, map_zero] at hinv
    exact hinv.symm
  · have hcut := IsAnalyticDirection.pullback_cutoffs he hi hs hm hp ha hr
    rw [← h] at hcut
    exact (HasAnalyticCutoffs.of_restrict hU hcut).isAnalyticDirection hu.1

end Grassmannian.Surfaces
