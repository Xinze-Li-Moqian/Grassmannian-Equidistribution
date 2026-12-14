module

public import GrassmannianYangyang.Frozen.Paper.MatchClass
public import GrassmannianYangyang.Frozen.Paper.PeriodicNondegenerate

/-! # Unique marked classes and nondegeneracy for interior metrics -/

@[expose] public noncomputable section

open MeasureTheory TopologicalSpace Module Set TauCeti
open scoped ContDiff Manifold TauCeti.MetricCInfty GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- Each nontrivial marked class has a unique representative up to reversal
and shift. The return at each marked traversal and its positive iterates is nondegenerate. -/
theorem uniqueNondegenerate
    (g : SmoothMetric B M)
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}) :
    (∀ {x : M} (a : FundamentalGroup M x), a ≠ 1 → ∃ γ : MarkedOrbit g, g.represents a γ ∧
        ∀ β : MarkedOrbit g, Represents g a β → γ.period = β.period ∧ ∃ s : ℝ,
          geodesicFlow g s β.point = γ.point ∨
          geodesicFlow g s β.point = reversal g γ.point) ∧
    ∀ γ : MarkedOrbit g, g.NondegenerateReturn γ.point γ.period ∧
      ∀ n : ℕ+, g.NondegenerateReturn (γ.iterate n).point (γ.iterate n).period := by
  refine ⟨?_, ?_⟩
  · intro x a ha
    exact matchClass g a hg ha
  · intro γ
    exact ⟨periodicNondegenerate g hg γ, fun n ↦ periodicNondegenerate g hg (γ.iterate n)⟩

end GrassmannianYangyang.Provider
