module

public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.AngularLaw
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.TangentLines
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
import GrassmannianYangyang.Provider.Paper.HalfTurn

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real TauCeti.Manifold
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
open GrassmannianEquidistribution (UnitTangent)
local notation "S" => UnitSphere g
local notation "Y" => TangentLines g
local notation "Λ" => (lineProbability g : Measure (TangentLines g))
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

/-- GE-S1-frame. Every orthonormal frame gives the same line law. -/
theorem halfTurn
    : letI : R := ⟨g.toRiemannianMetric⟩
      (∀ U : Set Y, IsOpen U → U.Nonempty → 0 < Λ U) ∧
      ∀ (x : M) (e : ℂ ≃ₗᵢ[ℝ] TangentSpace IB x) (f : C(Y,ℝ)),
        let h := fun t : ℝ ↦ f (lineProjection g (UnitTangent.framedDirection
          (I := IB) (M := M) ⟨x,e⟩ t))
        (∫ t in (0:ℝ)..2*π, h t)/(2*π) = (∫ t in (0:ℝ)..π, h t)/π ∧
        (∫ t in (0:ℝ)..π, h t)/π =
          ∫ z, f (lineProjection g z) ∂(angularLaw g x : Measure S) :=
  Provider.halfTurn g

end GrassmannianYangyang
