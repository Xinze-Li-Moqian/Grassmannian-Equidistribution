-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/AnalyticTransport.lean (last changed d40ad8a47, sha256 ed47e619c3acfec7eb5afc9db8af117b6d4bc298bce143b526b5dd45cffa7e8b).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.Transport

/-!
# A distributional transport equation with analytic coefficients
-/

@[expose] public section

noncomputable section

open Filter TopologicalSpace LineDeriv
open scoped Distributions Topology ContDiff

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- The equation Xu = 0 in a finite collection of constant directions,
with analytic coefficients. The real vector field is represented on Ω. -/
def SolvesAnalyticTransport {Ω : Opens E} (u : 𝓓'(Ω, ℂ)) (X : E → E) : Prop :=
  ∃ (n : ℕ) (v : Fin n → E) (a : Fin n → E → ℝ) (ha : ∀ i, AnalyticOnNhd ℝ (a i) Ω),
    (∀ x ∈ Ω, X x = ∑ i, a i x • v i) ∧
    (∑ i, Distribution.smulLeftCLMOfContDiffOn
      ((ha i).contDiffOn_of_completeSpace (n := ∞)) (∂_{v i} u)) = 0

theorem SolvesAnalyticTransport.smooth {Ω : Opens E} {u : 𝓓'(Ω, ℂ)} {X : E → E}
    (h : SolvesAnalyticTransport u X) : SolvesSmoothTransport u X := by
  obtain ⟨n, v, a, ha, he, hu⟩ := h
  exact ⟨n, v, a, fun i ↦ (ha i).contDiffOn_of_completeSpace, he, hu⟩

theorem SolvesAnalyticTransport.analyticOnNhd {Ω : Opens E} {X : E → E}
    {u : 𝓓'(Ω, ℂ)} (h : SolvesAnalyticTransport u X) : AnalyticOnNhd ℝ X Ω := by
  obtain ⟨n, v, a, ha, he, _⟩ := h
  intro x hx
  have hh : AnalyticAt ℝ (fun z ↦ ∑ i, a i z • v i) x :=
    Finset.analyticAt_fun_sum _ (fun i _ ↦ (ha i _ hx).smul analyticAt_const)
  exact hh.congr ((Ω.isOpen.eventually_mem hx).mono fun z hz ↦ (he z hz).symm)

end GrassmannianEquidistribution.Microlocal
