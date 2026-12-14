module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Provider.Paper.Theorem14

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Theorem 1.4, §1, lines 113–120, distinct traces and individual weak convergence.
Adapted from GrassmannianEquidistribution’s `theorem14_of_selection`. -/
theorem theorem14
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    ∀ᶠ g : interior {g : SmoothMetric B M | NoConjugatePoints g} in
      residual (interior {g : SmoothMetric B M | NoConjugatePoints g}),
      ∃ γ : ℕ → MarkedOrbit g.val,
        Function.Injective
          (fun j : ℕ ↦ baseProjection g.val '' (geodesicFlow g.val).orbit (γ j).point) ∧
        Tendsto (fun j : ℕ ↦ symmetrizedOrbit (reversal g.val) (γ j)) atTop
          (𝓝 (liouville g.val)) :=
  Provider.theorem14

end GrassmannianYangyang
