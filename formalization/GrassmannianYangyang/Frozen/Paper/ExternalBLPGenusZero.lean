module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ, B)
local notation "S" => UnitSphere g
open GrassmannianEquidistribution.Surface

/-- Bohr–Lefeuvre–Paternain, Lemma 2.2(i), p. 9. The two smooth kernels
on the oriented genus-zero surface have the indicated complex dimensions. -/
theorem externalBLPGenusZero
    (h : surfaceEuler B M = 2) (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (k : ℤ) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    let mode := fun f : S → ℂ ↦ SmoothTest o f ∧
      ∀ z : S, verticalDerivative o f z = Complex.I * (k : ℂ) * f z
    ∃ Kplus Kminus : Submodule ℂ (S → ℂ),
      (∀ f : S → ℂ, f ∈ Kplus ↔ mode f ∧ ∀ z : S,
        (flowDerivative f z - Complex.I * horizontalDerivative o f z) / 2 = 0) ∧
      (∀ f : S → ℂ, f ∈ Kminus ↔ mode f ∧ ∀ z : S,
        (flowDerivative f z + Complex.I * horizontalDerivative o f z) / 2 = 0) ∧
      Nonempty (Module.Basis (Fin (2 * k + 1).toNat) ℂ Kplus) ∧
      Nonempty (Module.Basis (Fin (1 - 2 * k).toNat) ℂ Kminus) := by sorry

end GrassmannianYangyang
