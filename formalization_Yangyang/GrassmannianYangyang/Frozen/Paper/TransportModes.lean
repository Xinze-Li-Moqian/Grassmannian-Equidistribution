module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianEquidistribution.Paper.Definitions.Fourier.ModeDensity
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Boundary
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
import GrassmannianYangyang.Provider.Paper.TransportModes

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open GrassmannianEquidistribution Surface Real Bundle
open scoped ComplexConjugate RealInnerProductSpace
variable (g : GrassmannianYangyang.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "Θ" => AddCircle (2 * π)

/-- GE-S2-Fourier. Bilinear transpose of the two ladder operators. -/
theorem transportModes
    : letI : R := ⟨g.toRiemannianMetric⟩
      ∀ u : D, (verticalModes g o u).1 →
      let mode := (verticalModes g o u).2.1
      let η := fun (s : ℤ) (f : S → ℂ) (z : S) ↦
        (flowDerivative f z - s * Complex.I * horizontalDerivative o f z) / 2
      (∀ k s : ℤ, s = 1 ∨ s = -1 →
        HasMode o (fun f ↦ -mode k (η s f)) (k+s) (fun f ↦ -mode k (η s f))) ∧
      (∀ (k : ℤ) (f : S → ℂ), SmoothTest o f →
        u (flowDerivative (dualMode o k f)) =
        mode (k-1) (η 1 f) + mode (k+1) (η (-1) f)) ∧
      (WeakFirstIntegral o u ↔ ∀ (k : ℤ) (f : S → ℂ), SmoothTest o f →
        mode (k-1) (η 1 f) + mode (k+1) (η (-1) f) = 0) :=
  Provider.transportModes g o

end GrassmannianYangyang
