module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Liouville

/-!
# Mass of a measure with area projection

This fixes the factor A_g in `eq:liouville-current`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

namespace SmoothMetric

variable (g : SmoothMetric B M)

/-- The total mass of the Liouville measure on the sphere bundle is the area. -/
def unnormalizedLiouville : FiniteMeasure g.Sphere :=
  g.area.mass • g.liouville.toFiniteMeasure

omit [Fact (finrank ℝ B = 2)] [T2Space M] [SecondCountableTopology M] [Nonempty M] in
theorem mass_eq_area_of_projection (ν : FiniteMeasure g.Sphere)
    (hp : (ν : Measure g.Sphere).map g.base = g.area) : ν.mass = g.area.mass := by
  apply ENNReal.coe_injective
  rw [FiniteMeasure.ennreal_mass, FiniteMeasure.ennreal_mass, ← hp,
    Measure.map_apply g.base.continuous.measurable MeasurableSet.univ, Set.preimage_univ]

end SmoothMetric
end GrassmannianEquidistribution
