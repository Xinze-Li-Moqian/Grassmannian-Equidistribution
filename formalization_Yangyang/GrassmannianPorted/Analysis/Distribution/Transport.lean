-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/Transport.lean (last changed d40ad8a47, sha256 8ae271810bb414b7b0eebb831e359199875fb1d1484c0354e95c448d462e4a57).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Analysis.Distribution.SmulLeft

/-!
# A distributional transport equation with smooth coefficients
-/

@[expose] public section

open Filter TopologicalSpace LineDeriv Distribution
open scoped Distributions Topology ContDiff

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

section

variable [FiniteDimensional ℝ E]

def SolvesSmoothTransport {Ω : Opens E} (u : 𝓓'(Ω, ℂ)) (X : E → E) : Prop :=
  ∃ (n : ℕ) (v : Fin n → E) (a : Fin n → E → ℝ) (ha : ∀ i, ContDiffOn ℝ ∞ (a i) Ω),
    (∀ x ∈ Ω, X x = ∑ i, a i x • v i) ∧
    (∑ i, smulLeftCLMOfContDiffOn (ha i) (∂_{v i} u)) = 0

end

section

variable {U : Opens E} {x : E} {u : 𝓓'(U, ℂ)} [FiniteDimensional ℝ E]

theorem SolvesSmoothTransport.differentiableAt {X : E → E} (h : SolvesSmoothTransport u X)
    (hx : x ∈ U) : DifferentiableAt ℝ X x := by
  obtain ⟨n, v, a, ha, he, _⟩ := h
  have hd (i : Fin n) := ((ha i).contDiffAt (U.isOpen.mem_nhds hx)).differentiableAt (by simp)
  have hh : DifferentiableAt ℝ (fun z ↦ ∑ i, a i z • v i) x := by fun_prop
  exact hh.congr_of_eventuallyEq ((U.isOpen.eventually_mem hx).mono he)

end

variable {ι : Type*} [Fintype ι] {Ω : Opens E} {u : 𝓓'(Ω, ℂ)}
  {v : ι → E} {a : ι → E → ℝ} {p : E} [FiniteDimensional ℝ E]

/-- A smooth multiplier equal to one near p globalizes all coefficients
at once. Multiplying the equation this way introduces no lower order terms. -/
theorem localize_transport (ha : ∀ i, ContDiffOn ℝ ∞ (a i) Ω)
    (hu : (∑ i, Distribution.smulLeftCLMOfContDiffOn (ha i) (∂_{v i} u)) = 0) (hp : p ∈ Ω) :
    ∃ (b : ι → E → ℝ) (hb : ∀ i, ContDiff ℝ ∞ (b i)), (∀ i, a i =ᶠ[𝓝 p] b i) ∧
      (∑ i, Distribution.smulLeftCLM (hb i) (∂_{v i} u)) = 0 := by
  obtain ⟨χ, hχ⟩ := TestFunction.exists_eventually_eq_one_nhds (n := ⊤) hp
  let b (i) := TestFunction.smulLeftCLMOfContDiffOn (ha i) χ
  have hb (i) : ContDiff ℝ ∞ (b i : E → ℝ) := (b i).contDiff
  have he (i) : a i =ᶠ[𝓝 p] (b i : E → ℝ) :=
    hχ.mono fun x hx ↦ by simp [b, hx]
  have hu' : (∑ i, Distribution.smulLeftCLM (hb i) (∂_{v i} u)) = 0 := by
    have h0 := congrArg (Distribution.smulLeftCLM χ.contDiff : 𝓓'(Ω, ℂ) →L[ℝ] 𝓓'(Ω, ℂ)) hu
    rw [map_sum, map_zero] at h0
    refine Eq.trans (Finset.sum_congr rfl fun i _ ↦ ?_) h0
    ext φ
    rw [Distribution.smulLeftCLM_apply, Distribution.smulLeftCLM_apply,
      Distribution.smulLeftCLMOfContDiffOn_apply]
    congr 1
    ext x
    simp [b, mul_assoc]
  exact ⟨fun i ↦ (b i : E → ℝ), hb, he, hu'⟩

end GrassmannianEquidistribution.Microlocal
