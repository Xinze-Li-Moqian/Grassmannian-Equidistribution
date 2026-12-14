module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Basic
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianYangyang.Provider.Paper.PeriodicJacobi

@[expose] public noncomputable section

open Bundle CovariantDerivative TauCeti TauCeti.Manifold ContMDiffRiemannianMetric Module
open scoped ContDiff Manifold

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)

local notation "IB" => 𝓘(ℝ, B)

/-- A fixed transverse vector at the marked hit produces a scalar Jacobi
solution twisted by the holonomy of a parallel unit normal. -/
theorem periodicJacobi (γ : MarkedOrbit g) (h : g.HasMultiplier γ.point γ.period 1) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    let c := fun t : ℝ ↦ baseProjection g (geodesicFlow g t γ.point)
    ∃ (σ : ℝ) (N : ∀ t : ℝ, TangentSpace IB (c t)) (y : ℝ → ℝ),
      (σ = -1 ∨ σ = 1) ∧
      ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t : ℝ ↦ TotalSpace.mk' B (c t) (N t)) ∧
      (∀ t : ℝ, alongCurve (leviCivitaConnection IB M) c N t = 0 ∧
        inner ℝ (N t) (curveVelocity IB c t) = 0 ∧ inner ℝ (N t) (N t) = 1) ∧
      (∀ t : ℝ, ∃ ht : c (t + γ.period) = c t, (ht ▸ N (t + γ.period)) = σ • N t) ∧
      ContDiff ℝ ∞ y ∧
      (∀ t : ℝ, y (t + γ.period) = σ * y t) ∧
      (y 0, deriv y 0) ≠ (0, 0) ∧
      (∀ t : ℝ, deriv y (t + γ.period) = σ * deriv y t) ∧
      ∀ t : ℝ, deriv (deriv y) t + g.scalarCurvature (c t) / 2 * y t = 0 :=
  Provider.periodicJacobi g γ h

end GrassmannianYangyang
