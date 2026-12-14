module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

open GrassmannianEquidistribution.Surface Bundle TauCeti
open scoped ComplexConjugate
variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

local notation "m₀" => (liouville g : Measure (UnitSphere g))



/-- GE-X-blpExpansion. The test argument in the source is conjugate-linear. -/
theorem externalModeExpansion
    : letI : R := ⟨g.toRiemannianMetric⟩
      let anti := fun (v : D) (f : S → ℂ) ↦ v (fun z ↦ conj (f z))
      ∀ u : D, IsDistribution o u → ∃ v : ℤ → D,
        (∀ k : ℤ, IsDistribution o (v k) ∧ HasMode o (v k) k (v k)) ∧
        ∀ f : S → ℂ, SmoothTest o f → (∀ k : ℤ, anti (v k) f = anti u (dualMode o (-k) f)) ∧
          HasSum (fun k ↦ anti (v k) f) (anti u f) := by sorry

end GrassmannianYangyang
