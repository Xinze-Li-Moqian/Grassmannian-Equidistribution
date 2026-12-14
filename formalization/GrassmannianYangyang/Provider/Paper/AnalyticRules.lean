module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianYangyang.Frozen.Paper.AnalyticLocal
public import GrassmannianYangyang.Frozen.Paper.AnalyticMap
import GrassmannianYangyang.Frozen.Paper.ExternalWaveOperator

/-!
# Provider for `GE-L2.9`: Analytic wavefront set rules

Assembles the local cutoff criterion and analytic regularity (`GE-S2-WF-local`), pullback
covariance under local analytic diffeomorphisms (`GE-S2-WF-map`), and the characteristic-set
inclusion for homogeneous analytic linear differential equations (`GE-X-swOperator`, eliminating
the zero right-hand side by showing that the zero distribution has empty analytic wavefront).
-/

@[expose] public noncomputable section

open Set TopologicalSpace Distribution MeasureTheory TestFunction
open scoped Distributions ContDiff Topology InnerProduct RealInnerProductSpace
open GrassmannianEquidistribution.Microlocal

namespace GrassmannianYangyang.Provider

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  {Ω : Opens E} (u : 𝓓'(Ω, ℂ))

/-- The zero distribution has empty analytic wavefront set: the constant zero sequence on a
compact neighborhood of `p` inside `Ω` witnesses `IsAnalyticDirection 0 p ξ` on the punctured
cone with `C = 1`. -/
private theorem not_mem_analyticWaveFront_zero (p ξ : E) :
    (p, ξ) ∉ analyticWaveFront (0 : 𝓓'(Ω, ℂ)) := by
  rintro ⟨hp, hξ, hnot⟩
  apply hnot
  obtain ⟨r, hr_pos, hr_sub⟩ := Metric.isOpen_iff.mp Ω.isOpen p hp
  let K : Compacts E := ⟨Metric.closedBall p (r / 2), isCompact_closedBall p (r / 2)⟩
  have hK_sub : (K : Set E) ⊆ Ω :=
    (Metric.closedBall_subset_ball (half_lt_self hr_pos)).trans hr_sub
  obtain ⟨χ, hχ, -⟩ := exists_complex_cutoff_tsupport_subset (Ω := Ω) (n := ⊤)
    K.isCompact Ω.isOpen hK_sub subset_rfl
  have hsupp : UniformlySupported (fun _ : ℕ ↦ (0 : 𝓓'(Ω, ℂ))) K := by
    refine ⟨hK_sub, fun _ x hx ↦ ?_, 0, 0, le_rfl, fun _ f _ _ _ ↦ by simp⟩
    exact (Distribution.mem_dsupport_iff x).mp hx K (fun f _ ↦ by simp) K.isCompact.isClosed
  refine ⟨Ω, K, fun _ ↦ 0, χ, le_rfl, hp, hsupp, fun _ ↦ rfl, hχ,
    {η : E | η ≠ 0}, isOpen_ne,
    hξ, fun t ht η hη ↦ smul_ne_zero ht.ne' hη, 1, zero_lt_one, fun N _ η _ ↦ ?_⟩
  have hcf : cutoffFourier (0 : 𝓓'(Ω, ℂ)) χ η = 0 := by
    simp [cutoffFourier, Distribution.localFourier_def]
  rw [hcf, norm_zero, mul_zero]
  positivity

/-- Provider proof for `GE-L2.9` (`GrassmannianYangyang.analyticRules`). -/
theorem analyticRules [MeasurableSpace E] [BorelSpace E] :
    ((∀ p ξ : E, p ∈ Ω → ξ ≠ 0 →
      ((p, ξ) ∉ analyticWaveFront u ↔ IsAnalyticDirection u p ξ)) ∧
    ∀ p : E, p ∈ Ω → (∀ ξ : E, (p, ξ) ∉ analyticWaveFront u) →
      HasAnalyticRepresentative u p) ∧
    (∀ (U Ω' : Opens E) (w : 𝓓'(Ω', ℂ)) (e : OpenPartialHomeomorph E E)
      (he : ContDiffOn ℝ (⊤ : ℕ∞) e e.source)
      (hi : ContDiffOn ℝ (⊤ : ℕ∞) e.symm e.target)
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
          ((v i).map (fun d ↦ Complex.I * (⟪ξ,d⟫ : ℂ))).prod else 0) = 0 := by
  refine ⟨analyticLocal u, analyticMap u, fun m n a v ha hPu p ξ hwf ↦ ?_⟩
  have hw0 : ∀ φ : 𝓓(Ω, ℂ), ∃ ψ : Fin n → 𝓓(Ω, ℂ),
      (∀ i : Fin n, ⇑(ψ i) = (v i).foldl
        (fun f d x ↦ -fderiv ℝ f x d) (fun x ↦ a i x * φ x)) ∧
      (0 : 𝓓'(Ω, ℂ)).complexPairing φ = ∑ i, u.complexPairing (ψ i) := by
    intro φ
    obtain ⟨ψ, hψ_eq, hψ_sum⟩ := hPu φ
    exact ⟨ψ, hψ_eq, by simp [hψ_sum]⟩
  rcases externalWaveOperator Ω u 0 m n a v ha hw0 p ξ hwf with hzero | hsym
  · exact absurd hzero (not_mem_analyticWaveFront_zero p ξ)
  · exact hsym

end GrassmannianYangyang.Provider
