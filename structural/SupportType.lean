import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.Proof
open MeasureTheory Module Grassmannian Grassmannian.Surfaces
open scoped ContDiff Manifold TauCeti.MetricCInfty Grassmannian.SmoothMetric

-- This check uses the original, fully quantified smooth signature.
example {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (μ : ProbabilityMeasure (UnitSphere g)) (h : μ ∈ admissible g) :
    {z | HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))} ⊆
      (μ : Measure (UnitSphere g)).support :=
  supportInclusion g μ h

open Lean
run_cmd do
  let env ← getEnv
  let some ci := env.find? `Grassmannian.Surfaces.supportInclusion | throwError "missing lemma"
  IO.println s!"Support type hash {hash ci.type}"
#print axioms Grassmannian.Surfaces.supportInclusion
