module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.ReferenceOrbit
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Radial
import GrassmannianYangyang.Provider.Paper.ResidualApproximation

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (r : SmoothMetric B M)
local notation "O" => interior (Set.ofPred (fun k : SmoothMetric B M ↦ NoConjugatePoints k))

/-- GE-S5-residual. Open dense loci on the relative metric space. -/
theorem residualApproximation
    (χ : surfaceEuler B M < 0)
    (d : ProbabilityMeasure (UnitSphere r) → ProbabilityMeasure (UnitSphere r) → ℝ)
    (hc : Continuous (Function.uncurry d))
    (hz : ∀ u v : ProbabilityMeasure (UnitSphere r), 0 ≤ d u v ∧ (d u v = 0 ↔ u = v))
    (hs : ∀ u v : ProbabilityMeasure (UnitSphere r), d u v = d v u)
    (ht : ∀ u v w : ProbabilityMeasure (UnitSphere r), d u w ≤ d u v + d v w) :
    let E := fun n : ℕ ↦ {h : ↥O | ∃ a : MarkedOrbit h.val,
      d (referenceOrbit r h.val a) ((liouville h.val).map (radial h.val r)) < 1/(n+1:ℝ)}
    (∀ n : ℕ, IsOpen (E n) ∧ Dense (E n)) ∧
    ∀ h : ↥O, h ∈ ⋂ n, E n → ∃ a : ℕ → MarkedOrbit h.val,
      Tendsto (fun n ↦ referenceOrbit r h.val (a n)) atTop
        (𝓝 ((liouville h.val).map (radial h.val r))) :=
  Provider.residualApproximation r χ d hc hz hs ht

end GrassmannianYangyang
