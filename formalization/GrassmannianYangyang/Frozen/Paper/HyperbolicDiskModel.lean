module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import Mathlib.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita
public import TauCeti.Geometry.Manifold.Riemannian.Distance
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Sectional.Basic
import GrassmannianYangyang.Provider.Paper.HyperbolicDiskModel

public noncomputable section

open Bundle CovariantDerivative Module TauCeti TauCeti.Manifold
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- The intrinsic extended distance on a complete simply connected surface of
sectional curvature minus one has the Poincaré disk formula in a global disk chart. -/
theorem hyperbolicDiskModel
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {N : Type v} [MetricSpace N] [ChartedSpace B N] [IsManifold 𝓘(ℝ, B) ∞ N]
    [RiemannianBundle (fun x : N ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : N ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsRiemannianManifold 𝓘(ℝ, B) N] [CompleteSpace N] [SimplyConnectedSpace N]
    (hK : (leviCivitaConnection 𝓘(ℝ, B) N).HasConstantSectionalCurvature
      (isMetricCompatible_leviCivitaConnection 𝓘(ℝ, B)) (-1)) :
    ∃ e : N ≃ₜ Metric.ball (0 : ℂ) 1, ∀ x y : N,
      let z : ℂ := (e x).val
      let w : ℂ := (e y).val
      Manifold.riemannianEDist 𝓘(ℝ, B) x y =
        ENNReal.ofReal (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))) :=
  Provider.hyperbolicDiskModel hK

end GrassmannianYangyang
