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



/-- GE-X-blpSmoothProjection. Character and orthogonal projection on smooth sections. -/
theorem externalSmoothProjection
    : letI : R := ⟨g.toRiemannianMetric⟩
      ∀ f : S → ℂ, SmoothTest o f →
        (∀ z : S, HasSum (fun k : ℤ ↦ dualMode o (-k) f z) (f z)) ∧
        ∀ k : ℤ, SmoothTest o (dualMode o (-k) f) ∧ (∀ z : S, verticalDerivative o (dualMode o (-k) f) z =
          k * Complex.I * dualMode o (-k) f z) ∧ ∀ h : S → ℂ, SmoothTest o h →
          (∀ z : S, verticalDerivative o h z = k * Complex.I * h z) →
          (∫ z, (f z - dualMode o (-k) f z) * conj (h z) ∂m₀) = 0 := by sorry

end GrassmannianYangyang
