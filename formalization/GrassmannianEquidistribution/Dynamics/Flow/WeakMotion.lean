module

public import GrassmannianEquidistribution.Dynamics.Flow.SmoothMotion

/-!
# The weak continuity equation for a transported test density

Test the pushforward against g and change variables before taking
the derivative. Only g and the motion of points are differentiated.
-/

public section

open Set Filter TopologicalSpace TestFunction Distribution MeasureTheory
open scoped Topology ContDiff Distributions

namespace GrassmannianEquidistribution.Microlocal.SmoothMotion

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {I : Opens ℝ} {U Ω : Opens E} {X : E → E}
  (m : SmoothMotion I U Ω X)

theorem hasDerivAt_integral_comp (φ : 𝓓(U, ℝ)) {g : E → ℝ} (hg : ContDiff ℝ ∞ g)
    {t : ℝ} (ht : t ∈ I) :
    HasDerivAt (fun s ↦ ∫ x, φ x * g (m.e s x))
      (∫ x, φ x * fderiv ℝ g (m.e t x) (X (m.e t x))) t := by
  obtain ⟨χ, hχ⟩ := TestFunction.exists_eventually_eq_one_nhds (n := ⊤) ht
  have hcomp : ContDiffOn ℝ ∞ (fun p : ℝ × E ↦ g (m.e p.1 p.2)) (I ×ˢ U : Opens (ℝ × E)) :=
    hg.comp_contDiffOn m.joint
  let ρ : 𝓓(I ×ˢ U, ℝ) := TestFunction.smulLeftCLMOfContDiffOn hcomp
    (prodSMulCLM φ subset_rfl χ)
  have he (s : ℝ) (hs : χ s = 1) (x : E) : ρ (s, x) = φ x * g (m.e s x) := by
    unfold ρ
    rw [TestFunction.smulLeftCLMOfContDiffOn_apply, prodSMulCLM_apply]
    simp [hs, mul_comm]
  have hd (x : E) :
      timeVelocity ρ t x = φ x * fderiv ℝ g (m.e t x) (X (m.e t x)) := by
    have hh : HasDerivAt (fun s ↦ φ x * g (m.e s x))
        (φ x * fderiv ℝ g (m.e t x) (X (m.e t x))) t := by
      by_cases hx : x ∈ U
      · exact ((hg.differentiable (by simp) _).hasFDerivAt.comp_hasDerivAt t
          (m.ode t ht x hx)).const_mul (φ x)
      · simp only [image_eq_zero_of_notMem_tsupport fun h ↦ hx (φ.tsupport_subset h), zero_mul]
        exact hasDerivAt_const _ _
    exact (hasDerivAt_timeSlice ρ t x).unique
      (hh.congr_of_eventuallyEq (hχ.mono fun s hs ↦ he s hs x))
  have h := hasDerivAt_timeIntegral ρ (continuous_const (y := (1 : ℝ))) t
  simp only [mul_one, hd] at h
  exact h.congr_of_eventuallyEq (hχ.mono fun s hs ↦ by simp_rw [he s hs])

theorem hasDerivAt_integral_push (φ : 𝓓(U, ℝ)) {g : E → ℝ} (hg : ContDiff ℝ ∞ g)
    {t : ℝ} (ht : t ∈ I) :
    HasDerivAt (fun s ↦ ∫ y, m.push s φ y * g y)
      (∫ y, m.push t φ y * fderiv ℝ g y (X y)) t := by
  have h (s : ℝ) (k : E → ℝ) : (∫ y, m.push s φ y * k y) = ∫ x, φ x * k (m.e s x) :=
    integral_pushforwardCLM_smul (he := m.smooth s) (he' := m.inverse s)
      (hU := m.source s) (hUΩ := m.maps s) volume φ k
  simp_rw [h _ g, h t (fun y ↦ fderiv ℝ g y (X y))]
  exact m.hasDerivAt_integral_comp φ hg ht

/-- The derivative of the pushforward is a test function d. Its integral
against every smooth g is prescribed by the vector field. -/
theorem exists_velocity (φ : 𝓓(U, ℝ)) {t : ℝ} (ht : t ∈ I) :
    ∃ d : 𝓓(Ω, ℝ), (∀ u : 𝓓'(Ω, ℂ), HasDerivAt (fun s ↦ m.pull s u φ) (u d) t) ∧
      ∀ g : E → ℝ, ContDiff ℝ ∞ g →
        (∫ y, d y * g y) = ∫ y, m.push t φ y * fderiv ℝ g y (X y) := by
  obtain ⟨ψ, he⟩ := m.exists_time_test φ ht
  refine ⟨timeVelocity ψ t, fun u ↦ ?_, fun g hg ↦ ?_⟩
  · refine (hasDerivAt_timePairing u ψ t).congr_of_eventuallyEq ?_
    exact he.mono fun s hs ↦ by simp only [pull_apply, hs]
  · refine HasDerivAt.unique ?_ (m.hasDerivAt_integral_push φ hg ht)
    refine (hasDerivAt_timeIntegral ψ hg.continuous t).congr_of_eventuallyEq ?_
    filter_upwards [he] with s hs
    rw [← hs]
    simp only [timeSlice_apply]

end GrassmannianEquidistribution.Microlocal.SmoothMotion
