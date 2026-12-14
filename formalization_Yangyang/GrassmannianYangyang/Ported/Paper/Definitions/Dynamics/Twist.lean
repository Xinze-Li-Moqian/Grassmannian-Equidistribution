-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean (last changed 7f9e95840, sha256 e1eed847fb7ec7170fa83c3f9f4da93d031d01b01827ab144a5104c75597922e).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Dynamics.KupkaSmale
public import GrassmannianYangyang.Ported.Dynamics.Flow.Recenter
public import GrassmannianYangyang.Ported.Analysis.Calculus.FlatJet
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! # The elliptic Poincaré jet (`thm:generic-dynamics`)

Use the coordinates and the order of the area form in Contreras (4).
The disk is parametrized in real coordinates, identified with ℂ by x+iy.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M
local notation "P" => ℝ × ℝ
local notation "L" => Complex.equivRealProdCLM

namespace SmoothMetric

variable (g : SmoothMetric B M)

/-- A symplectic disk and a smooth return germ in these coordinates.
The definition records just one leg and its actual hitting time. -/
def SymplecticDiskReturn (γ : g.flow.PeriodicTrajectory)
    (e : FlowCoordinates g.flow γ.point P) (F : ℂ → ℂ) (δ : ℂ → ℝ) : Prop :=
  e.RegularDisk (IB).tangent (fun w ↦ (w.val : TM)) ∧ F 0 = 0 ∧ δ 0 = γ.period ∧
    ∀ᶠ x in 𝓝 (0 : ℂ), ContDiffAt ℝ ∞ F x ∧ ContDiffAt ℝ ∞ δ x ∧
      e.slice (L (F x)) = g.flow (δ x) (e.slice (L x)) ∧
      ∀ u v, (fderiv ℝ F x u).im * (fderiv ℝ F x v).re -
        (fderiv ℝ F x u).re * (fderiv ℝ F x v).im = u.im * v.re - u.re * v.im

/-- Normal form jet on a two-dimensional transversal. At an elliptic
point of a surface flow the whole disk is the centre manifold. -/
def TwistJet (γ : g.flow.PeriodicTrajectory) : Prop :=
  ∃ (e : FlowCoordinates g.flow γ.point P) (F : ℂ → ℂ) (δ : ℂ → ℝ)
      (a : ℝ) (β : Matrix (Fin 1) (Fin 1) ℝ),
    g.SymplecticDiskReturn γ e F δ ∧ β.det ≠ 0 ∧
      FlatJetThree (F - fun z ↦ Complex.exp
        ((2*Real.pi*(a + β 0 0 * ‖z‖^2) : ℝ) * Complex.I) * z)

/-- The three jet conditions of Q on a surface. -/
def GenericJets : Prop :=
  g.SimpleReturns ∧ ∀ γ : g.flow.PeriodicTrajectory,
    (∀ z, g.HasMultiplier γ.point γ.period z → z.im ≠ 0 ∧ ‖z‖ = 1) →
    (∀ z, g.HasMultiplier γ.point γ.period z → ∀ k : ℕ, 1 ≤ k → k ≤ 4 → z^k ≠ 1) ∧
      g.TwistJet γ

end SmoothMetric
end GrassmannianEquidistribution
