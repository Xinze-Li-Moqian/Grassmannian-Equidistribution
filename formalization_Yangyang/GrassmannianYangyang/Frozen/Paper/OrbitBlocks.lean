module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import GrassmannianYangyang.Provider.Paper.OrbitBlocks

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {X : Type*} [MetricSpace X] [CompactSpace X] (ψ : Flow ℝ X)
variable [MeasurableSpace X] [BorelSpace X]

/-- GE-S6-convex. Equal weights with repetitions. -/
theorem orbitBlocks
    (ν : ProbabilityMeasure X) (hinv : ∀ t : ℝ, ν.map (ψ t) = ν)
    {n : ℕ} (f : Fin n → C(X,ℝ)) (L ε : ℝ) (hl : 0 < L) (he : 0 < ε) :
    ∃ k : ℕ, 3 ≤ k ∧ ∃ a : Fin k → X, ∀ i : Fin n, |(∑ j, (∫ t in (0:ℝ)..L, f i (ψ t (a j)))/L)/k -
      ∫ x, f i x ∂(ν : Measure X)| < ε :=
  Provider.orbitBlocks ψ ν hinv f L ε hl he

end GrassmannianYangyang
