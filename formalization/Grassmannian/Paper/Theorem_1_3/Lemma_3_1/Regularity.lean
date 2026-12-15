module

public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.MeasureTheory.Probability.Borel
import Grassmannian.Paper.Preliminaries.PositiveModes
import Grassmannian.External.SingularSupport
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.Gap

/-!
# A smooth representative along a missing conjugate orbit

The low modes exclude the conjugate locus from the singular support.
Local representatives glue by a smooth partition of unity, and
invariance of normalized Liouville measure gives pointwise transport.
-/

@[expose] public noncomputable section

open MeasureTheory TopologicalSpace Module Filter Set
open Grassmannian Surface Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : Grassmannian.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)

/-- Smooth invariant representative near a conjugate orbit which misses
the measure support. -/
theorem regular (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) (z : S)
    (hz : HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z)))
    (hs : z ∉ μ.toMeasure.support) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let recOn := fun (F : S → ℂ) (W : Set S) ↦
      ∃ u : (S → ℂ) → ℂ, IsDistribution o u ∧
        (∀ f : S → ℂ, SmoothTest o f →
          Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
            ∑ k ∈ Finset.range n, 2 * pairing μ.toMeasure (dualMode o ((k : ℤ) + 1) f))
            atTop (𝓝 (u f))) ∧ RepresentsOn o (liouville g) u F W
    ∃ (W : Set S) (F : S → ℂ), IsOpen W ∧ (∀ t : ℝ, geodesicFlow g t z ∈ W) ∧
      Disjoint W μ.toMeasure.support ∧ recOn F W ∧
      ∀ w : S, w ∈ W → flowDerivative F w = 0 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let ℓ : Measure S := liouville g
  have hpositive := Grassmannian.Surfaces.positiveModes g o
  obtain ⟨u, ⟨hu, hseries⟩, -, hX, hzero, hone⟩ := hpositive.1 _ (hpositive.2 μ h)
  have hzero' : HasMode o u 0 (functionPairing ℓ (fun _ ↦ 1)) := by
    intro f hf
    rw [hzero f hf]
    simp [functionPairing, pairing, ℓ]
  have hone' : HasMode o u 1 (functionPairing ℓ (fun _ ↦ 0)) := by
    intro f hf
    rw [hone f hf]
    simp [functionPairing]
  have hsing := (Grassmannian.Surfaces.externalSingularSupport g o u _ _ hu hX (smoothTest_const 1)
    (smoothTest_const 0) hzero' hone').2.2
  exact regular_of_completion g o μ h z hz hs u hu hX hseries hsing

end Grassmannian.Surfaces
