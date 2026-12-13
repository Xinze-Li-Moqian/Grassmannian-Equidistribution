module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.Scalar

/-! # Bounded measurable functions paired with real densities -/

@[expose] public noncomputable section

open MeasureTheory Bundle Set Filter TopologicalSpace TauCeti Distribution
open scoped Manifold ContDiff Distributions Topology CompactConvergenceCLM

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ∞ N]
  [MeasurableSpace E] [BorelSpace E] [MeasurableSpace N] [BorelSpace N]

local notation "IE" => 𝓘(ℝ, E)
local notation "Dens" => DualDensityTest IE N ℝ (Trivial N ℝ)

namespace ScalarDistribution

omit [T2Space N] [IsManifold 𝓘(ℝ, E) ∞ N] [ChartedSpace E N] [FiniteDimensional ℝ E]
  [InnerProductSpace ℝ E] in
theorem bounded_chart_integrable {V : Type*} [NormedAddCommGroup V]
    [SecondCountableTopology V] [MeasurableSpace V] [BorelSpace V]
    {f : N → V} (hf : Measurable f) {A : ℝ} (hb : ∀ x, ‖f x‖ ≤ A)
    (c : OpenPartialHomeomorph N E) (m : Measure E) [IsLocallyFiniteMeasure m] :
    LocallyIntegrableOn (fun y ↦ f (c.symm y)) c.target m := by
  apply locallyIntegrableOn_of_locallyIntegrable_restrict
  refine (locallyIntegrable_const (μ := m.restrict c.target) A).mono
    (hf.comp_aemeasurable (c.continuousOn_symm.aemeasurable c.open_target.measurableSet)
      |>.aestronglyMeasurable) ?_
  exact ae_of_all _ fun y ↦ (hb _).trans (le_abs_self _)

variable (E) in
omit [T2Space N] [IsManifold 𝓘(ℝ, E) ∞ N] in
theorem locallyIntegrableSection_of_bound {f : N → ℝ} (hf : Measurable f) {A : ℝ}
    (hb : ∀ x, ‖f x‖ ≤ A) :
    LocallyIntegrableSection IE ℝ (W := Trivial N ℝ) f := by
  rw [locallyIntegrableSection_def]
  intro a
  have h := bounded_chart_integrable hf hb (chartAt E a) (Module.finBasis ℝ E).addHaar
  have he : FirstJetBundle.localRep IE ℝ (V := Trivial N ℝ) f a =
      fun y ↦ f ((chartAt E a).symm y) := by
    funext y
    simp [FirstJetBundle.localRep_apply]
  simpa [he] using h

variable [SigmaCompactSpace N]

variable (E) in
theorem bounded_coordinateDensity {f : N → ℝ} (hf : Measurable f) {A : ℝ}
    (hb : ∀ x, ‖f x‖ ≤ A) (p : N) (φ : 𝓓(chartRegion E p, ℝ)) :
    BundleDistribution.ofSection IE ℝ (W := Trivial N ℝ) f (coordinateDensity E p φ) =
      ∫ y, φ y * f ((chartAt E p).symm y) := by
  apply integral_coordinateDensity_of_locallyIntegrable E
    (locallyIntegrableSection_of_bound E hf hb) p φ
  exact bounded_chart_integrable (Complex.continuous_ofReal.measurable.comp hf)
    (A := A) (fun x ↦ by simpa using hb x) _ _

end ScalarDistribution
end GrassmannianEquidistribution
